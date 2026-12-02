// RailManualLaying - wtyczka TESMIO API 4 (ladowana przez Republic Mod Loader) do
// Workers & Resources: Soviet Republic 1.2.0.9.
//
// Faza "ukladanie torow" (typ 10) w oryginale posuwa sie tylko wtedy, gdy na odcinku jest pojazd
// (ukladarka): plac kolejowy bez pojazdu jest przez gre pomijany. Wtyczka kieruje taki plac do
// ogolnej sciezki budowy, w ktorej prace daja robotnicy obecni na placu, a maszyny ja dodaja.
//
//   mode = 1  bez pojazdu buduja robotnicy; gdy przyjedzie ukladarka, uklada po staremu (jazda po odcinku)
//   mode = 2  robotnicy i maszyny zawsze sie sumuja; ukladarka stoi i dodaje swoja wydajnosc
//
// Opis znalezionych miejsc w kodzie gry: PROJEKT.md.

#include <windows.h>
#include <cstdint>
#include <cstring>
#include <initializer_list>

namespace {

const char kName[] = "RailManualLaying";
const char kVersion[] = "1.0.1";
const char kIni[] = "plugins\\RailManualLaying.ini";
const char kSection[] = "RailManualLaying";

// --- SOVIET64.exe 1.2.0.9 (ported from 1.1.1.9: only kRvaUiMax and kRvaAssignOffice moved) -------------------------------------------------------------------
const uint32_t kPeTimestamp = 0x6B05A574;
const uint32_t kPeImageSize = 0xAE9000;

const uint32_t kRvaBlock = 0x171DDD;         // poczatek sprawdzanego bloku
const uint32_t kRvaNoVehicleJe = 0x171E18;   // je 0x159FF5 (brak pojazdow na placu kolejowym)
const uint32_t kRvaVehiclePath = 0x171E1E;   // mov byte ptr [rsp+0x5c], r13b (poczatek sciezki pojazdu)
const uint32_t kRvaVehicleBack = 0x171E23;   // instrukcja po powyzszej
const uint32_t kRvaSkip = 0x172925;          // oryginalne pominiecie placu
const uint32_t kRvaGeneral = 0x172931;       // ogolna sciezka budowy (robotnicy + maszyny)

// Oryginalne bajty 0x1594AD..0x15950A.
const uint8_t kBlock[] = {
    0x4C, 0x39, 0xBF, 0xD0, 0x05, 0x00, 0x00,              // cmp [rdi+0x5d0], r15
    0x0F, 0x84, 0x47, 0x0B, 0x00, 0x00,                    // je 15a001
    0x4C, 0x8B, 0x8F, 0xD0, 0x05, 0x00, 0x00,              // mov r9, [rdi+0x5d0]
    0x4C, 0x89, 0x4C, 0x24, 0x48,                          // mov [rsp+0x48], r9
    0x45, 0x39, 0xA9, 0x2C, 0x01, 0x00, 0x00,              // cmp [r9+0x12c], r13d
    0x0F, 0x85, 0x2E, 0x0B, 0x00, 0x00,                    // jne 15a001
    0x48, 0x8B, 0x87, 0x78, 0x0C, 0x00, 0x00,              // mov rax, [rdi+0xc78]
    0x48, 0x2B, 0x87, 0x70, 0x0C, 0x00, 0x00,              // sub rax, [rdi+0xc70]
    0x48, 0xC1, 0xF8, 0x03,                                // sar rax, 3
    0x48, 0x85, 0xC0,                                      // test rax, rax
    0x0F, 0x84, 0x07, 0x0B, 0x00, 0x00,                    // je 159ff5
    0x44, 0x88, 0x6C, 0x24, 0x5C,                          // mov [rsp+0x5c], r13b
    0x32, 0xDB,                                            // xor bl, bl
    0x89, 0x5C, 0x24, 0x40,                                // mov [rsp+0x40], ebx
    0x44, 0x88, 0x7C, 0x24, 0x44,                          // mov [rsp+0x44], r15b
    0x45, 0x0F, 0x28, 0xC2,                                // movaps xmm8, xmm10
    0xF3, 0x44, 0x0F, 0x5C, 0xC7,                          // subss xmm8, xmm7
};
const uint8_t kSkipBytes[] = {0x44, 0x89, 0xBF, 0xC0, 0x0F, 0x00, 0x00, 0xE9, 0x7F, 0x18, 0x00, 0x00};
const uint8_t kGeneralBytes[] = {0x48, 0x63, 0x87, 0x34, 0x06, 0x00, 0x00, 0x85, 0xC0, 0x0F, 0x88, 0x60, 0x18, 0x00, 0x00};

// Tryb 3: miejsce w sciezce ogolnej tuz po zsumowaniu pracy robotnikow z placu (xmm7 = suma pracy).
const uint32_t kRvaInject = 0x172CCD;        // movd xmm6, esi ; cvtdq2ps xmm6, xmm6
const uint32_t kRvaInjectBack = 0x172CD4;
const uint8_t kInjectBytes[] = {0x66, 0x0F, 0x6E, 0xF6, 0x0F, 0x5B, 0xF6, 0x45, 0x8B, 0xC7};

// Tryb 3: funkcja 0x140170 liczy maks. liczbe pracownikow biura budowy kolei (budynek+0xDEC) jako sume
// drugiego parametru umiejetnosci jego pojazdow budowlanych - bez pojazdow wychodzi 0.
const uint32_t kRvaCapacity = 0x158B65;      // mov [rdi+0xdec], r11d
const uint32_t kRvaCapacityBack = 0x158B6C;
const uint8_t kCapacityBytes[] = {0x44, 0x89, 0x9F, 0xEC, 0x0D, 0x00, 0x00, 0x83, 0xBB, 0x68, 0x03, 0x00, 0x00, 0x1A};

// To samo liczenie jest jeszcze w dwoch miejscach: aktualizacja budynku 0x1403F0 przycina +0xDEC do sumy
// z pojazdow (0x1418C6), a okno biura (0x6FB9EB) wylicza z niej gorna granice suwaka pracownikow.
const uint32_t kRvaClamp = 0x15A236;         // cmp [r15+0xdec], r10d ; jle ; mov [r15+0xdec], r10d
const uint32_t kRvaClampBack = 0x15A23D;
const uint8_t kClampBytes[] = {0x45, 0x39, 0x97, 0xEC, 0x0D, 0x00, 0x00, 0x7E, 0x07, 0x45, 0x89, 0x97, 0xEC, 0x0D, 0x00, 0x00};
const uint32_t kRvaUiMax = 0x731B6B;         // mov edi, r11d ; mov rax, [r12+0xc78]
const uint32_t kRvaUiMaxBack = 0x731B76;
const uint8_t kUiMaxBytes[] = {0x41, 0x8B, 0xFB, 0x49, 0x8B, 0x84, 0x24, 0x78, 0x0C, 0x00, 0x00, 0x49, 0x2B, 0x84, 0x24};
const uint8_t kUiMaxPrefix[] = {0x41, 0x83, 0xFA, 0x1C, 0x75, 0x59};  // cmp r10d, 0x1c ; jne  (tuz przed 0x6FB9EB)

// Automatyczne wyszukiwanie budow w aktualizacji biura 0x1403F0: biuro bierze nowa budowe tylko wtedy, gdy
// liczba juz przypisanych budow (biuro+0xF90..+0xF98) jest mniejsza od liczby jego wolnych pojazdow (r13d).
const uint32_t kRvaAutoSearch = 0x1591FF;    // mov rax, [r15+0xf98]
const uint32_t kRvaAutoSearchBack = 0x159206;
const uint8_t kAutoSearchBytes[] = {0x49, 0x8B, 0x87, 0x98, 0x0F, 0x00, 0x00, 0x49, 0x2B, 0x87, 0x90, 0x0F, 0x00, 0x00,
                                    0x48, 0xC1, 0xF8, 0x03, 0x41, 0x3B, 0xC5, 0x0F, 0x8D, 0x2E, 0x09, 0x00, 0x00};

// Sciezka pojazdu w 0x159070: tu konczy sie liczenie pracy zalogi ukladarki (xmm9).
const uint32_t kRvaVehicleWork = 0x171F9B;   // mov eax, [rdi+0x628]
const uint32_t kRvaVehicleWorkBack = 0x171FA1;
const uint8_t kVehicleWorkBytes[] = {0x8B, 0x87, 0x28, 0x06, 0x00, 0x00, 0x83, 0xF8, 0x01, 0x41, 0xBC, 0x01};

const size_t kSiteMaxWorkers = 0x62C;    // int: ilu robotnikow plac przyjmuje
const size_t kSiteOfficesBegin = 0x880;  // wektor wskaznikow biur budowy przypisanych do placu
const size_t kSiteOfficesEnd = 0x888;
const size_t kBuildingDef = 0x318;       // definicja budynku
const size_t kBuildingDefType = 0x368;   // int: typ budynku
const size_t kVehCrewBegin = 0x4C8;      // wektor wskaznikow osob jadacych w pojezdzie
const size_t kVehCrewEnd = 0x4D0;
const int kTypeConstructionOffice = 12;
const int kTypeConstructionOfficeRail = 28;

// Pola obiektow gry.
const size_t kSitePhases = 0x610;        // tablica faz
const size_t kSitePhaseIndex = 0x634;    // int: biezaca faza
const size_t kSiteWorkersBegin = 0xBC0;  // wektor wskaznikow robotnikow na placu
const size_t kSiteWorkersEnd = 0xBC8;
const size_t kSiteVehiclesBegin = 0xC70; // wektor wskaznikow pojazdow przypisanych do placu
const size_t kSiteVehiclesEnd = 0xC78;
const size_t kPhaseSize = 0x21B8;
const size_t kPhaseType = 0x4;
const size_t kPhaseReqBegin = 0x8;       // wektor wymagan po 16 bajtow: zasob*, dostarczono (+8), potrzeba (+0xC)
const size_t kPhaseReqEnd = 0x10;
const size_t kResourceIndex = 0x44;      // -1 = "workers" (roboczodni), nie material
const size_t kVehCargoBegin = 0x3B8;     // wektor ladunku po 16 bajtow: zasob*, ilosc (+8)
const size_t kVehCargoEnd = 0x3C0;
const size_t kVehPathBegin = 0x738;      // punkty trasy po 12 bajtow
const size_t kVehPathEnd = 0x740;
const size_t kVehPathPos = 0x768;        // int: osiagniety punkt trasy
const size_t kVehDef = 0x1748;
const size_t kDefSkillsBegin = 0x8630;   // wektor umiejetnosci po 16 bajtow: numer (+0)
const size_t kDefSkillsEnd = 0x8638;

const int kPhaseRailwayLaying = 10;
const int kSkillTrackLayer = 0x1A;

// --- API loadera (TESMIO API 4) ---------------------------------------------------------------
struct LoaderApi {
    uint32_t version;       // +0x00
    uint32_t size;          // +0x04
    void* gameModule;       // +0x08
    uint8_t* imageBase;     // +0x10
    uint64_t imageSize;     // +0x18
    void* reserved20[3];    // +0x20
    void (*log)(const char* fmt, ...);                                                   // +0x38
    void* reserved40[6];    // +0x40
    int (*iniInt)(const char* file, const char* section, const char* key, int fallback); // +0x70
};

LoaderApi* g_api = nullptr;
bool g_initDone = false;
int g_initResult = 1;

int g_mode = 1;
int g_manualWhileLayerTravels = 0;
int g_logEvents = 1;
volatile LONG g_disabled = 0;
volatile LONG g_logManual = 0;
volatile LONG g_logSum = 0;
volatile LONG g_logCargo = 0;
volatile LONG g_logOffice = 0;
volatile LONG g_logOfficeCargo = 0;
volatile LONG g_logNoMaterial = 0;

// Tryb 3.
int g_officeWorkerPower = 100;   // procent: ile pracy daje jeden robotnik biura
int g_countRoadOffices = 0;
int g_autoMaterials = 0;
int g_officeBaseWorkers = 20;    // miejsca pracy w biurze budowy kolei niezaleznie od pojazdow
uint8_t* g_stubD = nullptr;
float g_pendingExtra = 0.0f;    // praca do doliczenia w najblizszym przejsciu sciezki ogolnej

// Podzial robotnikow biura miedzy place, ktore z niego korzystaja w jednym obiegu aktualizacji.
struct OfficeUse {
    void* office;
    int usesNow;
    int usesPrev;
};
OfficeUse g_offices[64];
int g_officeCount = 0;
void* g_cycleMarker = nullptr;
int g_callsSinceMarker = 0;
int g_sitesNow = 0;              // odcinki w fazie 10 policzone w biezacym obiegu aktualizacji
int g_sitesPrev = 0;             // i w poprzednim
ULONGLONG g_lastPoolLog = 0;
int g_poolLogs = 0;

uint8_t* g_base = nullptr;
uint8_t* g_stubPage = nullptr;
uint8_t* g_stubA = nullptr;
uint8_t* g_stubB = nullptr;
uint8_t* g_stubC = nullptr;

template <typename T>
inline T& At(void* p, size_t off) {
    return *reinterpret_cast<T*>(static_cast<uint8_t*>(p) + off);
}

inline size_t PtrCount(void* owner, size_t beginOff, size_t endOff, size_t elem) {
    uint8_t* b = At<uint8_t*>(owner, beginOff);
    uint8_t* e = At<uint8_t*>(owner, endOff);
    if (!b || e < b) return 0;
    return static_cast<size_t>(e - b) / elem;
}

void* CurrentPhase(void* site) {
    int idx = At<int>(site, kSitePhaseIndex);
    uint8_t* phases = At<uint8_t*>(site, kSitePhases);
    if (idx < 0 || !phases) return nullptr;
    return phases + static_cast<size_t>(idx) * kPhaseSize;
}

bool VehicleArrived(void* veh) {
    size_t points = PtrCount(veh, kVehPathBegin, kVehPathEnd, 12);
    return At<int>(veh, kVehPathPos) >= static_cast<int>(points);
}

bool VehicleIsTrackLayer(void* veh) {
    void* def = At<void*>(veh, kVehDef);
    if (!def) return false;
    size_t n = PtrCount(def, kDefSkillsBegin, kDefSkillsEnd, 16);
    uint8_t* skills = At<uint8_t*>(def, kDefSkillsBegin);
    for (size_t i = 0; i < n; ++i)
        if (*reinterpret_cast<int*>(skills + i * 16) == kSkillTrackLayer) return true;
    return false;
}

// Tryb 2: ukladarka nie jedzie po odcinku, wiec jej ladunek trzeba przeniesc na plac, tak jak robi to
// oryginalna sciezka pojazdu w miare ukladania. Zwraca przeniesiona ilosc.
float MoveLayerCargoToSite(void* site) {
    void* phase = CurrentPhase(site);
    if (!phase) return 0.0f;
    size_t reqCount = PtrCount(phase, kPhaseReqBegin, kPhaseReqEnd, 16);
    uint8_t* reqs = At<uint8_t*>(phase, kPhaseReqBegin);
    size_t vehCount = PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
    void** vehicles = At<void**>(site, kSiteVehiclesBegin);
    float moved = 0.0f;
    for (size_t v = 0; v < vehCount; ++v) {
        void* veh = vehicles[v];
        if (!veh || !VehicleIsTrackLayer(veh) || !VehicleArrived(veh)) continue;
        size_t cargoCount = PtrCount(veh, kVehCargoBegin, kVehCargoEnd, 16);
        uint8_t* cargo = At<uint8_t*>(veh, kVehCargoBegin);
        for (size_t r = 0; r < reqCount; ++r) {
            uint8_t* req = reqs + r * 16;
            void* res = *reinterpret_cast<void**>(req);
            if (!res || At<int>(res, kResourceIndex) == -1) continue;
            float& delivered = *reinterpret_cast<float*>(req + 8);
            float needed = *reinterpret_cast<float*>(req + 12);
            for (size_t c = 0; c < cargoCount; ++c) {
                uint8_t* entry = cargo + c * 16;
                if (*reinterpret_cast<void**>(entry) != res) continue;
                float& amount = *reinterpret_cast<float*>(entry + 8);
                float room = needed - delivered;
                if (room <= 0.0f || amount <= 0.0f) continue;
                float take = amount < room ? amount : room;
                amount -= take;
                delivered += take;
                moved += take;
            }
        }
    }
    return moved;
}

// Przenosi z ladunku jednego pojazdu na plac tyle, ile brakuje w biezacej fazie.
float MoveVehicleCargoToSite(void* veh, void* site) {
    void* phase = CurrentPhase(site);
    if (!phase || !veh) return 0.0f;
    size_t reqCount = PtrCount(phase, kPhaseReqBegin, kPhaseReqEnd, 16);
    uint8_t* reqs = At<uint8_t*>(phase, kPhaseReqBegin);
    size_t cargoCount = PtrCount(veh, kVehCargoBegin, kVehCargoEnd, 16);
    uint8_t* cargo = At<uint8_t*>(veh, kVehCargoBegin);
    float moved = 0.0f;
    for (size_t r = 0; r < reqCount; ++r) {
        uint8_t* req = reqs + r * 16;
        void* res = *reinterpret_cast<void**>(req);
        if (!res || At<int>(res, kResourceIndex) == -1) continue;
        float& delivered = *reinterpret_cast<float*>(req + 8);
        float needed = *reinterpret_cast<float*>(req + 12);
        for (size_t c = 0; c < cargoCount; ++c) {
            uint8_t* entry = cargo + c * 16;
            if (*reinterpret_cast<void**>(entry) != res) continue;
            float& amount = *reinterpret_cast<float*>(entry + 8);
            float room = needed - delivered;
            if (room <= 0.0f || amount <= 0.0f) continue;
            float take = amount < room ? amount : room;
            amount -= take;
            delivered += take;
            moved += take;
        }
    }
    return moved;
}

// Tryb 3: odcinek bez ukladarki bierze material z ladunku ukladarek nalezacych do jego biur budowy kolei -
// niezaleznie od tego, gdzie te ukladarki akurat sa (potwierdzone w grze: inaczej material zuzywal tylko
// odcinek, na ktorym stala ukladarka).
float MoveOfficeLayerCargoToSite(void* site) {
    size_t n = PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8);
    void** offices = At<void**>(site, kSiteOfficesBegin);
    float moved = 0.0f;
    for (size_t i = 0; i < n; ++i) {
        void* office = offices[i];
        if (!office) continue;
        void* def = At<void*>(office, kBuildingDef);
        if (!def || At<int>(def, kBuildingDefType) != kTypeConstructionOfficeRail) continue;
        size_t owned = PtrCount(office, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
        void** vehicles = At<void**>(office, kSiteVehiclesBegin);
        for (size_t v = 0; v < owned; ++v)
            if (vehicles[v] && VehicleIsTrackLayer(vehicles[v])) moved += MoveVehicleCargoToSite(vehicles[v], site);
    }
    return moved;
}

void LogLimited(volatile LONG* counter, const char* fmt, void* site, int a, int b) {
    if (!g_logEvents || !g_api || !g_api->log) return;
    if (InterlockedIncrement(counter) > 5) return;
    g_api->log(fmt, site, a, b);
}

void NextCycleIfMarker(void* site) {
    if (!g_cycleMarker || ++g_callsSinceMarker > 200000) {
        g_cycleMarker = site;
        g_callsSinceMarker = 0;
    } else if (site != g_cycleMarker) {
        return;
    } else {
        g_callsSinceMarker = 0;
    }
    int kept = 0;
    for (int i = 0; i < g_officeCount; ++i) {
        if (g_offices[i].usesNow == 0 && g_offices[i].usesPrev == 0) continue;  // biuro juz nieuzywane
        g_offices[kept] = {g_offices[i].office, 0, g_offices[i].usesNow};
        ++kept;
    }
    g_officeCount = kept;
}

// Ilu placow uzywalo biura w poprzednim obiegu (co najmniej 1); zapisuje uzycie w biezacym.
int OfficeShareDivisor(void* office) {
    for (int i = 0; i < g_officeCount; ++i) {
        if (g_offices[i].office != office) continue;
        ++g_offices[i].usesNow;
        return g_offices[i].usesPrev > 0 ? g_offices[i].usesPrev : g_offices[i].usesNow;
    }
    if (g_officeCount < 64) g_offices[g_officeCount++] = {office, 1, 0};
    return 1;
}

bool OfficeCounts(void* office) {
    void* def = At<void*>(office, kBuildingDef);
    if (!def) return false;
    int type = At<int>(def, kBuildingDefType);
    return type == kTypeConstructionOfficeRail || (g_countRoadOffices && type == kTypeConstructionOffice);
}

// Tryb 3: robotnicy obecni w biurach budowy kolei przypisanych do odcinka, podzieleni miedzy odcinki biura.
float OfficeCrew(void* site, int* officesOut, int* workersOut, bool* ownsLayerOut) {
    size_t n = PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8);
    void** offices = At<void**>(site, kSiteOfficesBegin);
    float crew = 0.0f;
    for (size_t i = 0; i < n; ++i) {
        void* office = offices[i];
        if (!office || !OfficeCounts(office)) continue;
        // pojazdy nalezace do biura: ta sama lista, z ktorej gra liczy miejsca pracy
        size_t owned = PtrCount(office, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
        void** ownedVehicles = At<void**>(office, kSiteVehiclesBegin);
        for (size_t v = 0; v < owned; ++v)
            if (ownedVehicles[v] && VehicleIsTrackLayer(ownedVehicles[v])) *ownsLayerOut = true;
        int present = static_cast<int>(PtrCount(office, kSiteWorkersBegin, kSiteWorkersEnd, 8));
        ++*officesOut;
        *workersOut += present;
        if (present <= 0) continue;
        crew += static_cast<float>(present) / static_cast<float>(OfficeShareDivisor(office));
    }
    return crew;
}

// Rejestr biur budowy kolei. Lista biur przy placu (plac+0x880) jest pusta, dopoki biuro nie wysle pojazdu,
// wiec biura sa zbierane w aktualizacji budynku (stub E wola NoteOffice dla kazdego budynku typu 28).
struct KnownOffice {
    void* office;
    ULONGLONG seen;
};
int g_officeAutoSitesLimit = 2;   // kopia office_auto_sites dostepna przed definicja ustawien
KnownOffice g_known[64];
int g_knownCount = 0;
volatile LONG g_logKnown = 0;

void NoteOfficeImpl(void* office) {
    ULONGLONG now = GetTickCount64();
    for (int i = 0; i < g_knownCount; ++i) {
        if (g_known[i].office == office) {
            g_known[i].seen = now;
            return;
        }
    }
    if (g_knownCount >= 64) return;
    g_known[g_knownCount++] = {office, now};
    if (g_logEvents && g_api && g_api->log && InterlockedIncrement(&g_logKnown) <= 8)
        g_api->log("RailManualLaying: rail construction office %p registered; person lists: bc0=%d c08=%d c20=%d, vehicles=%d, limit=%d", office,
                   static_cast<int>(PtrCount(office, 0xBC0, 0xBC8, 8)), static_cast<int>(PtrCount(office, 0xC08, 0xC10, 8)),
                   static_cast<int>(PtrCount(office, 0xC20, 0xC28, 8)),
                   static_cast<int>(PtrCount(office, kSiteVehiclesBegin, kSiteVehiclesEnd, 8)), At<int>(office, 0xDEC));
}

// --- automatyczne przypisywanie odcinkow biuru bez pojazdow --------------------------------------
// W oryginale biuro bierze budowe wtedy, gdy szuka pracy dla wolnego pojazdu; bez pojazdow nie bierze zadnej
// (potwierdzone w grze: reczne zaznaczenie dziala, automatyczne nie). Odcinki czekajace na biuro sa zbierane
// w aktualizacji budowy, a przypisanie robi sie w aktualizacji biura funkcja gry 0x161C90 - ta sama, ktora wola
// okno gry przy recznym zaznaczeniu (swiat, biuro, plac, odleglosc, 0, 0).
const uint32_t kRvaAssignOffice = 0x17A5E0;
const uint8_t kAssignOfficeBytes[] = {0x48, 0x8B, 0xC4, 0xF3, 0x0F, 0x11, 0x58, 0x20, 0x4C, 0x89, 0x40, 0x18, 0x48, 0x89, 0x50, 0x10};
const size_t kOfficeSitesBegin = 0xF90;   // wektor placow przypisanych do biura
const size_t kOfficeSitesEnd = 0xF98;
const size_t kOfficeAutoSearch = 0xFC8;   // int: zasieg automatycznego wyszukiwania, < 0 = wylaczone
const size_t kSiteActive = 0x879;         // bajt: budowa czeka na wykonawce
typedef void (*AssignOfficeFn)(void* world, void* office, void* site, float distance, char a5, char a6);

struct WaitingSite {
    void* site;
    ULONGLONG seen;
};
WaitingSite g_waiting[32];
int g_waitingCount = 0;
bool g_assignAvailable = false;
volatile LONG g_logAssign = 0;

bool SiteWaitsForOffice(void* site) {
    void* phase = CurrentPhase(site);
    if (!phase || At<int>(phase, kPhaseType) != kPhaseRailwayLaying) return false;
    if (PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8) != 0) return false;
    if (PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8) != 0) return false;
    if (At<uint8_t>(site, kSiteActive) == 0 || At<uint8_t>(site, 0x608) != 0 || At<uint8_t>(site, 0x609) != 0) return false;
    if (At<void*>(site, kBuildingDef) != nullptr) return false;   // budynek, nie odcinek infrastruktury
    return At<float>(site, 0x604) < 1.0f;
}

