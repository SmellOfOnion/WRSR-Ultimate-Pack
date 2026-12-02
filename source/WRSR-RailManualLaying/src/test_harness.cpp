// Test poza gra: mapuje SOVIET64.exe jako obraz, laduje wtyczke z podstawionym API loadera,
// sprawdza zalozone latki i logike decyzji na sztucznych obiektach.
//   test_harness.exe <SOVIET64.exe> <RailManualLaying.dll> <mode> <manual_while_layer_travels> <plik na zrzut stubow>

#include <windows.h>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <vector>

struct LoaderApi {
    uint32_t version;
    uint32_t size;
    void* gameModule;
    uint8_t* imageBase;
    uint64_t imageSize;
    void* reserved20[3];
    void (*log)(const char* fmt, ...);
    void* reserved40[6];
    int (*iniInt)(const char* file, const char* section, const char* key, int fallback);
    void* tail[4];
};

static int g_mode = 1, g_travel = 0, g_auto = 0;
static int g_fail = 0, g_pass = 0;

static void Log(const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    printf("  [log] ");
    vprintf(fmt, ap);
    printf("\n");
    va_end(ap);
}

static int IniInt(const char*, const char*, const char* key, int fallback) {
    if (!strcmp(key, "mode")) return g_mode;
    if (!strcmp(key, "manual_while_layer_travels")) return g_travel;
    if (!strcmp(key, "auto_materials")) return g_auto;
    return fallback;
}

static void Check(bool ok, const char* what) {
    printf("  %s  %s\n", ok ? "OK " : "ZLE", what);
    ok ? ++g_pass : ++g_fail;
}

template <typename T>
static T& At(std::vector<uint8_t>& b, size_t off) {
    return *reinterpret_cast<T*>(b.data() + off);
}