void NoteWaitingSite(void* site) {
    ULONGLONG now = GetTickCount64();
    for (int i = 0; i < g_waitingCount; ++i) {
        if (g_waiting[i].site == site) {
            g_waiting[i].seen = now;
            return;
        }
    }
    if (g_waitingCount < 32) {
        g_waiting[g_waitingCount++] = {site, now};
        return;
    }
    int oldest = 0;
    for (int i = 1; i < 32; ++i)
        if (g_waiting[i].seen < g_waiting[oldest].seen) oldest = i;
    g_waiting[oldest] = {site, now};
}

void TryAutoAssign(void* office, void* world) {
    if (!g_assignAvailable || g_officeAutoSitesLimit <= 0 || !world || g_waitingCount == 0) return;
    if (At<int>(office, kOfficeAutoSearch) < 0) return;                  // wyszukiwanie wylaczone w biurze
    if (At<float>(office, 0x604) < 1.0f) return;                         // biuro jeszcze w budowie
    if (static_cast<int>(PtrCount(office, kOfficeSitesBegin, kOfficeSitesEnd, 8)) >= g_officeAutoSitesLimit) return;
    ULONGLONG now = GetTickCount64();
    for (int i = g_waitingCount - 1; i >= 0; --i) {
        void* site = g_waiting[i].site;
        bool fresh = now - g_waiting[i].seen < 1500;   // plac byl aktualizowany przed chwila, wiec nadal istnieje
        g_waiting[i] = g_waiting[--g_waitingCount];
        if (!fresh || !SiteWaitsForOffice(site)) continue;
        reinterpret_cast<AssignOfficeFn>(g_base + kRvaAssignOffice)(world, office, site, 0.0f, 0, 0);
        if (g_logEvents && g_api && g_api->log && InterlockedIncrement(&g_logAssign) <= 20)
            g_api->log("RailManualLaying: office %p took section %p by itself (offices on the section now %d, sections of the office %d)", office, site,
                       static_cast<int>(PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8)),
                       static_cast<int>(PtrCount(office, kOfficeSitesBegin, kOfficeSitesEnd, 8)));
        return;   // jedno przypisanie na aktualizacje biura
    }
}

extern "C" void RailManualLaying_NoteOffice(void* office, void* world) {
    if (g_disabled || !office) return;
    __try {
        NoteOfficeImpl(office);
        TryAutoAssign(office, world);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        if (InterlockedExchange(&g_disabled, 1) == 0 && g_api && g_api->log)
            g_api->log("RailManualLaying: fault while assigning a section automatically - plugin disabled until the game is restarted");
    }
}

// Pracownicy obecni we wszystkich biurach budowy kolei widzianych w ostatnich 20 sekundach.
int OfficePool(int* officesOut, bool* ownsLayerOut, int* altListsOut) {
    ULONGLONG now = GetTickCount64();
    int workers = 0;
    for (int i = 0; i < g_knownCount; ++i) {
        if (now - g_known[i].seen > 20000) continue;
        void* office = g_known[i].office;
        // pojazdy nalezace do biura: ta sama lista, z ktorej gra liczy miejsca pracy
        size_t owned = PtrCount(office, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
        void** ownedVehicles = At<void**>(office, kSiteVehiclesBegin);
        for (size_t v = 0; v < owned; ++v)
            if (ownedVehicles[v] && VehicleIsTrackLayer(ownedVehicles[v])) *ownsLayerOut = true;
        ++*officesOut;
        workers += static_cast<int>(PtrCount(office, kSiteWorkersBegin, kSiteWorkersEnd, 8));
        *altListsOut += static_cast<int>(PtrCount(office, 0xC08, 0xC10, 8)) * 1000 + static_cast<int>(PtrCount(office, 0xC20, 0xC28, 8));
    }
    return workers;
}


// Zalogi ukladarek, ktore dojechaly na plac (w sciezce ogolnej gra ich nie liczy).
int LayerCrewOnSite(void* site) {
    size_t n = PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
    void** vehicles = At<void**>(site, kSiteVehiclesBegin);
    int crew = 0;
    for (size_t i = 0; i < n; ++i) {
        void* veh = vehicles[i];
        if (veh && VehicleIsTrackLayer(veh) && VehicleArrived(veh))
            crew += static_cast<int>(PtrCount(veh, kVehCrewBegin, kVehCrewEnd, 8));
    }
    return crew;
}

// Najmniejszy stosunek dostarczono/potrzeba wsrod materialow biezacej fazy; opcjonalnie uzupelnia braki.
float MaterialRatio(void* site, bool fill) {
    void* phase = CurrentPhase(site);
    if (!phase) return 0.0f;
    size_t reqCount = PtrCount(phase, kPhaseReqBegin, kPhaseReqEnd, 16);
    uint8_t* reqs = At<uint8_t*>(phase, kPhaseReqBegin);
    float ratio = 1.0f;
    for (size_t r = 0; r < reqCount; ++r) {
        uint8_t* req = reqs + r * 16;
        void* res = *reinterpret_cast<void**>(req);
        if (!res || At<int>(res, kResourceIndex) == -1) continue;
        float& delivered = *reinterpret_cast<float*>(req + 8);
        float needed = *reinterpret_cast<float*>(req + 12);
        if (needed <= 0.0f) continue;
        if (fill && delivered < needed) delivered = needed;
        float x = delivered / needed;
        if (x < ratio) ratio = x;
    }
    return ratio;
}

int g_materialAheadPermille = 20;  // zapas materialu na placu ponad biezacy postep, w promilach odcinka

bool AnyLayerArrived(void* site) {
    size_t n = PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
    void** vehicles = At<void**>(site, kSiteVehiclesBegin);
    for (size_t i = 0; i < n; ++i)
        if (vehicles[i] && VehicleIsTrackLayer(vehicles[i]) && VehicleArrived(vehicles[i])) return true;
    return false;
}

// Magazyny budynku: wektor rekordow po 0xE0 bajtow pod +0x970..+0x978; w rekordzie wektor wpisow po 16 bajtow
// (zasob*, ilosc pod +8) pod +0..+8, typ magazynu pod +0x90 (0x11 pomijany przez gre).
const size_t kBuildingStoragesBegin = 0x970;
const size_t kBuildingStoragesEnd = 0x978;
const size_t kStorageSize = 0xE0;
const size_t kStorageType = 0x90;

// Odcinek bez ukladarki bierze brakujacy material prosto z magazynow swoich biur budowy kolei.
float TakeFromOfficeStorage(void* site) {
    void* phase = CurrentPhase(site);
    if (!phase) return 0.0f;
    size_t reqCount = PtrCount(phase, kPhaseReqBegin, kPhaseReqEnd, 16);
    uint8_t* reqs = At<uint8_t*>(phase, kPhaseReqBegin);
    size_t officeCount = PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8);
    void** offices = At<void**>(site, kSiteOfficesBegin);
    // Material jest pobierany stopniowo: tylko tyle, zeby na placu bylo go na biezacy postep fazy plus maly
    // zapas. (Pobieranie calosci naraz w grze oproznialo magazyn na rzecz jednego odcinka.)
    int idx = At<int>(site, kSitePhaseIndex);
    uint8_t* phases = At<uint8_t*>(site, kSitePhases);
    float end = *reinterpret_cast<float*>(static_cast<uint8_t*>(phase));
    float begin = idx > 0 ? *reinterpret_cast<float*>(phases + static_cast<size_t>(idx - 1) * kPhaseSize) : 0.0f;
    float span = end - begin;
    float fraction = span > 0.0f ? (At<float>(site, 0x604) - begin) / span : 0.0f;
    if (!(fraction >= 0.0f)) fraction = 0.0f;
    float targetFraction = fraction + static_cast<float>(g_materialAheadPermille) / 1000.0f;
    if (targetFraction > 1.0f) targetFraction = 1.0f;
    float moved = 0.0f;
    for (size_t o = 0; o < officeCount; ++o) {
        void* office = offices[o];
        if (!office || !OfficeCounts(office)) continue;
        size_t storageCount = PtrCount(office, kBuildingStoragesBegin, kBuildingStoragesEnd, kStorageSize);
        uint8_t* storages = At<uint8_t*>(office, kBuildingStoragesBegin);
        for (size_t s = 0; s < storageCount && s < 64; ++s) {
            uint8_t* storage = storages + s * kStorageSize;
            if (*reinterpret_cast<int*>(storage + kStorageType) == 0x11) continue;
            uint8_t* entries = *reinterpret_cast<uint8_t**>(storage);
            uint8_t* entriesEnd = *reinterpret_cast<uint8_t**>(storage + 8);
            if (!entries || entriesEnd < entries) continue;
            size_t entryCount = static_cast<size_t>(entriesEnd - entries) / 16;
            for (size_t r = 0; r < reqCount; ++r) {
                uint8_t* req = reqs + r * 16;
                void* res = *reinterpret_cast<void**>(req);
                if (!res || At<int>(res, kResourceIndex) == -1) continue;
                float& delivered = *reinterpret_cast<float*>(req + 8);
                float needed = *reinterpret_cast<float*>(req + 12);
                for (size_t e = 0; e < entryCount && e < 256; ++e) {
                    uint8_t* entry = entries + e * 16;
                    if (*reinterpret_cast<void**>(entry) != res) continue;
                    float& amount = *reinterpret_cast<float*>(entry + 8);
                    float room = needed * targetFraction - delivered;
                    if (room <= 0.0f || !(amount > 0.0f)) continue;
                    float take = amount < room ? amount : room;
                    amount -= take;
                    delivered += take;
                    moved += take;
                }
            }
        }
    }
    return moved;
}