int main(int argc, char** argv) {
    if (argc < 6) {
        printf("uzycie: test_harness <SOVIET64.exe> <dll> <mode> <travel> <zrzut>\n");
        return 2;
    }
    g_mode = atoi(argv[3]);
    g_travel = atoi(argv[4]);
    if (argc > 6) g_auto = atoi(argv[6]);
    HMODULE exe = LoadLibraryExA(argv[1], nullptr, DONT_RESOLVE_DLL_REFERENCES);
    if (!exe) {
        printf("nie udalo sie zmapowac exe (%lu)\n", GetLastError());
        return 2;
    }
    uint8_t* base = reinterpret_cast<uint8_t*>(exe);
    HMODULE dll = LoadLibraryA(argv[2]);
    if (!dll) {
        printf("nie udalo sie zaladowac dll (%lu)\n", GetLastError());
        return 2;
    }
    auto apiVersion = reinterpret_cast<int (*)()>(GetProcAddress(dll, "TsmPluginApiVersion"));
    auto init = reinterpret_cast<int (*)(void*, const char**)>(GetProcAddress(dll, "TsmPluginInit"));
    auto start = reinterpret_cast<int (*)()>(GetProcAddress(dll, "TsmPluginStart"));
    auto decide = reinterpret_cast<int (*)(void*, int)>(GetProcAddress(dll, "RailManualLaying_TestDecide"));
    auto stub = reinterpret_cast<void* (*)(int)>(GetProcAddress(dll, "RailManualLaying_TestStub"));
    if (!apiVersion || !init || !start || !decide || !stub) {
        printf("brak eksportow\n");
        return 2;
    }

    uint8_t before[11];
    memcpy(before, base + 0x1594E8, sizeof(before));

    LoaderApi api{};
    api.version = 4;
    api.size = sizeof(LoaderApi);
    api.gameModule = exe;
    api.imageBase = base;
    api.imageSize = 0xA9D000;
    api.log = Log;
    api.iniInt = IniInt;
    const char* info[4] = {};

    printf("mode=%d manual_while_layer_travels=%d\n", g_mode, g_travel);
    Check(apiVersion() == 4, "TsmPluginApiVersion == 4");
    int r = init(&api, info);
    Check(r == 0, "TsmPluginInit zwraca 0");
    Check(info[0] && !strcmp(info[0], "RailManualLaying"), "nazwa wtyczki wpisana");
    Check(start() == 0, "TsmPluginStart zwraca 0");

    uint8_t after[11];
    memcpy(after, base + 0x1594E8, sizeof(after));
    uint8_t* stubA = static_cast<uint8_t*>(stub(0));
    uint8_t* stubB = static_cast<uint8_t*>(stub(1));
    Check(after[0] == 0x0F && after[1] == 0x84, "0x1594E8 nadal je rel32");
    int32_t relA;
    memcpy(&relA, after + 2, 4);
    Check(base + 0x1594EE + relA == stubA, "je prowadzi do stubu A");
    auto pending = reinterpret_cast<float (*)()>(GetProcAddress(dll, "RailManualLaying_TestPendingExtra"));
    if (!pending) {
        printf("brak eksportu PendingExtra\n");
        return 2;
    }
    if (g_mode == 3) {
        int32_t relC;
        memcpy(&relC, base + 0x15A39E, 4);
        Check(base[0x15A39D] == 0xE9 && base + 0x15A3A2 + relC == static_cast<uint8_t*>(stub(2)) && base[0x15A3A2] == 0x90 &&
                  base[0x15A3A3] == 0x90 && base[0x15A3A4] == 0x45,
              "0x15A39D: jmp do stubu C, dalej kod nietkniety");
        // latka miejsc pracy: wykonaj prawdziwa funkcje gry 0x140170 na sztucznym biurze bez pojazdow
        int32_t relD;
        memcpy(&relD, base + 0x1401F6, 4);
        Check(base[0x1401F5] == 0xE9 && base + 0x1401FA + relD == static_cast<uint8_t*>(stub(3)) && base[0x1401FC] == 0x83,
              "0x1401F5: jmp do stubu D, dalej kod nietkniety");
        int32_t relE, relF;
        memcpy(&relE, base + 0x1418C7, 4);
        memcpy(&relF, base + 0x6FBB8C, 4);
        Check(base[0x1418C6] == 0xE9 && base + 0x1418CB + relE == static_cast<uint8_t*>(stub(4)) && base[0x1418CB] == 0x90 &&
                  base[0x1418CC] == 0x90 && base[0x1418CD] == 0x7E,
              "0x1418C6: jmp do stubu E, jle za nim nietkniete");
        Check(base[0x6FBB8B] == 0xE9 && base + 0x6FBB90 + relF == static_cast<uint8_t*>(stub(5)) && base[0x6FBB95] == 0x90 &&
                  base[0x6FBB96] == 0x49 && base[0x6FBB97] == 0x2B,
              "0x6FBB8B: jmp do stubu F, dalej kod nietkniety");
        int32_t relG;
        memcpy(&relG, base + 0x140890, 4);
        Check(base[0x14088F] == 0xE9 && base + 0x140894 + relG == static_cast<uint8_t*>(stub(6)) && base[0x140894] == 0x90 &&
                  base[0x140895] == 0x90 && base[0x140896] == 0x49 && base[0x140897] == 0x2B,
              "0x14088F: jmp do stubu G, dalej kod nietkniety");
        int32_t relH;
        memcpy(&relH, base + 0x15966C, 4);
        Check(base[0x15966B] == 0xE9 && base + 0x159670 + relH == static_cast<uint8_t*>(stub(7)) && base[0x159670] == 0x90 &&
                  base[0x159671] == 0x83 && base[0x159672] == 0xF8,
              "0x15966B: jmp do stubu H, dalej kod nietkniety");
        std::vector<uint8_t> office(0x2000), odef(0x400);
        *reinterpret_cast<int*>(odef.data() + 0x360) = 28;
        *reinterpret_cast<uint8_t**>(office.data() + 0x318) = odef.data();
        *reinterpret_cast<int*>(office.data() + 0xDEC) = -7;
        reinterpret_cast<void (*)(void*, void*)>(base + 0x140170)(nullptr, office.data());
        Check(*reinterpret_cast<int*>(office.data() + 0xDEC) == 20, "funkcja gry: biuro kolei bez pojazdow dostaje 20 miejsc pracy");
        *reinterpret_cast<int*>(odef.data() + 0x360) = 12;
        *reinterpret_cast<int*>(office.data() + 0xDEC) = -7;
        reinterpret_cast<void (*)(void*, void*)>(base + 0x140170)(nullptr, office.data());
        Check(*reinterpret_cast<int*>(office.data() + 0xDEC) == -7, "funkcja gry: inny typ budynku bez zmian");
    } else {
        Check(base[0x15A39D] == 0x66 && base[0x15A3A1] == 0x0F, "0x15A39D bez zmian (tryb 1 i 2)");
    }
    bool expectB = g_mode >= 2 || g_travel != 0;
    if (expectB) {
        int32_t relB;
        memcpy(&relB, after + 7, 4);
        Check(after[6] == 0xE9 && base + 0x1594F3 + relB == stubB, "0x1594EE: jmp do stubu B");
    } else {
        Check(memcmp(after + 6, before + 6, 5) == 0, "0x1594EE bez zmian (tryb 1)");
    }
    Check(memcmp(base + 0x1594AD, "\x4C\x39\xBF\xD0\x05\x00\x00", 7) == 0 && base[0x1594F3] == 0x32, "bajty wokol latki nietkniete");

    FILE* f = fopen(argv[5], "wb");
    if (f) {
        uint64_t hdr[4] = {reinterpret_cast<uint64_t>(base), reinterpret_cast<uint64_t>(stubA), reinterpret_cast<uint64_t>(stubB), 0};
        fwrite(hdr, 8, 4, f);
        fwrite(stubA - 0, 1, 0x1000, f);
        fclose(f);
    }

    // --- sztuczny plac budowy ---
    std::vector<uint8_t> site(0x2000), phases(0x21B8 * 2), resWorkers(0x100), resSteel(0x100), resGravel(0x100);
    std::vector<uint8_t> reqs(16 * 3), veh(0x2000), def(0x9000), skills(16), cargo(16 * 2), path(12 * 4);
    At<int>(resWorkers, 0x44) = -1;
    At<int>(resSteel, 0x44) = 5;
    At<int>(resGravel, 0x44) = 6;
    // wymagania fazy: workers 100, steel 40 (dostarczono 10), gravel 20 (dostarczono 20)
    At<void*>(reqs, 0) = resWorkers.data();
    At<float>(reqs, 12) = 100.0f;
    At<void*>(reqs, 16) = resSteel.data();
    At<float>(reqs, 16 + 8) = 10.0f;
    At<float>(reqs, 16 + 12) = 40.0f;
    At<void*>(reqs, 32) = resGravel.data();
    At<float>(reqs, 32 + 8) = 20.0f;
    At<float>(reqs, 32 + 12) = 20.0f;
    At<int>(phases, 4) = 10;
    At<uint8_t*>(phases, 8) = reqs.data();
    At<uint8_t*>(phases, 0x10) = reqs.data() + reqs.size();
    At<int>(phases, 0x21B8 + 4) = 16;
    At<uint8_t*>(site, 0x610) = phases.data();
    At<int>(site, 0x634) = 0;
    void* workerPtrs[3] = {site.data(), site.data(), site.data()};
    void* vehPtrs[1] = {veh.data()};
    // pojazd: ukladarka z ladunkiem steel 50, gravel 7
    At<int>(skills, 0) = 0x1A;
    At<uint8_t*>(def, 0x85E0) = skills.data();
    At<uint8_t*>(def, 0x85E8) = skills.data() + 16;
    At<uint8_t*>(veh, 0x1708) = def.data();
    At<void*>(cargo, 0) = resSteel.data();
    At<float>(cargo, 8) = 50.0f;
    At<void*>(cargo, 16) = resGravel.data();
    At<float>(cargo, 24) = 7.0f;
    At<uint8_t*>(veh, 0x3B8) = cargo.data();
    At<uint8_t*>(veh, 0x3C0) = cargo.data() + cargo.size();
    At<uint8_t*>(veh, 0x738) = path.data();
    At<uint8_t*>(veh, 0x740) = path.data() + path.size();

    auto setWorkers = [&](int n) {
        At<void**>(site, 0xBC0) = workerPtrs;
        At<void**>(site, 0xBC8) = workerPtrs + n;
    };
    auto setVehicles = [&](int n) {
        At<void**>(site, 0xC70) = vehPtrs;
        At<void**>(site, 0xC78) = vehPtrs + n;
    };

    if (g_mode == 3) {
        // biuro budowy kolei (typ 28) z 3 robotnikami i biuro drogowe (typ 12) z 3 robotnikami
        std::vector<uint8_t> railOffice(0x2000), roadOffice(0x2000), railDef(0x400), roadDef(0x400), site2;
        At<int>(railDef, 0x360) = 28;
        At<int>(roadDef, 0x360) = 12;
        At<uint8_t*>(railOffice, 0x318) = railDef.data();
        At<uint8_t*>(roadOffice, 0x318) = roadDef.data();
        At<void**>(railOffice, 0xBC0) = workerPtrs;
        At<void**>(railOffice, 0xBC8) = workerPtrs + 3;
        At<void**>(roadOffice, 0xBC0) = workerPtrs;
        At<void**>(roadOffice, 0xBC8) = workerPtrs + 3;
        void* officePtrs[2] = {roadOffice.data(), railOffice.data()};
        At<int>(site, 0x62C) = 50;
        setWorkers(0);
        setVehicles(0);
        Check(decide(site.data(), 0) == 0, "tryb 3: brak biur, robotnikow i pojazdow -> zachowanie oryginalne");
        At<void**>(site, 0x880) = officePtrs;
        At<void**>(site, 0x888) = officePtrs + 1;
        Check(decide(site.data(), 0) == 0, "tryb 3: samo biuro drogowe nie jest liczone");
        // odcinek bez biura, aktywny: trafia na liste czekajacych; z biurem albo nieaktywny - nie
        auto waitingCount = reinterpret_cast<int (*)()>(GetProcAddress(dll, "RailManualLaying_TestWaitingCount"));
        auto noteOffice = reinterpret_cast<void (*)(void*)>(GetProcAddress(dll, "RailManualLaying_TestNoteOffice"));
        if (!waitingCount || !noteOffice) {
            printf("brak eksportow listy czekajacych\n");
            return 2;
        }
        Check(waitingCount() == 0, "czekajace: odcinek z biurem na liscie albo nieaktywny nie czeka");
        At<void**>(site, 0x888) = officePtrs;
        decide(site.data(), 0);
        Check(waitingCount() == 0, "czekajace: odcinek nieaktywny (+0x879 = 0) nie czeka");
        At<uint8_t>(site, 0x879) = 1;
        decide(site.data(), 0);
        decide(site.data(), 0);
        Check(waitingCount() == 1, "czekajace: aktywny odcinek bez biura zapisany raz");
        noteOffice(railOffice.data());
        Check(waitingCount() == 1, "czekajace: bez wskaznika swiata nic nie jest przypisywane");
        At<void**>(site, 0x888) = officePtrs + 1;
        At<void**>(site, 0x888) = officePtrs + 2;
        if (g_auto == 2) {
            // biuro ma ukladarke na liscie swoich pojazdow: material nie jest dopisywany
            At<void**>(railOffice, 0xC70) = vehPtrs;
            At<void**>(railOffice, 0xC78) = vehPtrs + 1;
            Check(decide(site.data(), 0) == 1 && At<float>(reqs, 16 + 8) == 10.0f && At<float>(cargo, 8) == 50.0f,
                  "auto_materials=2: biuro ma ukladarke -> nic nie dopisane, ladunek ukladarki nietkniety");
            // magazyn biura: rekord 0xE0 z wpisami (zasob, ilosc); stal 100, zwir 5
            std::vector<uint8_t> storages(0xE0 * 2), entries(16 * 2);
            At<void*>(entries, 0) = resSteel.data();
            At<float>(entries, 8) = 100.0f;
            At<void*>(entries, 16) = resGravel.data();
            At<float>(entries, 24) = 5.0f;
            At<int>(storages, 0x90) = 0x11;  // pierwszy rekord: typ pomijany
            At<uint8_t*>(storages, 0) = entries.data();
            At<uint8_t*>(storages, 8) = entries.data() + 32;
            At<uint8_t*>(storages, 0xE0) = entries.data();
            At<uint8_t*>(storages, 0xE0 + 8) = entries.data() + 32;
            At<uint8_t*>(railOffice, 0x970) = storages.data();
            At<uint8_t*>(railOffice, 0x978) = storages.data() + storages.size();
            // faza zajmuje caly postep 0..1, plac jest w polowie: na placu ma byc material na 52% (postep + 2% zapasu)
            At<float>(phases, 0) = 1.0f;
            At<float>(site, 0x604) = 0.5f;
            auto approx = [](float a, float b) { return a > b - 0.01f && a < b + 0.01f; };
            Check(decide(site.data(), 0) == 1 && approx(At<float>(reqs, 16 + 8), 20.8f) && approx(At<float>(entries, 8), 89.2f),
                  "magazyn biura: stal pobrana tylko do 52% potrzeb (10->20,8; magazyn 100->89,2)");
            Check(decide(site.data(), 0) == 1 && approx(At<float>(reqs, 16 + 8), 20.8f) && approx(At<float>(entries, 8), 89.2f),
                  "magazyn biura: bez postepu nic wiecej nie jest pobierane");
            At<float>(site, 0x604) = 0.6f;
            Check(decide(site.data(), 0) == 1 && approx(At<float>(reqs, 16 + 8), 24.8f) && approx(At<float>(entries, 8), 85.2f),
                  "magazyn biura: po postepie do 60% dobrane 4 (do 62%)");
            Check(At<float>(entries, 24) == 5.0f && At<float>(reqs, 8) == 0.0f, "magazyn biura: zwir kompletny - nietkniety, roboczodni nietkniete");
            At<float>(phases, 0) = 0.0f;
            At<float>(site, 0x604) = 0.0f;
            At<float>(reqs, 16 + 8) = 10.0f;
            At<uint8_t*>(railOffice, 0x978) = storages.data();
            At<void**>(railOffice, 0xC78) = vehPtrs;
            Check(decide(site.data(), 0) == 1 && At<float>(reqs, 16 + 8) == 40.0f && At<float>(reqs, 32 + 8) == 20.0f,
                  "auto_materials=2: biuro bez ukladarki -> brakujaca stal dopisana (10->40)");
            Check(At<float>(reqs, 8) == 0.0f && pending() == 3.0f, "auto_materials=2: roboczodni nietkniete, praca 3");
            printf("wynik: %d OK, %d ZLE\n", g_pass, g_fail);
            return g_fail ? 1 : 0;
        }
        Check(decide(site.data(), 0) == 1 && pending() == 3.0f, "tryb 3: biuro kolei z 3 robotnikami -> praca 3");
        Check(At<float>(reqs, 16 + 8) == 10.0f, "tryb 3: material nie jest dopisywany (auto_materials=0)");
        At<int>(site, 0x62C) = 2;
        Check(decide(site.data(), 0) == 1 && pending() == 2.0f, "tryb 3: ograniczenie do pojemnosci placu (2)");
        At<int>(site, 0x62C) = 50;
        // drugi plac korzysta z tego samego biura: od nastepnego obiegu robotnicy dziela sie na pol
        site2 = site;
        decide(site2.data(), 0);
        Check(decide(site.data(), 0) == 1 && pending() == 1.5f, "tryb 3: dwa place na jedno biuro -> po 1,5");
        Check(decide(site2.data(), 0) == 1 && pending() == 1.5f, "tryb 3: drugi plac tez 1,5");
        // ukladarka z 2 osobami zalogi dojechala: jej zaloga doliczona, ladunek na plac
        void* crewPtrs[2] = {site.data(), site.data()};
        At<void**>(veh, 0x4C8) = crewPtrs;
        At<void**>(veh, 0x4D0) = crewPtrs + 2;
        setVehicles(1);
        At<int>(veh, 0x768) = 4;
        Check(decide(site.data(), 1) == 0 && pending() == 1.5f, "tryb 3: ukladarka na miejscu -> sciezka gry, do doliczenia 1,5 z biura");
        Check(At<float>(reqs, 16 + 8) == 10.0f && At<float>(cargo, 8) == 50.0f, "tryb 3: ladunek ukladarki i plac nietkniete");
        At<int>(veh, 0x768) = 1;
        // w poprzednim obiegu z biura korzystal juz tylko ten odcinek, wiec dostaje wszystkich 3 robotnikow
        Check(decide(site.data(), 1) == 0 && pending() == 3.0f, "tryb 3: pojazd na liscie odcinka zawsze -> sciezka gry + praca biura");
        Check(At<float>(reqs, 16 + 8) == 10.0f && At<float>(cargo, 8) == 50.0f, "tryb 3: nadal nic nie przenoszone z ladunku");
        At<float>(skills, 4) = 175.0f;
        Check(decide(site.data(), 1) == 0 && pending() == 178.0f, "tryb 3: wlasna wydajnosc ukladarki 175 doliczona (3 + 175)");
        At<float>(skills, 4) = 0.0f;
        At<int>(veh, 0x768) = 4;
        At<int>(site, 0x634) = 1;
        Check(decide(site.data(), 1) == 0 && pending() == 0.0f, "tryb 3: faza 16 -> zachowanie oryginalne, brak doliczenia");
        At<int>(site, 0x634) = 0;
        std::vector<uint8_t> bad3(0x2000);
        At<uintptr_t>(bad3, 0x610) = 0x10;
        Check(decide(bad3.data(), 0) == 0 && pending() == 0.0f, "tryb 3: bledny obiekt -> 0 bez awarii");
        printf("wynik: %d OK, %d ZLE\n", g_pass, g_fail);
        return g_fail ? 1 : 0;
    }

    setWorkers(0);
    setVehicles(0);
    Check(decide(site.data(), 0) == 0, "brak robotnikow i pojazdow -> zachowanie oryginalne");
    setWorkers(3);
    Check(decide(site.data(), 0) == 1, "robotnicy, brak pojazdu -> sciezka ogolna");
    At<int>(site, 0x634) = 1;
    Check(decide(site.data(), 0) == 0, "faza 16 (elektryfikacja) -> zachowanie oryginalne");
    At<int>(site, 0x634) = -1;
    Check(decide(site.data(), 0) == 0, "brak biezacej fazy -> zachowanie oryginalne");
    At<int>(site, 0x634) = 0;
    Check(decide(nullptr, 0) == 0, "pusty wskaznik -> 0");

    setVehicles(1);
    At<int>(veh, 0x768) = 1;  // w drodze (trasa ma 4 punkty)
    if (g_mode == 1 && !g_travel) Check(decide(site.data(), 1) == 0, "tryb 1: pojazd przypisany -> sciezka pojazdu");
    if (g_mode == 1 && g_travel) {
        Check(decide(site.data(), 1) == 1, "tryb 1 + opcja: ukladarka w drodze -> robotnicy pracuja dalej");
        At<int>(veh, 0x768) = 4;
        Check(decide(site.data(), 1) == 0, "tryb 1 + opcja: ukladarka na miejscu -> sciezka pojazdu");
    }
    if (g_mode == 2) {
        Check(decide(site.data(), 1) == 1, "tryb 2: pojazd w drodze -> sciezka ogolna");
        Check(At<float>(cargo, 8) == 50.0f && At<float>(reqs, 16 + 8) == 10.0f, "tryb 2: ladunek pojazdu w drodze nietkniety");
        At<int>(veh, 0x768) = 4;
        Check(decide(site.data(), 1) == 1, "tryb 2: pojazd na miejscu -> sciezka ogolna");
        Check(At<float>(reqs, 16 + 8) == 40.0f && At<float>(cargo, 8) == 20.0f, "tryb 2: stal 30 przeniesiona (10->40, ladunek 50->20)");
        Check(At<float>(reqs, 32 + 8) == 20.0f && At<float>(cargo, 24) == 7.0f, "tryb 2: zwir kompletny, ladunek nietkniety");
        Check(At<float>(reqs, 8) == 0.0f, "tryb 2: wymaganie 'workers' nietkniete");
    }

    // obiekt z blednymi wskaznikami: ma zadzialac bezpiecznik
    std::vector<uint8_t> bad(0x2000);
    At<int>(bad, 0x634) = 0;
    At<uintptr_t>(bad, 0x610) = 0x10;
    Check(decide(bad.data(), 0) == 0, "bledny obiekt -> 0 bez awarii");
    setWorkers(3);
    setVehicles(0);
    Check(decide(site.data(), 0) == 0, "po bledzie wtyczka pozostaje wylaczona");

    printf("wynik: %d OK, %d ZLE\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