int g_layerPowerPercent = 100;  // ile wlasnej wydajnosci ukladarki doliczac na jej odcinku
ULONGLONG g_lastLayerLog = 0;
int g_layerLogs = 0;
int g_diagNative = 0; // odcinki z pracujaca ukladarka zostawione grze
int g_diagTravel = 0;   // odcinki z pojazdem na liscie, ale bez ukladarki na miejscu

int DecideOfficeMode(void* site, int hasVehicles, int workers, int vehicles) {
    NextCycleIfMarker(site);
    // Potwierdzone w grze 2026-10-12: po aktywowaniu budowy odcinka biuro jest na liscie plac+0x880,
    // a pracownicy obecni w biurze na liscie biuro+0xBC0.
    int offices = 0, officeWorkers = 0;
    bool ownsLayer = false;
    float crew = OfficeCrew(site, &offices, &officeWorkers, &ownsLayer);
    int cap = At<int>(site, kSiteMaxWorkers) - workers;
    if (cap < 0) cap = 0;
    if (crew > static_cast<float>(cap)) crew = static_cast<float>(cap);
    float extra = crew * (static_cast<float>(g_officeWorkerPower) / 100.0f);

    // Ukladarka pracuje na odcinku: zostaje oryginalna sciezka pojazdu (jazda po odcinku, material z ladunku,
    // powrot do biura po nowy ladunek i zaloge). Praca robotnikow biura jest doliczana w tej sciezce (stub H).
    // Wersja, ktora kierowala taki odcinek do sciezki ogolnej, powodowala w grze szarpanie ukladarki.
    // Lista pojazdow odcinka (plac+0xC70) zawiera tylko pojazdy, ktore sa juz na odcinku - potwierdzone w grze:
    // dodatkowy warunek "dojechal" (pojazd+0x768) dla ukladarki nigdy nie byl spelniony i odcinek z pracujaca
    // ukladarka trafial do sciezki ogolnej, co dawalo schodkowa budowe i szarpanie.
    if (hasVehicles) {
        if (g_logEvents >= 2) AnyLayerArrived(site) ? ++g_diagNative : ++g_diagTravel;
        // Wlasna wydajnosc ukladarki (pierwszy parametr umiejetnosci, UK-25: 175) doliczana do pracy zalogi
        // i robotnikow biura - w grze sama zaloga nie dawala widocznego przyspieszenia.
        float bonus = 0.0f;
        int layerCrew = 0, layers = 0;
        size_t n = PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8);
        void** list = At<void**>(site, kSiteVehiclesBegin);
        for (size_t i = 0; i < n; ++i) {
            void* veh = list[i];
            if (!veh) continue;
            void* def = At<void*>(veh, kVehDef);
            if (!def) continue;
            size_t skillCount = PtrCount(def, kDefSkillsBegin, kDefSkillsEnd, 16);
            uint8_t* skills = At<uint8_t*>(def, kDefSkillsBegin);
            for (size_t s = 0; s < skillCount; ++s) {
                if (*reinterpret_cast<int*>(skills + s * 16) != kSkillTrackLayer) continue;
                bonus += *reinterpret_cast<float*>(skills + s * 16 + 4);
                layerCrew += static_cast<int>(PtrCount(veh, kVehCrewBegin, kVehCrewEnd, 8));
                ++layers;
                break;
            }
        }
        bonus *= static_cast<float>(g_layerPowerPercent) / 100.0f;
        if (g_logEvents >= 2 && g_api && g_api->log) {
            ULONGLONG now = GetTickCount64();
            if (now - g_lastLayerLog >= 15000 && g_layerLogs < 40) {
                g_lastLayerLog = now;
                ++g_layerLogs;
                g_api->log("RailManualLaying diag: section %p with a vehicle - track layers=%d, crew in track layers=%d, layer bonus=%d, office work*10=%d, progress*1000=%d",
                           site, layers, layerCrew, static_cast<int>(bonus), static_cast<int>(extra * 10.0f),
                           static_cast<int>(At<float>(site, 0x604) * 1000.0f));
            }
        }
        g_pendingExtra = extra + bonus;
        return 0;
    }
    if (workers <= 0 && extra <= 0.0f) return 0;

    // Material: 0 = z magazynu biura budowy kolei; 1 = zawsze dopisywany; 2 = dopisywany, gdy biuro nie ma ukladarki
    bool fill = offices > 0 && (g_autoMaterials == 1 || (g_autoMaterials == 2 && !ownsLayer));
    if (!fill) {
        float taken = TakeFromOfficeStorage(site);
        if (taken > 0.0f)
            LogLimited(&g_logOfficeCargo, "RailManualLaying: section %p - material taken from the rail construction office storage (workers on site %d, vehicles %d)", site, workers, vehicles);
    }
    float ratio = MaterialRatio(site, fill);
    if (ratio <= 0.0f)
        LogLimited(&g_logNoMaterial, "RailManualLaying: section %p - no material on site, work is stopped (offices %d, workers in offices %d)", site, offices, officeWorkers);
    LogLimited(&g_logOffice, "RailManualLaying: section %p - mode 3, rail offices %d, workers in offices %d", site, offices, officeWorkers);
    g_pendingExtra = extra;
    return 1;
}

// --- diagnostyka (log_events = 2) --------------------------------------------------------------
struct Diag {
    int callsNoVehicle, callsVehicle, noPhase, phase10, otherPhase, lastOtherType;
    int sitesWithOffices, railOffices, officeWorkers, returned1;
    ULONGLONG lastSummary;
    int summaries;
    void* seen[12];
    int seenCount;
} g_diag;

void DiagSite(void* site, int hasVehicles) {
    for (int i = 0; i < g_diag.seenCount; ++i)
        if (g_diag.seen[i] == site) return;
    if (g_diag.seenCount >= 12) return;
    g_diag.seen[g_diag.seenCount++] = site;
    int offices = static_cast<int>(PtrCount(site, kSiteOfficesBegin, kSiteOfficesEnd, 8));
    g_api->log("RailManualLaying diag: section %p phase10, vehicles listed=%d, workers on site=%d, offices assigned=%d, capacity=%d, progress*1000=%d",
               site, hasVehicles ? static_cast<int>(PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8)) : 0,
               static_cast<int>(PtrCount(site, kSiteWorkersBegin, kSiteWorkersEnd, 8)), offices, At<int>(site, kSiteMaxWorkers),
               static_cast<int>(At<float>(site, 0x604) * 1000.0f));
    void** list = At<void**>(site, kSiteOfficesBegin);
    for (int i = 0; i < offices && i < 4; ++i) {
        void* office = list[i];
        if (!office) continue;
        void* def = At<void*>(office, kBuildingDef);
        g_api->log("RailManualLaying diag:   office %p type=%d, person lists: bc0=%d c08=%d c20=%d, vehicles=%d", office,
                   def ? At<int>(def, kBuildingDefType) : -1, static_cast<int>(PtrCount(office, 0xBC0, 0xBC8, 8)),
                   static_cast<int>(PtrCount(office, 0xC08, 0xC10, 8)), static_cast<int>(PtrCount(office, 0xC20, 0xC28, 8)),
                   static_cast<int>(PtrCount(office, kSiteVehiclesBegin, kSiteVehiclesEnd, 8)));
    }
}

void DiagSummary() {
    ULONGLONG now = GetTickCount64();
    if (now - g_diag.lastSummary < 15000 || g_diag.summaries >= 40) return;
    g_diag.lastSummary = now;
    ++g_diag.summaries;
    g_api->log("RailManualLaying diag: calls without vehicle=%d, with vehicle=%d, no phase=%d, phase10=%d, other phase=%d (last type %d), result 1=%d",
               g_diag.callsNoVehicle, g_diag.callsVehicle, g_diag.noPhase, g_diag.phase10, g_diag.otherPhase, g_diag.lastOtherType,
               g_diag.returned1);
    g_api->log("RailManualLaying diag: with vehicle - track layer flagged arrived=%d, not flagged=%d", g_diagNative,
               g_diagTravel);
}

int DecideCore(void* site, int hasVehicles);

// 1 = plac idzie ogolna sciezka budowy, 0 = zachowanie oryginalne.
int DecideImpl(void* site, int hasVehicles) {
    g_pendingExtra = 0.0f;
    const bool diag = g_logEvents >= 2 && g_api && g_api->log;
    if (diag) {
        hasVehicles ? ++g_diag.callsVehicle : ++g_diag.callsNoVehicle;
        void* phase = CurrentPhase(site);
        if (!phase) {
            ++g_diag.noPhase;
        } else if (At<int>(phase, kPhaseType) != kPhaseRailwayLaying) {
            ++g_diag.otherPhase;
            g_diag.lastOtherType = At<int>(phase, kPhaseType);
        } else {
            ++g_diag.phase10;
            DiagSite(site, hasVehicles);
        }
    }
    int result = DecideCore(site, hasVehicles);
    if (diag) {
        g_diag.returned1 += result;
        DiagSummary();
    }
    return result;
}

int DecideCore(void* site, int hasVehicles) {
    void* phase = CurrentPhase(site);
    if (!phase || At<int>(phase, kPhaseType) != kPhaseRailwayLaying) return 0;
    if (g_mode == 3 && !hasVehicles && SiteWaitsForOffice(site)) NoteWaitingSite(site);
    int workers = static_cast<int>(PtrCount(site, kSiteWorkersBegin, kSiteWorkersEnd, 8));
    int vehicles = static_cast<int>(PtrCount(site, kSiteVehiclesBegin, kSiteVehiclesEnd, 8));
    if (g_mode == 3) return DecideOfficeMode(site, hasVehicles, workers, vehicles);

    if (!hasVehicles) {
        if (workers <= 0) return 0;  // nic do zrobienia - zostaje oryginalne pominiecie
        LogLimited(&g_logManual, "RailManualLaying: section %p - track laid by %d on-site workers without a track builder (vehicles %d)", site, workers, vehicles);
        return 1;
    }
    if (g_mode == 2) {
        float moved = MoveLayerCargoToSite(site);
        if (moved > 0.0f)
            LogLimited(&g_logCargo, "RailManualLaying: section %p - track builder cargo moved to the site (workers %d, vehicles %d)", site, workers, vehicles);
        LogLimited(&g_logSum, "RailManualLaying: section %p - mode 2, work of workers (%d) and machines (%d) is summed", site, workers, vehicles);
        return 1;
    }
    if (g_manualWhileLayerTravels && workers > 0) {
        void* first = *At<void**>(site, kSiteVehiclesBegin);
        if (first && !VehicleArrived(first)) return 1;
    }
    return 0;
}

extern "C" int RailManualLaying_Decide(void* site, int hasVehicles) {
    if (g_disabled || !site) return 0;
    __try {
        return DecideImpl(site, hasVehicles);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        g_pendingExtra = 0.0f;
        if (InterlockedExchange(&g_disabled, 1) == 0 && g_api && g_api->log)
            g_api->log("RailManualLaying: fault while reading a game object - plugin disabled until the game is restarted, the game runs as original");
        return 0;
    }
}

// --- generowanie stubow ----------------------------------------------------------------------
struct Emitter {
    uint8_t* p;
    void bytes(std::initializer_list<uint8_t> b) {
        for (uint8_t x : b) *p++ = x;
    }
    void u32(uint32_t v) {
        memcpy(p, &v, 4);
        p += 4;
    }
    // jcc/jmp rel32 do etykiety uzupelnianej pozniej; zwraca miejsce przesuniecia
    uint8_t* jcc32(uint8_t cc) {
        *p++ = 0x0F;
        *p++ = cc;
        p += 4;
        return p - 4;
    }
    static void bind(uint8_t* fix, uint8_t* target) {
        int32_t rel = static_cast<int32_t>(target - (fix + 4));
        memcpy(fix, &rel, 4);
    }
    // instrukcja z operandem [rip+disp32] wskazujacym na slot danych
    void ripSlot(std::initializer_list<uint8_t> opcode, uint8_t* slot) {
        bytes(opcode);
        int32_t rel = static_cast<int32_t>(slot - (p + 4));
        memcpy(p, &rel, 4);
        p += 4;
    }
};

// Sloty danych na stronie stubow.
uint8_t* Slot(int i) { return g_stubPage + 0x800 + i * 8; }
enum { kSlotHelper, kSlotGeneral, kSlotSkip, kSlotBack, kSlotExtra, kSlotInjectBack, kSlotCapacityBack, kSlotClampBack, kSlotUiMaxBack, kSlotNoteOffice, kSlotAutoSearchBack, kSlotVehicleWorkBack };

// Przycinanie limitu w aktualizacji budynku: dla biura budowy kolei (typ 28) suma z pojazdow + baza.
void EmitClampStub(Emitter& e, int baseWorkers) {
    e.bytes({0x49, 0x8B, 0x87, 0x18, 0x03, 0x00, 0x00});  // mov rax, [r15+0x318]
    e.bytes({0x48, 0x85, 0xC0});                          // test rax, rax
    uint8_t* jzSkip = e.jcc32(0x84);                      // jz skip
    e.bytes({0x83, 0xB8, 0x68, 0x03, 0x00, 0x00, 0x1C});  // cmp dword [rax+0x368], 0x1c
    uint8_t* jneSkip = e.jcc32(0x85);                     // jne skip
    e.bytes({0x41, 0x81, 0xC2});                          // add r10d, imm32
    e.u32(static_cast<uint32_t>(baseWorkers));
    // Zgloszenie biura (r15) i swiata (r13) do DLL: stad biuro bez pojazdow samo bierze czekajace odcinki.
    // Wszystkie rejestry ulotne poza rax sa zachowane; rsp jest w tym miejscu wyrownany do 16.
    e.bytes({0x51, 0x52, 0x41, 0x50, 0x41, 0x51, 0x41, 0x52, 0x41, 0x53});   // push rcx, rdx, r8, r9, r10, r11
    e.bytes({0x48, 0x81, 0xEC, 0x80, 0x00, 0x00, 0x00});                     // sub rsp, 0x80
    e.bytes({0x0F, 0x11, 0x44, 0x24, 0x20});
    e.bytes({0x0F, 0x11, 0x4C, 0x24, 0x30});
    e.bytes({0x0F, 0x11, 0x54, 0x24, 0x40});
    e.bytes({0x0F, 0x11, 0x5C, 0x24, 0x50});
    e.bytes({0x0F, 0x11, 0x64, 0x24, 0x60});
    e.bytes({0x0F, 0x11, 0x6C, 0x24, 0x70});
    e.bytes({0x4C, 0x89, 0xF9});                                             // mov rcx, r15
    e.bytes({0x4C, 0x89, 0xEA});                                             // mov rdx, r13
    e.ripSlot({0xFF, 0x15}, Slot(kSlotNoteOffice));                          // call [NoteOffice]
    e.bytes({0x0F, 0x10, 0x44, 0x24, 0x20});
    e.bytes({0x0F, 0x10, 0x4C, 0x24, 0x30});
    e.bytes({0x0F, 0x10, 0x54, 0x24, 0x40});
    e.bytes({0x0F, 0x10, 0x5C, 0x24, 0x50});
    e.bytes({0x0F, 0x10, 0x64, 0x24, 0x60});
    e.bytes({0x0F, 0x10, 0x6C, 0x24, 0x70});
    e.bytes({0x48, 0x81, 0xC4, 0x80, 0x00, 0x00, 0x00});                     // add rsp, 0x80
    e.bytes({0x41, 0x5B, 0x41, 0x5A, 0x41, 0x59, 0x41, 0x58, 0x5A, 0x59});   // pop r11, r10, r9, r8, rdx, rcx
    Emitter::bind(jneSkip, e.p);
    Emitter::bind(jzSkip, e.p);
    e.bytes({0x45, 0x39, 0x97, 0xEC, 0x0D, 0x00, 0x00});  // skip: cmp [r15+0xdec], r10d   (wyparte)
    e.ripSlot({0xFF, 0x25}, Slot(kSlotClampBack));        // jmp [back] - flagi z cmp zostaja dla jle
    e.bytes({0xCC});
}

// Okno biura: gorna granica liczby pracownikow (edi) dla typu 28.
void EmitUiMaxStub(Emitter& e, int baseWorkers) {
    e.bytes({0x41, 0x8B, 0xFB});                          // mov edi, r11d              (wyparte)
    e.bytes({0x81, 0xC7});                                // add edi, imm32
    e.u32(static_cast<uint32_t>(baseWorkers));
    e.bytes({0x49, 0x8B, 0x84, 0x24, 0x78, 0x0C, 0x00, 0x00});  // mov rax, [r12+0xc78]  (wyparte)
    e.ripSlot({0xFF, 0x25}, Slot(kSlotUiMaxBack));        // jmp [back]
    e.bytes({0xCC});
}

// Automatyczne wyszukiwanie: biuro budowy kolei (typ 28) liczy sie tak, jakby mialo o `extraSites` wolnych
// pojazdow wiecej - bez pojazdow moze wiec samo wziac tyle budow.
void EmitAutoSearchStub(Emitter& e, int extraSites) {
    e.bytes({0x49, 0x8B, 0x87, 0x18, 0x03, 0x00, 0x00});  // mov rax, [r15+0x318]
    e.bytes({0x48, 0x85, 0xC0});                          // test rax, rax
    e.bytes({0x74, 0x10});                                // jz skip
    e.bytes({0x83, 0xB8, 0x68, 0x03, 0x00, 0x00, 0x1C});  // cmp dword [rax+0x368], 0x1c
    e.bytes({0x75, 0x07});                                // jne skip
    e.bytes({0x41, 0x81, 0xC5});                          // add r13d, imm32
    e.u32(static_cast<uint32_t>(extraSites));
    e.bytes({0x49, 0x8B, 0x87, 0x98, 0x0F, 0x00, 0x00});  // skip: mov rax, [r15+0xf98]   (wyparte)
    e.ripSlot({0xFF, 0x25}, Slot(kSlotAutoSearchBack));   // jmp [back]
    e.bytes({0xCC});
}

// Sciezka pojazdu: po policzeniu pracy zalogi ukladarki (xmm9) doliczana jest praca robotnikow biura.
void EmitVehicleWorkStub(Emitter& e) {
    e.ripSlot({0x48, 0x8B, 0x05}, Slot(kSlotExtra));       // mov rax, [slot] = &g_pendingExtra
    e.bytes({0xF3, 0x44, 0x0F, 0x58, 0x08});               // addss xmm9, [rax]
    e.bytes({0xC7, 0x00, 0x00, 0x00, 0x00, 0x00});         // mov dword [rax], 0
    e.bytes({0x8B, 0x87, 0x28, 0x06, 0x00, 0x00});         // mov eax, [rdi+0x628]   (wyparte)
    e.ripSlot({0xFF, 0x25}, Slot(kSlotVehicleWorkBack));   // jmp [back]
    e.bytes({0xCC});
}

uint8_t* g_stubH = nullptr;
int g_officeAutoSites = 2;
uint8_t* g_stubG = nullptr;
uint8_t* g_stubE = nullptr;
uint8_t* g_stubF = nullptr;

// Zastepuje `size` bajtow skokiem do stubu i dopelnia nop-ami.
bool PatchJump(uint8_t* at, size_t size, uint8_t* stub) {
    if (size < 5 || size > 16) return false;
    intptr_t d = stub - (at + 5);
    if (d < -0x7FFF0000ll || d > 0x7FFF0000ll) return false;
    uint8_t buf[16];
    memset(buf, 0x90, sizeof(buf));
    buf[0] = 0xE9;
    int32_t rel = static_cast<int32_t>(d);
    memcpy(buf + 1, &rel, 4);
    DWORD old = 0, tmp = 0;
    if (!VirtualProtect(at, size, PAGE_EXECUTE_READWRITE, &old)) return false;
    memcpy(at, buf, size);
    VirtualProtect(at, size, old, &tmp);
    FlushInstructionCache(GetCurrentProcess(), at, size);
    return true;
}

// Tryb 3: stala liczba miejsc pracy w biurze budowy kolei dodana do sumy z pojazdow (r11d).
void EmitCapacityStub(Emitter& e, int baseWorkers) {
    e.bytes({0x41, 0x81, 0xC3});                       // add r11d, imm32
    e.u32(static_cast<uint32_t>(baseWorkers));
    e.bytes({0x44, 0x89, 0x9F, 0xEC, 0x0D, 0x00, 0x00}); // mov [rdi+0xdec], r11d   (wyparte)
    e.ripSlot({0xFF, 0x25}, Slot(kSlotCapacityBack));  // jmp [back]
    e.bytes({0xCC});
}

// Tryb 3: doliczenie pracy robotnikow biura do sumy pracy (xmm7) w sciezce ogolnej. rax jest w tym miejscu wolny.
void EmitInjectStub(Emitter& e) {
    e.bytes({0x66, 0x0F, 0x6E, 0xF6});              // movd xmm6, esi        (wyparte)
    e.bytes({0x0F, 0x5B, 0xF6});                    // cvtdq2ps xmm6, xmm6   (wyparte)
    e.ripSlot({0x48, 0x8B, 0x05}, Slot(kSlotExtra)); // mov rax, [slot] = &g_pendingExtra
    e.bytes({0xF3, 0x0F, 0x58, 0x38});              // addss xmm7, [rax]
    e.bytes({0xC7, 0x00, 0x00, 0x00, 0x00, 0x00});  // mov dword [rax], 0
    e.ripSlot({0xFF, 0x25}, Slot(kSlotInjectBack)); // jmp [back]
    e.bytes({0xCC});
}

// Wspolna tresc: jesli biezaca faza to 10, zapytaj Decide(site, hasVehicles); wynik != 0 -> sciezka ogolna.
// Stan przy wejsciu: rdi = plac, rax i flagi wolne. Wszystkie rejestry ulotne poza rax sa zachowywane.
void EmitStub(Emitter& e, int hasVehicles, bool vehicleVariant) {
    // Typ fazy sprawdza Decide - dzieki temu diagnostyka widzi kazde przejscie przez to miejsce.
    e.bytes({0x51, 0x52, 0x41, 0x50, 0x41, 0x51, 0x41, 0x52, 0x41, 0x53});   // push rcx, rdx, r8, r9, r10, r11
    e.bytes({0x48, 0x81, 0xEC, 0x80, 0x00, 0x00, 0x00});                     // sub rsp, 0x80
    e.bytes({0x0F, 0x11, 0x44, 0x24, 0x20});                                 // movups [rsp+0x20], xmm0
    e.bytes({0x0F, 0x11, 0x4C, 0x24, 0x30});                                 // movups [rsp+0x30], xmm1
    e.bytes({0x0F, 0x11, 0x54, 0x24, 0x40});                                 // movups [rsp+0x40], xmm2
    e.bytes({0x0F, 0x11, 0x5C, 0x24, 0x50});                                 // movups [rsp+0x50], xmm3
    e.bytes({0x0F, 0x11, 0x64, 0x24, 0x60});                                 // movups [rsp+0x60], xmm4
    e.bytes({0x0F, 0x11, 0x6C, 0x24, 0x70});                                 // movups [rsp+0x70], xmm5
    e.bytes({0x48, 0x89, 0xF9});                                             // mov rcx, rdi
    e.bytes({0xBA});                                                         // mov edx, hasVehicles
    e.u32(static_cast<uint32_t>(hasVehicles));
    e.ripSlot({0xFF, 0x15}, Slot(kSlotHelper));                              // call [helper]
    e.bytes({0x0F, 0x10, 0x44, 0x24, 0x20});                                 // movups xmm0, [rsp+0x20]
    e.bytes({0x0F, 0x10, 0x4C, 0x24, 0x30});
    e.bytes({0x0F, 0x10, 0x54, 0x24, 0x40});
    e.bytes({0x0F, 0x10, 0x5C, 0x24, 0x50});
    e.bytes({0x0F, 0x10, 0x64, 0x24, 0x60});
    e.bytes({0x0F, 0x10, 0x6C, 0x24, 0x70});
    e.bytes({0x48, 0x81, 0xC4, 0x80, 0x00, 0x00, 0x00});                     // add rsp, 0x80
    e.bytes({0x41, 0x5B, 0x41, 0x5A, 0x41, 0x59, 0x41, 0x58, 0x5A, 0x59});   // pop r11, r10, r9, r8, rdx, rcx
    e.bytes({0x85, 0xC0});                                                   // test eax, eax
    uint8_t* jzOrig = e.jcc32(0x84);                                         // jz orig

    e.bytes({0xC7, 0x87});                                                   // mov dword [rdi+0xfc0], 0
    e.u32(0xFC0);
    e.u32(0);
    e.ripSlot({0xFF, 0x25}, Slot(kSlotGeneral));                             // jmp [general]

    uint8_t* orig = e.p;
    Emitter::bind(jzOrig, orig);
    if (vehicleVariant) {
        e.bytes({0x44, 0x88, 0x6C, 0x24, 0x5C});                             // mov [rsp+0x5c], r13b (wyparta instrukcja)
        e.ripSlot({0xFF, 0x25}, Slot(kSlotBack));                            // jmp [back]
    } else {
        e.ripSlot({0xFF, 0x25}, Slot(kSlotSkip));                            // jmp [skip]
    }
    e.bytes({0xCC});
}

uint8_t* AllocNear(uint8_t* target, size_t size) {
    SYSTEM_INFO si;
    GetSystemInfo(&si);
    const uintptr_t gran = si.dwAllocationGranularity;
    const uintptr_t t = reinterpret_cast<uintptr_t>(target);
    const uintptr_t span = 0x70000000;
    uintptr_t lo = t > span ? t - span : gran;
    uintptr_t hi = t + span;
    for (uintptr_t a = (lo + gran - 1) / gran * gran; a < hi; a += gran) {
        MEMORY_BASIC_INFORMATION mbi;
        if (!VirtualQuery(reinterpret_cast<void*>(a), &mbi, sizeof(mbi))) continue;
        if (mbi.State != MEM_FREE) continue;
        void* p = VirtualAlloc(reinterpret_cast<void*>(a), size, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
        if (p) return static_cast<uint8_t*>(p);
    }
    return nullptr;
}

bool InRel32(uint8_t* from, uint8_t* to) {
    intptr_t d = to - from;
    return d > -0x7FFF0000ll && d < 0x7FFF0000ll;
}

void Log(const char* msg) {
    if (g_api && g_api->log) g_api->log("%s", msg);
}

int Install() {
    LoaderApi* api = g_api;
    if (api->version < 3 || api->size < 0x80 || !api->log || !api->iniInt || !api->imageBase) return 1;

    int enabled = api->iniInt(kIni, kSection, "enabled", 1);
    if (enabled == 0) {
        Log("RailManualLaying disabled in the INI; no game code changed");
        return 0;
    }
    g_mode = api->iniInt(kIni, kSection, "mode", 1);
    g_manualWhileLayerTravels = api->iniInt(kIni, kSection, "manual_while_layer_travels", 0);
    g_logEvents = api->iniInt(kIni, kSection, "log_events", 1);
    g_officeWorkerPower = api->iniInt(kIni, kSection, "office_worker_power", 100);
    g_countRoadOffices = api->iniInt(kIni, kSection, "count_road_offices", 0);
    g_autoMaterials = api->iniInt(kIni, kSection, "auto_materials", 0);
    g_officeBaseWorkers = api->iniInt(kIni, kSection, "office_base_workers", 20);
    if (g_officeBaseWorkers < 0 || g_officeBaseWorkers > 500) {
        Log("RailManualLaying refused: office_base_workers must be within 0..500; no game code changed");
        return 1;
    }
    g_layerPowerPercent = api->iniInt(kIni, kSection, "layer_power", 100);
    if (g_layerPowerPercent < 0 || g_layerPowerPercent > 1000) {
        Log("RailManualLaying refused: layer_power must be within 0..1000; no game code changed");
        return 1;
    }
    g_officeAutoSites = api->iniInt(kIni, kSection, "office_auto_sites", 2);
    if (g_officeAutoSites < 0 || g_officeAutoSites > 50) {
        Log("RailManualLaying refused: office_auto_sites must be within 0..50; no game code changed");
        return 1;
    }
    if (g_autoMaterials < 0 || g_autoMaterials > 2) {
        Log("RailManualLaying refused: auto_materials must be 0, 1 or 2; no game code changed");
        return 1;
    }
    if (g_mode < 1 || g_mode > 3) {
        Log("RailManualLaying refused: mode must be 1, 2 or 3; no game code changed");
        return 1;
    }
    if (g_officeWorkerPower < 1 || g_officeWorkerPower > 1000) {
        Log("RailManualLaying refused: office_worker_power must be within 1..1000; no game code changed");
        return 1;
    }

    uint8_t* base = api->imageBase;
    if (api->imageSize < kPeImageSize || base[0] != 'M' || base[1] != 'Z') {
        Log("RailManualLaying refused: game image not recognised; no game code changed");
        return 1;
    }
    int32_t lfanew = At<int32_t>(base, 0x3C);
    if (lfanew <= 0 || static_cast<uint64_t>(lfanew) + 0x108 > api->imageSize || At<uint32_t>(base, lfanew) != 0x4550 ||
        At<uint32_t>(base, lfanew + 8) != kPeTimestamp || At<uint32_t>(base, lfanew + 0x50) != kPeImageSize) {
        Log("RailManualLaying refused: SOVIET64.exe 1.2.0.9 required; no game code changed");
        return 1;
    }
    if (memcmp(base + kRvaBlock, kBlock, sizeof(kBlock)) != 0 || memcmp(base + kRvaSkip, kSkipBytes, sizeof(kSkipBytes)) != 0 ||
        memcmp(base + kRvaGeneral, kGeneralBytes, sizeof(kGeneralBytes)) != 0 ||
        memcmp(base + kRvaInject, kInjectBytes, sizeof(kInjectBytes)) != 0 ||
        memcmp(base + kRvaCapacity, kCapacityBytes, sizeof(kCapacityBytes)) != 0) {
        Log("RailManualLaying refused: track construction code differs from the expected one (other game build or another mod patched it); no game code changed");
        return 1;
    }

    g_base = base;
    g_stubPage = AllocNear(base + kRvaNoVehicleJe, 0x1000);
    if (!g_stubPage || !InRel32(base + kRvaNoVehicleJe, g_stubPage)) {
        Log("RailManualLaying refused: no free memory within reach of the game code; no game code changed");
        return 1;
    }
    memset(g_stubPage, 0xCC, 0x1000);
    void* helper = reinterpret_cast<void*>(&RailManualLaying_Decide);
    void* general = base + kRvaGeneral;
    void* skip = base + kRvaSkip;
    void* back = base + kRvaVehicleBack;
    memcpy(Slot(kSlotHelper), &helper, 8);
    memcpy(Slot(kSlotGeneral), &general, 8);
    memcpy(Slot(kSlotSkip), &skip, 8);
    memcpy(Slot(kSlotBack), &back, 8);
    void* extra = &g_pendingExtra;
    void* injectBack = base + kRvaInjectBack;
    memcpy(Slot(kSlotExtra), &extra, 8);
    memcpy(Slot(kSlotInjectBack), &injectBack, 8);

    Emitter e{g_stubPage};
    g_stubA = e.p;
    EmitStub(e, 0, false);
    e.p = g_stubPage + 0x200;
    g_stubB = e.p;
    EmitStub(e, 1, true);
    e.p = g_stubPage + 0x400;
    g_stubC = e.p;
    EmitInjectStub(e);
    void* capacityBack = base + kRvaCapacityBack;
    memcpy(Slot(kSlotCapacityBack), &capacityBack, 8);
    e.p = g_stubPage + 0x480;
    g_stubD = e.p;
    EmitCapacityStub(e, g_officeBaseWorkers);
    void* clampBack = base + kRvaClampBack;
    void* uiMaxBack = base + kRvaUiMaxBack;
    memcpy(Slot(kSlotClampBack), &clampBack, 8);
    memcpy(Slot(kSlotUiMaxBack), &uiMaxBack, 8);
    void* noteOffice = reinterpret_cast<void*>(&RailManualLaying_NoteOffice);
    memcpy(Slot(kSlotNoteOffice), &noteOffice, 8);
    e.p = g_stubPage + 0x4C0;
    g_stubE = e.p;
    EmitClampStub(e, g_officeBaseWorkers);
    void* autoSearchBack = base + kRvaAutoSearchBack;
    memcpy(Slot(kSlotAutoSearchBack), &autoSearchBack, 8);
    e.p = g_stubPage + 0x680;
    g_stubG = e.p;
    EmitAutoSearchStub(e, g_officeAutoSites);
    void* vehicleWorkBack = base + kRvaVehicleWorkBack;
    memcpy(Slot(kSlotVehicleWorkBack), &vehicleWorkBack, 8);
    e.p = g_stubPage + 0x700;
    g_stubH = e.p;
    EmitVehicleWorkStub(e);
    e.p = g_stubPage + 0x600;
    g_stubF = e.p;
    EmitUiMaxStub(e, g_officeBaseWorkers);

    DWORD old = 0;
    if (!VirtualProtect(g_stubPage, 0x1000, PAGE_EXECUTE_READ, &old)) {
        Log("RailManualLaying refused: could not protect the stub page; no game code changed");
        return 1;
    }
    FlushInstructionCache(GetCurrentProcess(), g_stubPage, 0x1000);

    // Jedna zmiana obejmujaca oba miejsca: 0x1594E8 (6 bajtow) i 0x1594EE (5 bajtow).
    // Tryb 3: najpierw miejsce doliczania pracy (dopoki glowna latka nie jest zalozona, nic do niego nie trafia).
    if (g_mode == 3) {
        uint8_t inject[7] = {0xE9, 0, 0, 0, 0, 0x90, 0x90};
        int32_t relC = static_cast<int32_t>(g_stubC - (base + kRvaInject + 5));
        memcpy(inject + 1, &relC, 4);
        uint8_t* at = base + kRvaInject;
        if (!InRel32(at, g_stubC) || !VirtualProtect(at, sizeof(inject), PAGE_EXECUTE_READWRITE, &old)) {
            Log("RailManualLaying refused: could not install the work-injection patch; no game code changed");
            return 1;
        }
        memcpy(at, inject, sizeof(inject));
        DWORD tmpC = 0;
        VirtualProtect(at, sizeof(inject), old, &tmpC);
        FlushInstructionCache(GetCurrentProcess(), at, sizeof(inject));
    }
    if (g_mode == 3 && g_officeBaseWorkers > 0) {
        uint8_t cap[7] = {0xE9, 0, 0, 0, 0, 0x90, 0x90};
        int32_t relD = static_cast<int32_t>(g_stubD - (base + kRvaCapacity + 5));
        memcpy(cap + 1, &relD, 4);
        uint8_t* at = base + kRvaCapacity;
        if (!InRel32(at, g_stubD) || !VirtualProtect(at, sizeof(cap), PAGE_EXECUTE_READWRITE, &old)) {
            Log("RailManualLaying: could not install the office worker-slot patch; the rest keeps working");
        } else {
            memcpy(at, cap, sizeof(cap));
            DWORD tmpD = 0;
            VirtualProtect(at, sizeof(cap), old, &tmpD);
            FlushInstructionCache(GetCurrentProcess(), at, sizeof(cap));
        }
        const bool clampOk = memcmp(base + kRvaClamp, kClampBytes, sizeof(kClampBytes)) == 0 && PatchJump(base + kRvaClamp, 7, g_stubE);
        const bool uiOk = memcmp(base + kRvaUiMax, kUiMaxBytes, sizeof(kUiMaxBytes)) == 0 &&
                          memcmp(base + kRvaUiMax - sizeof(kUiMaxPrefix), kUiMaxPrefix, sizeof(kUiMaxPrefix)) == 0 &&
                          PatchJump(base + kRvaUiMax, 11, g_stubF);
        api->log("RailManualLaying rail office worker slots: limit clamp=%d, office window=%d (1 = patch installed)", clampOk ? 1 : 0,
                 uiOk ? 1 : 0);
    }
    if (g_mode == 3) {
        const bool workOk = memcmp(base + kRvaVehicleWork, kVehicleWorkBytes, sizeof(kVehicleWorkBytes)) == 0 &&
                            PatchJump(base + kRvaVehicleWork, 6, g_stubH);
        api->log("RailManualLaying office workers added to a working track builder: patch=%d", workOk ? 1 : 0);
    }
    g_officeAutoSitesLimit = g_mode == 3 ? g_officeAutoSites : 0;
    g_assignAvailable = memcmp(base + kRvaAssignOffice, kAssignOfficeBytes, sizeof(kAssignOfficeBytes)) == 0;
    if (g_mode == 3)
        api->log("RailManualLaying offices taking sections by themselves: game function recognised=%d, section limit=%d",
                 g_assignAvailable ? 1 : 0, g_officeAutoSitesLimit);
    if (g_mode == 3 && g_officeAutoSites > 0) {
        const bool autoOk = memcmp(base + kRvaAutoSearch, kAutoSearchBytes, sizeof(kAutoSearchBytes)) == 0 &&
                            PatchJump(base + kRvaAutoSearch, 7, g_stubG);
        api->log("RailManualLaying construction search without vehicles: patch=%d, extra sections=%d", autoOk ? 1 : 0,
                 g_officeAutoSites);
    }

    const bool patchVehiclePath = g_mode >= 2 || g_manualWhileLayerTravels != 0;
    uint8_t patch[11];
    memcpy(patch, base + kRvaNoVehicleJe, sizeof(patch));
    int32_t relA = static_cast<int32_t>(g_stubA - (base + kRvaNoVehicleJe + 6));
    memcpy(patch + 2, &relA, 4);
    if (patchVehiclePath) {
        patch[6] = 0xE9;
        int32_t relB = static_cast<int32_t>(g_stubB - (base + kRvaVehicleBack));
        memcpy(patch + 7, &relB, 4);
    }
    uint8_t* site = base + kRvaNoVehicleJe;
    if (!VirtualProtect(site, sizeof(patch), PAGE_EXECUTE_READWRITE, &old)) {
        Log("RailManualLaying refused: VirtualProtect on the game code failed; no game code changed");
        return 1;
    }
    memcpy(site, patch, sizeof(patch));
    DWORD tmp = 0;
    VirtualProtect(site, sizeof(patch), old, &tmp);
    FlushInstructionCache(GetCurrentProcess(), site, sizeof(patch));

    api->log("RailManualLaying %s active: mode=%d, manual_while_layer_travels=%d, patches=%d", kVersion, g_mode,
             g_manualWhileLayerTravels, (patchVehiclePath ? 2 : 1) + (g_mode == 3 ? 1 : 0));
    if (g_mode == 3)
        api->log("RailManualLaying mode 3: office_worker_power=%d%%, count_road_offices=%d, auto_materials=%d, office_base_workers=%d",
                 g_officeWorkerPower, g_countRoadOffices, g_autoMaterials, g_officeBaseWorkers);
    return 0;
}

}  // namespace

extern "C" __declspec(dllexport) int TsmPluginApiVersion() { return 4; }

extern "C" __declspec(dllexport) int TsmPluginInit(void* api, const char** info) {
    if (!api || !info) return 1;
    info[0] = kName;
    info[1] = kVersion;
    if (g_initDone) return g_initResult;
    g_initDone = true;
    g_api = static_cast<LoaderApi*>(api);
    g_initResult = Install();
    return g_initResult;
}

extern "C" __declspec(dllexport) int TsmPluginStart() { return 0; }

// Do testu poza gra.
extern "C" __declspec(dllexport) int RailManualLaying_TestDecide(void* site, int hasVehicles) {
    return RailManualLaying_Decide(site, hasVehicles);
}
extern "C" __declspec(dllexport) void* RailManualLaying_TestStub(int which) {
    if (which == 4) return g_stubE;
    if (which == 5) return g_stubF;
    if (which == 6) return g_stubG;
    if (which == 7) return g_stubH;
    return which == 3 ? g_stubD : which == 2 ? g_stubC : which ? g_stubB : g_stubA;
}
extern "C" __declspec(dllexport) float RailManualLaying_TestPendingExtra() { return g_pendingExtra; }
extern "C" __declspec(dllexport) void RailManualLaying_TestNoteOffice(void* office) { RailManualLaying_NoteOffice(office, nullptr); }
extern "C" __declspec(dllexport) int RailManualLaying_TestWaitingCount() { return g_waitingCount; }

BOOL APIENTRY DllMain(HMODULE module, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(module);
    return TRUE;
}
