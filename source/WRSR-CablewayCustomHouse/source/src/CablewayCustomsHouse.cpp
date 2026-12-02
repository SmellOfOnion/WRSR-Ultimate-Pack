// CablewayCustomsHouse.cpp
//
// Cableway customs-house import/export engine v1.0.0 for WRSR 1.2.0.9 (ported from 1.1.1.9) and
// Workshop item 3780813529.
//
// The workshop building remains a native cargo station / cableway endpoint.
// WRSR's cableway-cabin updater (FUN_1406C07E0) establishes physical arrival
// by assigning the same building to vehicle+0x528 and vehicle+0x4F8, then calls
// the central vehicle-transfer routine. This plug-in redirects only the two
// transfer calls inside that cableway updater. Other vehicles and stations do
// not pass through the plug-in.
//
// A customs house learns a stable role from its first arrival: loaded cabins
// make it an export house; empty cabins make it an import house. Export sells
// and removes only cargo. Import reads that individual building's native LOAD
// order and buys exactly the one selected resource compatible with the cabin.
// Both directions update the native ledgers and selected currency balance.
//
// The visit table suppresses repeated callbacks during one stop. No vehicle
// customs/removal action is ever queued, so reusable cabins remain on the rope.
//
// Verified WRSR 1.2.0.9 map:
//   vehicle transfer       0x68B330
//   economy ledger append  0x2FDB00
//   cableway updater       0x6C07E0
//   dollar/ruble balances  0x9D5490 / 0x9D5498

#include "cableway_plugin_api.h"

#include <stdint.h>
#include <float.h>

// ---------------------------------------------------------------------------
// Supported executable and native layouts

static const DWORD P_VEHICLE_TRANSFER_RVA = 0x6BDD00;
static const DWORD P_ECONOMY_LEDGER_RVA   = 0x31C090;
static const DWORD P_CABLEWAY_UPDATE_RVA  = 0x6F4830;
static const DWORD P_CABLEWAY_UPDATE_END  = 0x6F5670;
static const DWORD P_GAME_RVA             = 0xA1EF20;
static const DWORD P_DOLLARS_RVA          = 0xA1F4C8;
static const DWORD P_RUBLES_RVA           = 0xA1F4D0;

static const size_t V_CARGO_BEGIN       = 0x3B8;
static const size_t V_CARGO_END         = 0x3C0;
static const size_t V_STATION_4F8       = 0x4F8;
static const size_t V_STATION_528       = 0x528;
static const size_t V_TRANSFER_TIMER    = 0x1834;
static const size_t V_TYPE_DESC         = 0x1748;

static const size_t B_STATS_OWNER       = 0x108;
static const size_t B_TYPE_DESC         = 0x318;
static const size_t B_CURRENCY          = 0x9EC;
static const size_t B_CARGO_ORDER       = 0xCE8;
static const size_t STATS_BLOCK         = 0x1B8;

static const size_t TD_TYPE_ID          = 0x06C;
static const size_t TD_INTERNAL_NAME    = 0x318;
static const size_t TD_TYPE             = 0x368;
static const size_t TD_SUBTYPE          = 0x36C;
static const size_t TD_ENGINE_SPEED     = 0x8E8;

static const size_t R_DOLLAR_PRICE      = 0x60;
static const size_t R_RUBLE_PRICE       = 0x64;
static const size_t R_DOLLAR_IMPORT_PRICE = 0x58;
static const size_t R_RUBLE_IMPORT_PRICE  = 0x5C;
static const size_t R_CAPACITY_FACTORS    = 0xCC;
static const size_t R_CAPACITY_STRIDE     = 0x20;

static const size_t VT_TRANSPORT_INDEX  = 0x10C0;
static const size_t VT_CAPACITY_SCALE   = 0x8654;

static const size_t ORDER_LOAD_BEGIN    = 0x08;
static const size_t ORDER_LOAD_END      = 0x10;

// These are vector<CargoAmount> fields in the main game object. The same
// offsets appear in the supplied 1.1.1.9 decompilation's native export paths.
static const size_t GAME_DOLLAR_EXPORT_LEDGER = 0x113E8;
static const size_t GAME_RUBLE_EXPORT_LEDGER  = 0x11418;
static const size_t GAME_DOLLAR_IMPORT_LEDGER = 0x113D0;
static const size_t GAME_RUBLE_IMPORT_LEDGER  = 0x11400;

// The per-building statistics block uses the same export vectors selected by
// the native customs sale branch: index 4 for dollars, index 10 for rubles.
static const size_t STATS_DOLLAR_EXPORT_LEDGER = 0x20;
static const size_t STATS_RUBLE_EXPORT_LEDGER  = 0x50;
static const size_t STATS_DOLLAR_IMPORT_LEDGER = 0x08;
static const size_t STATS_RUBLE_IMPORT_LEDGER  = 0x38;

// Descriptor +0x6C is a dynamically allocated workshop grouping/type id, not
// a stable eligibility category. Exact workshop identity is the primary gate.
static const int BUILDING_TYPE_CARGO       = 0;
static const int BUILDING_SUBTYPE_CABLEWAY = 0x20;

static const int CURRENCY_DOLLARS = 3;
static const int CURRENCY_RUBLES  = 4;

static const char* const INI_NAME      = "plugins\\CablewayCustomsHouse.ini";
static const char* const INI_SECTION   = "CablewayCustomsHouse";
static const char* const MOD_TYPE_NAME = "CablewayCustomsHouse";
static const char* const MOD_DISPLAY_NAME = "Cableway Customs House";
static const char* const MOD_WORKSHOP_ID  = "3780813529";

// The internal type-name pointer is stable at +0x318 for vanilla types, but a
// workshop type can retain a loader-owned path/object rather than a short
// NUL-terminated leaf.  Search pointer fields in the verified descriptor span
// for the workshop/type token instead of assuming a 95-byte direct string.
static const size_t TD_IDENTITY_SCAN = 0x800;
static const size_t IDENTITY_TARGET_SCAN = 0x800;

// Complete build signature plus the deliberately narrow cableway subset.
static const int EXPECTED_ALL_TRANSFER_CALLS      = 10;
static const int EXPECTED_CABLEWAY_TRANSFER_CALLS = 2;
static const int MAX_CABLEWAY_TRANSFER_CALLS      = 4;
static const int MAX_IDENTITY_CACHE_ENTRIES       = 64;
static const int MAX_BUILDING_ROLES               = 64;
static const int MAX_TRANSFER_SESSIONS            = 128;

// ---------------------------------------------------------------------------
// Configuration and process state

static int g_enabled        = 1;
static int g_exportEnabled  = 1;
static int g_importEnabled  = 1;
static int g_diagnostics    = 0;
static int g_currency       = CURRENCY_RUBLES;
static int g_markerFallback = 1;
static int g_loaderTexelProbe;

static LONG g_inHook;
static LONG g_arrivals;
static LONG g_sales;
static LONG g_purchases;
static LONG g_emptyArrivals;
static LONG g_refusals;
static LONG g_unmatchedArrivals;
static LONG g_identityMatches;
static LONG g_identityCacheHits;
static LONG g_identityCacheMisses;

typedef unsigned long long (__fastcall *t_VehicleTransfer)(
    BYTE* vehicle, BYTE* p2, BYTE* p3, char p4, char p5, float p6,
    char p7, char p8);

typedef void (__fastcall *t_EconomyLedger)(
    BYTE* game, void* cargoAmount, BYTE* ledgerVector, float lineValue,
    char useAuxAmount, float scale, char forceAuxAmount);

static t_VehicleTransfer o_VehicleTransfer;
static t_EconomyLedger    p_EconomyLedger;

struct CargoAmount
{
    BYTE* resource;
    float amount;
    float auxiliary;
};

struct CargoView
{
    bool  valid;
    BYTE* begin;
    BYTE* end;
    int   records;
    int   positiveRecords;
    float total;
    double value;
};

struct BuildingMatch
{
    BYTE* building;
    BYTE* typeDesc;
    int   typeId;
    bool  exactName;
    bool  markerMatch;
    bool  cachedIdentity;
    size_t identityField;
    char  name[160];
};

struct IdentityCacheEntry
{
    BYTE* typeDesc;
    int   typeId;
    bool  accepted;
    bool  exactName;
    bool  markerMatch;
    size_t identityField;
    char  name[160];
};

struct CallPatch
{
    BYTE* site;
    int32_t originalRel;
};

enum BuildingRole
{
    BUILDING_ROLE_UNKNOWN = 0,
    BUILDING_ROLE_EXPORT  = 1,
    BUILDING_ROLE_IMPORT  = 2
};

struct BuildingRoleEntry
{
    BYTE* building;
    BuildingRole role;
};

struct TransferSession
{
    BYTE* vehicle;
    BYTE* building;
    int lastPhase;
    bool complete;
};

static CallPatch g_patches[MAX_CABLEWAY_TRANSFER_CALLS];
static int       g_patchCount;
static BYTE*     g_relay;
static IdentityCacheEntry g_identityCache[MAX_IDENTITY_CACHE_ENTRIES];
static int       g_identityCacheCount;
static BuildingRoleEntry g_buildingRoles[MAX_BUILDING_ROLES];
static int       g_buildingRoleCount;
static TransferSession g_transferSessions[MAX_TRANSFER_SESSIONS];

// ---------------------------------------------------------------------------
// Guarded game-memory helpers

static bool WritablePtr(void* address, size_t size)
{
    if (!address || size == 0) return false;
    uintptr_t cursor = (uintptr_t)address;
    if (cursor + size < cursor) return false;
    uintptr_t end = cursor + size;

    while (cursor < end)
    {
        MEMORY_BASIC_INFORMATION mbi = {};
        if (!VirtualQuery((void*)cursor, &mbi, sizeof(mbi))) return false;
        if (mbi.State != MEM_COMMIT ||
            (mbi.Protect & (PAGE_GUARD | PAGE_NOACCESS)) != 0) return false;

        DWORD protection = mbi.Protect & 0xFF;
        if (protection != PAGE_READWRITE &&
            protection != PAGE_WRITECOPY &&
            protection != PAGE_EXECUTE_READWRITE &&
            protection != PAGE_EXECUTE_WRITECOPY) return false;

        uintptr_t regionEnd = (uintptr_t)mbi.BaseAddress + mbi.RegionSize;
        if (regionEnd <= cursor) return false;
        cursor = regionEnd;
    }
    return true;
}

static bool ReadPtrAt(BYTE* base, size_t offset, BYTE** out)
{
    if (!out) return false;
    *out = NULL;
    if (!base || !ReadablePtr(base + offset, sizeof(void*))) return false;
    *out = *(BYTE**)(base + offset);
    return true;
}

static bool ReadAscii(const char* src, char* out, size_t outSize)
{
    if (!out || outSize == 0) return false;
    out[0] = 0;
    if (!src) return false;

    for (size_t i = 0; i + 1 < outSize; ++i)
    {
        if (!ReadablePtr(src + i, 1)) { out[0] = 0; return false; }
        unsigned char c = (unsigned char)src[i];
        if (c == 0) { out[i] = 0; return i != 0; }
        if (c < 32 || c > 126) { out[0] = 0; return false; }
        out[i] = (char)c;
    }

    out[0] = 0;
    return false;
}

static char LowerAscii(char c)
{
    return (c >= 'A' && c <= 'Z') ? (char)(c + ('a' - 'A')) : c;
}

static size_t ReadableRegionRoom(const void* address, size_t limit)
{
    if (!address || !limit || !ReadablePtr(address, 1)) return 0;

    MEMORY_BASIC_INFORMATION mbi = {};
    if (!VirtualQuery(address, &mbi, sizeof(mbi)) ||
        mbi.State != MEM_COMMIT ||
        (mbi.Protect & (PAGE_GUARD | PAGE_NOACCESS)) != 0) return 0;

    uintptr_t start = (uintptr_t)address;
    uintptr_t end = (uintptr_t)mbi.BaseAddress + mbi.RegionSize;
    if (end <= start) return 0;
    size_t room = (size_t)(end - start);
    return room < limit ? room : limit;
}

static bool BlobContainsNoCase(const BYTE* bytes, size_t size,
                               const char* token)
{
    if (!bytes || !token || !token[0]) return false;
    size_t tokenSize = strlen(token);
    if (tokenSize > size) return false;

    for (size_t i = 0; i + tokenSize <= size; ++i)
    {
        bool same = true;
        for (size_t j = 0; j < tokenSize; ++j)
        {
            if (LowerAscii((char)bytes[i + j]) != LowerAscii(token[j]))
            {
                same = false;
                break;
            }
        }
        if (same) return true;
    }
    return false;
}

static bool BlobContainsWideNoCase(const BYTE* bytes, size_t size,
                                   const char* token)
{
    if (!bytes || !token || !token[0]) return false;
    size_t tokenSize = strlen(token);
    size_t required = tokenSize * 2;
    if (required / 2 != tokenSize || required > size) return false;

    for (size_t i = 0; i + required <= size; ++i)
    {
        bool same = true;
        for (size_t j = 0; j < tokenSize; ++j)
        {
            uint16_t wc = (uint16_t)bytes[i + j * 2] |
                          ((uint16_t)bytes[i + j * 2 + 1] << 8);
            if (wc > 0x7F || LowerAscii((char)wc) != LowerAscii(token[j]))
            {
                same = false;
                break;
            }
        }
        if (same) return true;
    }
    return false;
}

static bool CStringContainsNoCase(const BYTE* text, size_t limit,
                                  const char* token)
{
    size_t room = ReadableRegionRoom(text, limit);
    if (!room) return false;

    size_t length = 0;
    while (length < room && text[length] != 0) ++length;
    return BlobContainsNoCase(text, length, token);
}

static bool WideCStringContainsNoCase(const BYTE* text, size_t limit,
                                      const char* token)
{
    size_t room = ReadableRegionRoom(text, limit);
    if (room < 2) return false;

    size_t bytes = 0;
    while (bytes + 1 < room)
    {
        uint16_t wc = (uint16_t)text[bytes] |
                      ((uint16_t)text[bytes + 1] << 8);
        if (wc == 0) break;
        bytes += 2;
    }
    return BlobContainsWideNoCase(text, bytes, token);
}

static bool ReadWideAscii(const BYTE* src, char* out, size_t outSize)
{
    if (!src || !out || outSize == 0) return false;
    out[0] = 0;

    for (size_t i = 0; i + 1 < outSize; ++i)
    {
        const BYTE* p = src + i * 2;
        if (!ReadablePtr(p, 2)) { out[0] = 0; return false; }
        uint16_t wc = (uint16_t)p[0] | ((uint16_t)p[1] << 8);
        if (wc == 0) { out[i] = 0; return i != 0; }
        if (wc < 32 || wc > 126) { out[0] = 0; return false; }
        out[i] = (char)wc;
    }
    out[0] = 0;
    return false;
}

static void HexPreview(const BYTE* src, char* out, size_t outSize)
{
    static const char hex[] = "0123456789ABCDEF";
    if (!out || outSize == 0) return;
    out[0] = 0;
    size_t bytes = ReadableRegionRoom(src, 16);
    if (!bytes) { strncpy(out, "<unreadable>", outSize - 1); out[outSize - 1] = 0; return; }

    size_t count = bytes;
    if (count > (outSize - 1) / 2) count = (outSize - 1) / 2;
    for (size_t i = 0; i < count; ++i)
    {
        out[i * 2] = hex[src[i] >> 4];
        out[i * 2 + 1] = hex[src[i] & 0x0F];
    }
    out[count * 2] = 0;
}

static bool IsWorkshopIdentityString(const BYTE* text)
{
    if (!text) return false;

    // Check both narrow and UTF-16 strings. Workshop descriptors can retain a
    // loader-owned string object even where vanilla types expose char*.
    if (CStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_TYPE_NAME) ||
        WideCStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_TYPE_NAME) ||
        CStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_DISPLAY_NAME) ||
        WideCStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_DISPLAY_NAME))
        return true;

    // Keep the workshop id as a corroborating form for generated paths whose
    // building leaf was normalised by the loader.
    bool workshop =
        CStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_WORKSHOP_ID) ||
        WideCStringContainsNoCase(text, IDENTITY_TARGET_SCAN, MOD_WORKSHOP_ID);
    bool purpose =
        CStringContainsNoCase(text, IDENTITY_TARGET_SCAN, "cableway") ||
        WideCStringContainsNoCase(text, IDENTITY_TARGET_SCAN, "cableway") ||
        CStringContainsNoCase(text, IDENTITY_TARGET_SCAN, "custom") ||
        WideCStringContainsNoCase(text, IDENTITY_TARGET_SCAN, "custom");
    return workshop && purpose;
}

static bool BlobContainsWorkshopIdentity(const BYTE* bytes, size_t size)
{
    if (!bytes || !size) return false;
    if (BlobContainsNoCase(bytes, size, MOD_TYPE_NAME) ||
        BlobContainsWideNoCase(bytes, size, MOD_TYPE_NAME) ||
        BlobContainsNoCase(bytes, size, MOD_DISPLAY_NAME) ||
        BlobContainsWideNoCase(bytes, size, MOD_DISPLAY_NAME)) return true;

    bool workshop = BlobContainsNoCase(bytes, size, MOD_WORKSHOP_ID) ||
                    BlobContainsWideNoCase(bytes, size, MOD_WORKSHOP_ID);
    bool purpose = BlobContainsNoCase(bytes, size, "cableway") ||
                   BlobContainsWideNoCase(bytes, size, "cableway") ||
                   BlobContainsNoCase(bytes, size, "custom") ||
                   BlobContainsWideNoCase(bytes, size, "custom");
    return workshop && purpose;
}

static bool CandidateContainsWorkshopIdentity(BYTE* candidate)
{
    if (!candidate) return false;
    if (IsWorkshopIdentityString(candidate)) return true;

    // Cover inline small-string objects and the custom loader wrapper observed
    // at descriptor+0x318 without searching into neighbouring allocations.
    size_t room = ReadableRegionRoom(candidate, 0x200);
    if (!room) return false;
    if (BlobContainsWorkshopIdentity(candidate, room)) return true;

    // One pointer chase covers std::string/std::wstring-style heap storage and
    // loader-owned name wrappers. The unique workshop/type token remains the
    // final authority, so unrelated cableway descriptors cannot match.
    size_t objectHead = room < 0x40 ? room : 0x40;
    for (size_t offset = 0; offset + sizeof(void*) <= objectHead;
         offset += sizeof(void*))
    {
        BYTE* nested = *(BYTE**)(candidate + offset);
        if (IsWorkshopIdentityString(nested)) return true;
    }
    return false;
}

static bool MatchIdentityField(BYTE* td, size_t offset, size_t* fieldOffset,
                               char* identity, size_t identitySize)
{
    if (!td || offset + sizeof(void*) > TD_IDENTITY_SCAN ||
        !ReadablePtr(td + offset, sizeof(void*))) return false;

    BYTE* candidate = *(BYTE**)(td + offset);
    if (!CandidateContainsWorkshopIdentity(candidate)) return false;

    if (fieldOffset) *fieldOffset = offset;
    if (identity && identitySize)
    {
        if (!ReadAscii((const char*)candidate, identity, identitySize) &&
            !ReadWideAscii(candidate, identity, identitySize))
        {
            strncpy(identity, MOD_TYPE_NAME, identitySize - 1);
            identity[identitySize - 1] = 0;
        }
    }
    return true;
}

static bool FindWorkshopIdentity(BYTE* td, size_t* fieldOffset,
                                 char* identity, size_t identitySize)
{
    if (fieldOffset) *fieldOffset = (size_t)-1;
    if (identity && identitySize) identity[0] = 0;
    if (!td) return false;

    // Loader-owned identity fields observed for workshop descriptors are
    // checked first, followed by a bounded discovery scan.
    static const size_t fastFields[] = { 0x290, 0x420, TD_INTERNAL_NAME };
    for (size_t i = 0; i < sizeof(fastFields) / sizeof(fastFields[0]); ++i)
        if (MatchIdentityField(td, fastFields[i], fieldOffset,
                               identity, identitySize)) return true;

    // A type descriptor contains pointers to its source/internal names. Check
    // every pointer-aligned field only on the first encounter with a descriptor;
    // positive and negative results are cached by InspectBuilding.
    for (size_t offset = 0; offset + sizeof(void*) <= TD_IDENTITY_SCAN;
         offset += sizeof(void*))
    {
        if (MatchIdentityField(td, offset, fieldOffset,
                               identity, identitySize)) return true;
    }

    // Also admit an inline small-string representation without treating
    // neighbouring heap allocations as part of this descriptor.
    size_t inlineRoom = ReadableRegionRoom(td, TD_IDENTITY_SCAN);
    if (inlineRoom && BlobContainsWorkshopIdentity(td, inlineRoom))
    {
        if (fieldOffset) *fieldOffset = (size_t)-2;
        if (identity && identitySize)
        {
            strncpy(identity, MOD_TYPE_NAME, identitySize - 1);
            identity[identitySize - 1] = 0;
        }
        return true;
    }
    return false;
}

static bool Nearly(float a, float b, float epsilon)
{
    float d = a - b;
    if (d < 0.0f) d = -d;
    return d < epsilon;
}

static IdentityCacheEntry* FindIdentityCache(BYTE* td)
{
    for (int i = 0; i < g_identityCacheCount; ++i)
        if (g_identityCache[i].typeDesc == td) return &g_identityCache[i];
    return NULL;
}

static IdentityCacheEntry* StoreIdentityCache(
    BYTE* td, int typeId, bool accepted, bool exact, bool marker,
    size_t identityField, const char* name)
{
    if (g_identityCacheCount >= MAX_IDENTITY_CACHE_ENTRIES) return NULL;

    IdentityCacheEntry* entry = &g_identityCache[g_identityCacheCount++];
    entry->typeDesc = td;
    entry->typeId = typeId;
    entry->accepted = accepted;
    entry->exactName = exact;
    entry->markerMatch = marker;
    entry->identityField = identityField;
    entry->name[0] = 0;
    if (name && name[0])
    {
        strncpy(entry->name, name, sizeof(entry->name) - 1);
        entry->name[sizeof(entry->name) - 1] = 0;
    }

    if (g_diagnostics)
    {
        Logf("cablecustoms IDENTITY_CACHE_ADD td=%p typeId=%d result=%s "
             "field=0x%llX entries=%d",
             td, typeId, accepted ? "customs" : "native",
             (unsigned long long)identityField, g_identityCacheCount);
    }
    return entry;
}

static void FillBuildingMatch(BYTE* building, const IdentityCacheEntry& entry,
                              bool cached, BuildingMatch* out)
{
    out->building = building;
    out->typeDesc = entry.typeDesc;
    out->typeId = entry.typeId;
    out->exactName = entry.exactName;
    out->markerMatch = entry.markerMatch;
    out->cachedIdentity = cached;
    out->identityField = entry.identityField;
    if (entry.name[0]) memcpy(out->name, entry.name, sizeof(out->name));
    else strcpy(out->name, "<identity-marker-backup>");
}

static bool InspectBuilding(BYTE* building, BuildingMatch* out)
{
    if (!building || !out ||
        !ReadablePtr(building + B_TYPE_DESC, sizeof(void*))) return false;

    BYTE* td = *(BYTE**)(building + B_TYPE_DESC);
    if (!td) return false;

    IdentityCacheEntry* cached = FindIdentityCache(td);
    if (cached)
    {
        InterlockedIncrement(&g_identityCacheHits);
        if (!cached->accepted) return false;
        FillBuildingMatch(building, *cached, true, out);
        return true;
    }

    InterlockedIncrement(&g_identityCacheMisses);
    if (!td ||
        !ReadablePtr(td + TD_TYPE_ID, sizeof(int)) ||
        !ReadablePtr(td + TD_INTERNAL_NAME, sizeof(void*)) ||
        !ReadablePtr(td + TD_TYPE, sizeof(int)) ||
        !ReadablePtr(td + TD_SUBTYPE, sizeof(int)) ||
        !ReadablePtr(td + TD_ENGINE_SPEED, sizeof(float))) return false;

    const int typeId   = *(int*)(td + TD_TYPE_ID);
    const int type     = *(int*)(td + TD_TYPE);
    const int subtype  = *(int*)(td + TD_SUBTYPE);
    if (type != BUILDING_TYPE_CARGO ||
        subtype != BUILDING_SUBTYPE_CABLEWAY)
    {
        StoreIdentityCache(td, typeId, false, false, false,
                           (size_t)-1, NULL);
        return false;
    }

    char name[160] = {};
    size_t identityField = (size_t)-1;
    const bool exact = FindWorkshopIdentity(td, &identityField,
                                            name, sizeof(name));
    const bool marker = Nearly(*(float*)(td + TD_ENGINE_SPEED), 0.17f, 0.0005f);

    // Keep the old marker only for dynamically allocated workshop types. The
    // supplied save exposes this field as zero, so exact workshop identity is
    // the normal path and the mutable type id is never an eligibility gate.
    const bool accepted = exact ||
        (g_markerFallback && marker && typeId >= 0x200);
    IdentityCacheEntry* stored = StoreIdentityCache(
        td, typeId, accepted, exact, marker, identityField, name);
    if (!accepted) return false;

    if (stored) FillBuildingMatch(building, *stored, false, out);
    else
    {
        out->building = building;
        out->typeDesc = td;
        out->typeId = typeId;
        out->exactName = exact;
        out->markerMatch = marker;
        out->cachedIdentity = false;
        out->identityField = identityField;
        if (name[0]) memcpy(out->name, name, sizeof(out->name));
        else strcpy(out->name, "<identity-marker-backup>");
    }
    return true;
}

static bool IsPlausibleCargoVector(BYTE* vector)
{
    if (!vector || !ReadablePtr(vector, 3 * sizeof(void*)) ||
        !WritablePtr(vector, 3 * sizeof(void*))) return false;

    BYTE* begin = *(BYTE**)(vector + 0);
    BYTE* end   = *(BYTE**)(vector + 8);
    BYTE* cap   = *(BYTE**)(vector + 16);
    if (!begin && !end && !cap) return true;
    if (!begin || !end || !cap || end < begin || cap < end) return false;
    size_t span = (size_t)(end - begin);
    size_t capacity = (size_t)(cap - begin);
    return (span & 0xF) == 0 && (capacity & 0xF) == 0 &&
           capacity <= 0x10000000;
}

static bool InspectCargo(BYTE* vehicle, int currency, CargoView* out,
                         const char** reason)
{
    if (reason) *reason = "cargo-vector";
    if (!vehicle || !out ||
        !ReadablePtr(vehicle + V_CARGO_BEGIN, 2 * sizeof(void*))) return false;

    BYTE* begin = *(BYTE**)(vehicle + V_CARGO_BEGIN);
    BYTE* end   = *(BYTE**)(vehicle + V_CARGO_END);
    if (!begin && !end)
    {
        *out = {};
        out->valid = true;
        return true;
    }
    if (!begin || !end || end < begin) return false;

    size_t span = (size_t)(end - begin);
    if ((span & 0xF) != 0 || span > 0x10000 ||
        (span && (!ReadablePtr(begin, span) || !WritablePtr(begin, span))))
        return false;

    CargoView view = {};
    view.valid   = true;
    view.begin   = begin;
    view.end     = end;
    view.records = (int)(span / 16);

    const size_t priceOffset =
        (currency == CURRENCY_DOLLARS) ? R_DOLLAR_PRICE : R_RUBLE_PRICE;
    for (BYTE* p = begin; p < end; p += 16)
    {
        float amount = *(float*)(p + 8);
        if (!(amount > 0.0f)) continue;
        if (!(amount < FLT_MAX))
        {
            if (reason) *reason = "non-finite-cargo-amount";
            return false;
        }

        BYTE* resource = *(BYTE**)p;
        if (!resource || !ReadablePtr(resource + priceOffset, sizeof(float)))
        {
            if (reason) *reason = "resource-price-pointer";
            return false;
        }
        float price = *(float*)(resource + priceOffset);
        float lineValue = amount * price;
        if (!(price >= 0.0f) || !(price < FLT_MAX) ||
            !(lineValue >= 0.0f) || !(lineValue < FLT_MAX))
        {
            if (reason) *reason = "invalid-live-market-price";
            return false;
        }

        ++view.positiveRecords;
        view.total += amount;
        view.value += (double)lineValue;
    }

    *out = view;
    if (reason) *reason = NULL;
    return true;
}

static BYTE* GetGlobalExportLedger(BYTE* game, int currency)
{
    BYTE* vector = game + ((currency == CURRENCY_DOLLARS)
        ? GAME_DOLLAR_EXPORT_LEDGER : GAME_RUBLE_EXPORT_LEDGER);
    return IsPlausibleCargoVector(vector) ? vector : NULL;
}

static BYTE* GetBuildingExportLedger(BYTE* building, int currency)
{
    BYTE* owner = NULL;
    if (!ReadPtrAt(building, B_STATS_OWNER, &owner) || !owner ||
        !ReadablePtr(owner + STATS_BLOCK, sizeof(void*))) return NULL;

    BYTE* stats = *(BYTE**)(owner + STATS_BLOCK);
    if (!stats) return NULL;
    BYTE* vector = stats + ((currency == CURRENCY_DOLLARS)
        ? STATS_DOLLAR_EXPORT_LEDGER : STATS_RUBLE_EXPORT_LEDGER);
    return IsPlausibleCargoVector(vector) ? vector : NULL;
}

static BYTE* GetGlobalImportLedger(BYTE* game, int currency)
{
    BYTE* vector = game + ((currency == CURRENCY_DOLLARS)
        ? GAME_DOLLAR_IMPORT_LEDGER : GAME_RUBLE_IMPORT_LEDGER);
    return IsPlausibleCargoVector(vector) ? vector : NULL;
}

static BYTE* GetBuildingImportLedger(BYTE* building, int currency)
{
    BYTE* owner = NULL;
    if (!ReadPtrAt(building, B_STATS_OWNER, &owner) || !owner ||
        !ReadablePtr(owner + STATS_BLOCK, sizeof(void*))) return NULL;

    BYTE* stats = *(BYTE**)(owner + STATS_BLOCK);
    if (!stats) return NULL;
    BYTE* vector = stats + ((currency == CURRENCY_DOLLARS)
        ? STATS_DOLLAR_IMPORT_LEDGER : STATS_RUBLE_IMPORT_LEDGER);
    return IsPlausibleCargoVector(vector) ? vector : NULL;
}

static double* GetBalance(int currency)
{
    DWORD rva = (currency == CURRENCY_DOLLARS) ? P_DOLLARS_RVA : P_RUBLES_RVA;
    double* balance = (double*)(g_exeBase + rva);
    return (ReadablePtr(balance, sizeof(*balance)) &&
            WritablePtr(balance, sizeof(*balance))) ? balance : NULL;
}

static const char* MatchMode(const BuildingMatch& match)
{
    return match.exactName ? "workshop-type-identity" :
                             "engine-speed-marker";
}

static void LogUnmatchedArrival(BYTE* vehicle, BYTE* building)
{
    if (!g_diagnostics || !vehicle || !building) return;

    CargoView cargo = {};
    const char* cargoReason = NULL;
    bool cargoOk = InspectCargo(vehicle, g_currency, &cargo, &cargoReason);
    if (cargoOk && cargo.positiveRecords == 0) return;

    LONG eventNo = InterlockedIncrement(&g_unmatchedArrivals);
    if (eventNo > 16 && (eventNo & 0xFF) != 0) return;

    int typeId = -1;
    int type = -1;
    int subtype = -1;
    float engineSpeed = -1.0f;
    char name[160] = "<unavailable>";
    char nameBytes[40] = "<unavailable>";
    const char* namePtr = NULL;
    BYTE* td = NULL;
    if (ReadPtrAt(building, B_TYPE_DESC, &td) && td)
    {
        if (ReadablePtr(td + TD_TYPE_ID, sizeof(int)))
            typeId = *(int*)(td + TD_TYPE_ID);
        if (ReadablePtr(td + TD_TYPE, sizeof(int)))
            type = *(int*)(td + TD_TYPE);
        if (ReadablePtr(td + TD_SUBTYPE, sizeof(int)))
            subtype = *(int*)(td + TD_SUBTYPE);
        if (ReadablePtr(td + TD_ENGINE_SPEED, sizeof(float)))
            engineSpeed = *(float*)(td + TD_ENGINE_SPEED);
        if (ReadablePtr(td + TD_INTERNAL_NAME, sizeof(void*)))
        {
            namePtr = *(const char**)(td + TD_INTERNAL_NAME);
            ReadAscii(namePtr, name, sizeof(name));
            HexPreview((const BYTE*)namePtr, nameBytes, sizeof(nameBytes));
            if (!name[0]) strcpy(name, "<unreadable>");
        }
    }

    Logf("cablecustoms ARRIVAL_UNMATCHED vehicle=%p building=%p cargo=%.6f "
         "cargoRecords=%d cargoState=%s td=%p namePtr=%p name=%s nameBytes=%s "
         "typeId=%d type=%d "
         "subtype=%d engineSpeed=%.6f event=%ld",
         vehicle, building, cargoOk ? cargo.total : -1.0f,
         cargoOk ? cargo.positiveRecords : -1,
         cargoOk ? "valid" : (cargoReason ? cargoReason : "invalid"),
         td, namePtr, name, nameBytes, typeId, type, subtype, engineSpeed, eventNo);
}

// ---------------------------------------------------------------------------
// Deterministic export transaction

static bool SettleExport(BYTE* vehicle, const BuildingMatch& match,
                         unsigned long long* nativeResult)
{
    const char* reason = NULL;
    CargoView before = {};
    if (!InspectCargo(vehicle, g_currency, &before, &reason))
    {
        LONG refusal = InterlockedIncrement(&g_refusals);
        if (g_diagnostics && (refusal <= 12 || (refusal & 0xFF) == 0))
        {
            Logf("cablecustoms ENGINE_REFUSED vehicle=%p building=%p id=%s "
                 "match=%s reason=%s refusal=%ld; untouched native passthrough",
                 vehicle, match.building, match.name, MatchMode(match),
                 reason ? reason : "cargo-inspection", refusal);
        }
        return false;
    }

    LONG arrival = InterlockedIncrement(&g_arrivals);
    if (before.positiveRecords == 0)
    {
        LONG empty = InterlockedIncrement(&g_emptyArrivals);
        if (g_diagnostics && (empty <= 8 || (empty & 0xFF) == 0))
        {
            Logf("cablecustoms ARRIVAL_EMPTY vehicle=%p building=%p id=%s "
                 "match=%s records=%d arrival=%ld empty=%ld",
                 vehicle, match.building, match.name, MatchMode(match),
                 before.records, arrival, empty);
        }
        *nativeResult = 1;
        return true;
    }

    // Resolve and validate the accounting targets only when there is actually
    // cargo to settle. The transfer callback can revisit an already-empty
    // cabin many times while it is at a station; doing several VirtualQuery
    // walks and statistics-vector checks for every revisit was needless work.
    BYTE* game = g_exeBase + P_GAME_RVA;
    BYTE* globalLedger = GetGlobalExportLedger(game, g_currency);
    BYTE* buildingLedger = GetBuildingExportLedger(match.building, g_currency);
    double* balance = GetBalance(g_currency);
    const bool currencyFieldOk =
        ReadablePtr(match.building + B_CURRENCY, sizeof(int)) &&
        WritablePtr(match.building + B_CURRENCY, sizeof(int));

    if (!p_EconomyLedger || !globalLedger || !balance || !currencyFieldOk)
    {
        LONG refusal = InterlockedIncrement(&g_refusals);
        if (g_diagnostics && (refusal <= 12 || (refusal & 0xFF) == 0))
        {
            Logf("cablecustoms ENGINE_REFUSED vehicle=%p building=%p id=%s "
                 "match=%s reason=accounting-target globalLedger=%d "
                 "buildingLedger=%d balance=%d currencyField=%d refusal=%ld; "
                 "untouched native passthrough",
                 vehicle, match.building, match.name, MatchMode(match),
                 globalLedger != NULL, buildingLedger != NULL,
                 balance != NULL, currencyFieldOk, refusal);
        }
        return false;
    }

    const size_t priceOffset = (g_currency == CURRENCY_DOLLARS)
        ? R_DOLLAR_PRICE : R_RUBLE_PRICE;
    double moneyBefore = *balance;
    double credited = 0.0;
    int settledRecords = 0;

    for (BYTE* p = before.begin; p < before.end; p += 16)
    {
        float amount = *(float*)(p + 8);
        if (!(amount > 0.0f)) continue;

        BYTE* resource = *(BYTE**)p;
        float price = *(float*)(resource + priceOffset);
        float lineValue = amount * price;
        CargoAmount entry = { resource, amount, 0.0f };

        // Commit cargo removal before the accounting calls. If the same cabin
        // is observed again, an already-settled line is zero and cannot be
        // credited twice.
        *(float*)(p + 8) = 0.0f;

        p_EconomyLedger(game, &entry, globalLedger, 0.0f, 0, 1.0f, 0);
        if (buildingLedger)
            p_EconomyLedger(game, &entry, buildingLedger,
                            lineValue, 0, 1.0f, 0);

        *balance += (double)lineValue;
        credited += (double)lineValue;
        ++settledRecords;

        if (g_diagnostics)
        {
            Logf("cablecustoms SALE_LINE vehicle=%p building=%p resource=%p "
                 "amount=%.6f price=%.6f value=%.6f currency=%d",
                 vehicle, match.building, resource, amount, price,
                 lineValue, g_currency);
        }
    }

    *(int*)(match.building + B_CURRENCY) = g_currency;
    if (ReadablePtr(vehicle + V_TRANSFER_TIMER, sizeof(float)) &&
        WritablePtr(vehicle + V_TRANSFER_TIMER, sizeof(float)))
        *(float*)(vehicle + V_TRANSFER_TIMER) = 0.0f;

    // FUN_1403DED90 is a deferred vehicle customs/removal queue, not a cargo
    // accounting queue. Calling it here exported the reusable cableway cabin
    // itself after its gravel had been sold. The ledgers and balance above are
    // the complete contents transaction, so no vehicle action is queued.

    CargoView after = {};
    const char* afterReason = NULL;
    bool afterOk = InspectCargo(vehicle, g_currency, &after, &afterReason);
    LONG sale = InterlockedIncrement(&g_sales);

    if (g_diagnostics)
    {
        Logf("cablecustoms ENGINE_SALE_OK vehicle=%p building=%p id=%s match=%s "
             "cargo=%.6f->%.6f records=%d/%d value=%.6f money=%.6f->%.6f "
             "currency=%d globalLedger=1 buildingLedger=%d vehicleAction=NONE "
             "preserveVehicle=1 arrival=%ld sale=%ld verify=%s cache=%ld/%ld",
             vehicle, match.building, match.name, MatchMode(match),
             before.total, afterOk ? after.total : -1.0f,
             settledRecords, before.positiveRecords, credited,
             moneyBefore, *balance, g_currency, buildingLedger != NULL,
             arrival, sale,
             (afterOk && after.positiveRecords == 0) ? "EMPTY" : "CHECK_FAILED",
             g_identityCacheHits, g_identityCacheMisses);
    }

    *nativeResult = 1;
    return true;
}

// ---------------------------------------------------------------------------
// Per-building import selection and transaction

static BYTE* SelectImportResource(BYTE* building, const CargoView& cargo)
{
    if (!building || !cargo.valid || !cargo.begin || cargo.end < cargo.begin ||
        !ReadablePtr(building + B_CARGO_ORDER, sizeof(void*))) return NULL;

    BYTE* order = *(BYTE**)(building + B_CARGO_ORDER);
    if (!order || !ReadablePtr(order + ORDER_LOAD_BEGIN, 2 * sizeof(void*)))
        return NULL;

    BYTE* begin = *(BYTE**)(order + ORDER_LOAD_BEGIN);
    BYTE* end   = *(BYTE**)(order + ORDER_LOAD_END);
    if (!begin || !end || end < begin) return NULL;
    size_t span = (size_t)(end - begin);
    if (!span || (span & 0xF) != 0 || span > 0x1000 ||
        !ReadablePtr(begin, span)) return NULL;

    BYTE* selected = NULL;
    for (BYTE* p = begin; p < end; p += 16)
    {
        BYTE* resource = *(BYTE**)p;
        if (!resource) continue;

        bool compatible = false;
        for (BYTE* c = cargo.begin; c < cargo.end; c += 16)
        {
            if (*(BYTE**)c == resource)
            {
                compatible = true;
                break;
            }
        }
        if (!compatible) continue;

        if (selected && selected != resource) return NULL;
        selected = resource;
    }
    return selected;
}

static bool SettleImport(BYTE* vehicle, const BuildingMatch& match,
                         const CargoView& before)
{
    BYTE* resource = SelectImportResource(match.building, before);
    if (!resource)
    {
        if (g_diagnostics)
            Logf("cablecustoms IMPORT_REFUSED vehicle=%p building=%p "
                 "reason=load-order-selection", vehicle, match.building);
        return false;
    }

    BYTE* cargoRecord = NULL;
    float current = 0.0f;
    for (BYTE* p = before.begin; p < before.end; p += 16)
    {
        float amount = *(float*)(p + 8);
        if (*(BYTE**)p == resource)
        {
            if (!cargoRecord) cargoRecord = p;
            if (amount > 0.0f) current += amount;
        }
        else if (amount > 0.0f)
        {
            if (g_diagnostics)
                Logf("cablecustoms IMPORT_REFUSED vehicle=%p building=%p "
                     "reason=different-cargo-present", vehicle, match.building);
            return false;
        }
    }
    if (!cargoRecord) return false;

    BYTE* vehicleType = NULL;
    if (!ReadPtrAt(vehicle, V_TYPE_DESC, &vehicleType) || !vehicleType ||
        !ReadablePtr(vehicleType + VT_TRANSPORT_INDEX, sizeof(int)) ||
        !ReadablePtr(vehicleType + VT_CAPACITY_SCALE, sizeof(float))) return false;

    int transportIndex = *(int*)(vehicleType + VT_TRANSPORT_INDEX);
    float capacityScale = *(float*)(vehicleType + VT_CAPACITY_SCALE);
    if (transportIndex < 0 || transportIndex > 64 ||
        !(capacityScale > 0.0f) || !(capacityScale < FLT_MAX)) return false;

    BYTE* factorAddress = resource + R_CAPACITY_FACTORS +
        (size_t)transportIndex * R_CAPACITY_STRIDE;
    if (!ReadablePtr(factorAddress, sizeof(float))) return false;
    float factor = *(float*)factorAddress;
    float capacity = factor * capacityScale;
    if (!(factor > 0.0f) || !(factor < FLT_MAX) ||
        !(capacity > 0.0f) || !(capacity < FLT_MAX)) return false;

    float freeCapacity = capacity - current;
    if (!(freeCapacity > capacity * 0.00001f + 0.000001f)) return false;

    const size_t priceOffset = (g_currency == CURRENCY_DOLLARS)
        ? R_DOLLAR_IMPORT_PRICE : R_RUBLE_IMPORT_PRICE;
    if (!ReadablePtr(resource + priceOffset, sizeof(float))) return false;
    float price = *(float*)(resource + priceOffset);
    if (!(price > 0.0f) || !(price < FLT_MAX)) return false;

    BYTE* game = g_exeBase + P_GAME_RVA;
    BYTE* globalLedger = GetGlobalImportLedger(game, g_currency);
    BYTE* buildingLedger = GetBuildingImportLedger(match.building, g_currency);
    double* balance = GetBalance(g_currency);
    const bool currencyFieldOk =
        ReadablePtr(match.building + B_CURRENCY, sizeof(int)) &&
        WritablePtr(match.building + B_CURRENCY, sizeof(int));
    if (!p_EconomyLedger || !globalLedger || !buildingLedger || !balance ||
        !currencyFieldOk || !(*balance > 0.0)) return false;

    double affordable = *balance / (double)price;
    double quantityDouble = affordable < (double)freeCapacity
        ? affordable : (double)freeCapacity;
    float quantity = (float)quantityDouble;
    float cost = quantity * price;
    if (!(quantity > 0.0f) || !(quantity < FLT_MAX) ||
        !(cost > 0.0f) || !(cost < FLT_MAX)) return false;

    float updated = *(float*)(cargoRecord + 8) + quantity;
    if (!(updated >= *(float*)(cargoRecord + 8)) || !(updated < FLT_MAX))
        return false;

    // Commit cargo first. Re-entry therefore cannot buy the same free capacity
    // twice even if another callback occurs before the visit is marked done.
    *(float*)(cargoRecord + 8) = updated;
    CargoAmount entry = { resource, quantity, 0.0f };
    p_EconomyLedger(game, &entry, globalLedger, 0.0f, 0, 1.0f, 0);
    p_EconomyLedger(game, &entry, buildingLedger, cost, 0, 1.0f, 0);

    double moneyBefore = *balance;
    *balance -= (double)cost;
    if (*balance < 0.0 && *balance > -0.001) *balance = 0.0;
    *(int*)(match.building + B_CURRENCY) = g_currency;
    if (ReadablePtr(vehicle + V_TRANSFER_TIMER, sizeof(float)) &&
        WritablePtr(vehicle + V_TRANSFER_TIMER, sizeof(float)))
        *(float*)(vehicle + V_TRANSFER_TIMER) = 0.0f;

    LONG purchase = InterlockedIncrement(&g_purchases);
    if (g_diagnostics)
    {
        Logf("cablecustoms IMPORT_OK vehicle=%p building=%p resource=%p "
             "cargo=%.6f->%.6f bought=%.6f capacity=%.6f price=%.6f "
             "cost=%.6f money=%.6f->%.6f currency=%d purchase=%ld",
             vehicle, match.building, resource, current, updated, quantity,
             capacity, price, cost, moneyBefore, *balance, g_currency,
             purchase);
    }
    return true;
}

static BuildingRole GetBuildingRole(BYTE* building, const CargoView& cargo,
                                    bool learn)
{
    for (int i = 0; i < g_buildingRoleCount; ++i)
        if (g_buildingRoles[i].building == building)
            return g_buildingRoles[i].role;

    if (!learn || g_buildingRoleCount >= MAX_BUILDING_ROLES)
        return BUILDING_ROLE_UNKNOWN;

    BuildingRole role = cargo.positiveRecords > 0
        ? BUILDING_ROLE_EXPORT : BUILDING_ROLE_IMPORT;
    g_buildingRoles[g_buildingRoleCount].building = building;
    g_buildingRoles[g_buildingRoleCount].role = role;
    ++g_buildingRoleCount;
    if (g_diagnostics)
        Logf("cablecustoms BUILDING_ROLE building=%p role=%s entries=%d/%d",
             building, role == BUILDING_ROLE_EXPORT ? "EXPORT" : "IMPORT",
             g_buildingRoleCount, MAX_BUILDING_ROLES);
    return role;
}

static TransferSession* GetTransferSession(BYTE* vehicle, BYTE* building)
{
    TransferSession* freeEntry = NULL;
    for (int i = 0; i < MAX_TRANSFER_SESSIONS; ++i)
    {
        TransferSession* entry = &g_transferSessions[i];
        if (entry->vehicle == vehicle)
        {
            if (entry->building != building)
            {
                entry->building = building;
                entry->lastPhase = -1;
                entry->complete = false;
            }
            return entry;
        }
        if (!entry->vehicle && !freeEntry) freeEntry = entry;
    }
    if (!freeEntry) return NULL;
    freeEntry->vehicle = vehicle;
    freeEntry->building = building;
    freeEntry->lastPhase = -1;
    freeEntry->complete = false;
    return freeEntry;
}

static unsigned long long __fastcall h_VehicleTransfer(
    BYTE* vehicle, BYTE* p2, BYTE* p3, char p4, char p5, float p6,
    char p7, char p8)
{
    if (!o_VehicleTransfer) return 0;
    if (!g_enabled || (!g_exportEnabled && !g_importEnabled) || !vehicle ||
        InterlockedCompareExchange(&g_inHook, 1, 0) != 0)
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);

    BYTE* at528 = NULL;
    BYTE* at4f8 = NULL;
    BuildingMatch match = {};
    const bool physicalArrival =
        ReadPtrAt(vehicle, V_STATION_528, &at528) && at528 &&
        ReadPtrAt(vehicle, V_STATION_4F8, &at4f8) && at4f8 == at528;

    if (!physicalArrival)
    {
        InterlockedExchange(&g_inHook, 0);
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);
    }

    if (!InspectBuilding(at528, &match))
    {
        LogUnmatchedArrival(vehicle, at528);
        InterlockedExchange(&g_inHook, 0);
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);
    }

    LONG identityNo = InterlockedIncrement(&g_identityMatches);
    if (g_diagnostics && (identityNo <= 8 || (identityNo & 0xFF) == 0))
    {
        Logf("cablecustoms IDENTITY_MATCH vehicle=%p building=%p td=%p "
             "typeId=%d typeField=0x%llX id=%s match=%s identityCache=%s "
             "event=%ld",
             vehicle, match.building, match.typeDesc, match.typeId,
             (unsigned long long)match.identityField, match.name,
             MatchMode(match), match.cachedIdentity ? "hit" : "miss",
             identityNo);
    }

    const int phase = (unsigned char)p5;
    TransferSession* session = GetTransferSession(vehicle, match.building);
    if (!session)
    {
        InterlockedExchange(&g_inHook, 0);
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);
    }

    // Native cableway visits move through phase 1 and phase 0 callbacks. A new
    // phase-1 edge starts one transaction; repeated callbacks in the same edge
    // return the already-completed result without touching cargo or money.
    if (phase != 1)
    {
        session->lastPhase = phase;
        InterlockedExchange(&g_inHook, 0);
        return 1;
    }
    if (session->lastPhase != 1) session->complete = false;
    session->lastPhase = phase;
    if (session->complete)
    {
        InterlockedExchange(&g_inHook, 0);
        return 1;
    }

    CargoView cargo = {};
    const char* cargoReason = NULL;
    if (!InspectCargo(vehicle, g_currency, &cargo, &cargoReason))
    {
        if (g_diagnostics)
            Logf("cablecustoms ENGINE_REFUSED vehicle=%p building=%p reason=%s",
                 vehicle, match.building,
                 cargoReason ? cargoReason : "cargo-inspection");
        InterlockedExchange(&g_inHook, 0);
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);
    }

    BuildingRole role = GetBuildingRole(match.building, cargo, true);
    unsigned long long result = 1;
    if (role == BUILDING_ROLE_EXPORT && g_exportEnabled)
        SettleExport(vehicle, match, &result);
    else if (role == BUILDING_ROLE_IMPORT && g_importEnabled)
        SettleImport(vehicle, match, cargo);
    else
    {
        InterlockedExchange(&g_inHook, 0);
        return o_VehicleTransfer(vehicle, p2, p3, p4, p5, p6, p7, p8);
    }

    session->complete = true;

    InterlockedExchange(&g_inHook, 0);
    return result;
}

// ---------------------------------------------------------------------------
// PE text discovery and verified direct-call redirection

static BYTE* FindTextSection(size_t* sizeOut)
{
    if (sizeOut) *sizeOut = 0;
    if (!g_exeBase || g_exeSize < sizeof(IMAGE_DOS_HEADER)) return NULL;

    IMAGE_DOS_HEADER* dos = (IMAGE_DOS_HEADER*)g_exeBase;
    if (dos->e_magic != IMAGE_DOS_SIGNATURE || dos->e_lfanew <= 0 ||
        (size_t)dos->e_lfanew + sizeof(IMAGE_NT_HEADERS64) > g_exeSize)
        return NULL;

    IMAGE_NT_HEADERS64* nt = (IMAGE_NT_HEADERS64*)(g_exeBase + dos->e_lfanew);
    if (nt->Signature != IMAGE_NT_SIGNATURE ||
        nt->OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR64_MAGIC) return NULL;

    IMAGE_SECTION_HEADER* section = IMAGE_FIRST_SECTION(nt);
    for (WORD i = 0; i < nt->FileHeader.NumberOfSections; ++i, ++section)
    {
        char name[9] = {};
        memcpy(name, section->Name, 8);
        if (strcmp(name, ".text") != 0) continue;

        size_t span = section->Misc.VirtualSize;
        if (span == 0) span = section->SizeOfRawData;
        size_t rva = section->VirtualAddress;
        if (rva >= g_exeSize || span > g_exeSize - rva) return NULL;
        if (!(section->Characteristics & IMAGE_SCN_MEM_EXECUTE) ||
            !(section->Characteristics & IMAGE_SCN_MEM_READ)) return NULL;
        if (sizeOut) *sizeOut = span;
        return g_exeBase + rva;
    }
    return NULL;
}

static bool FitsRel32(BYTE* fromAfterInstruction, BYTE* target)
{
    intptr_t d = target - fromAfterInstruction;
    return d >= INT32_MIN && d <= INT32_MAX;
}

static bool WriteRelay(BYTE* relay, void* destination)
{
    if (!relay) return false;
    relay[0] = 0xFF;
    relay[1] = 0x25;
    *(DWORD*)(relay + 2) = 0;
    *(void**)(relay + 6) = destination;
    DWORD oldProtect = 0;
    if (!VirtualProtect(relay, 32, PAGE_EXECUTE_READ, &oldProtect)) return false;
    FlushInstructionCache(GetCurrentProcess(), relay, 14);
    return true;
}

static bool WriteCallDisplacement(BYTE* site, int32_t rel)
{
    if (!site || site[0] != 0xE8) return false;
    DWORD oldProtect = 0;
    if (!VirtualProtect(site, 5, PAGE_EXECUTE_READWRITE, &oldProtect)) return false;
    *(int32_t*)(site + 1) = rel;
    DWORD ignored = 0;
    VirtualProtect(site, 5, oldProtect, &ignored);
    FlushInstructionCache(GetCurrentProcess(), site, 5);
    return true;
}

static void RollBackCalls(int count)
{
    for (int i = count - 1; i >= 0; --i)
        WriteCallDisplacement(g_patches[i].site, g_patches[i].originalRel);
}

static bool InstallVerifiedCablewayEngine()
{
    size_t textSize = 0;
    BYTE* text = FindTextSection(&textSize);
    BYTE* target = g_exeBase + P_VEHICLE_TRANSFER_RVA;
    BYTE* cableBegin = g_exeBase + P_CABLEWAY_UPDATE_RVA;
    BYTE* cableEnd   = g_exeBase + P_CABLEWAY_UPDATE_END;
    if (!text || textSize < 5 || target < text || target >= text + textSize ||
        cableBegin < text || cableEnd > text + textSize || cableEnd <= cableBegin)
    {
        Logf("cablecustoms refused: SOVIET64 text/function RVAs invalid for 1.2.0.9");
        return false;
    }

    int allCalls = 0;
    g_patchCount = 0;
    for (BYTE* p = text; p + 5 <= text + textSize; ++p)
    {
        if (p[0] != 0xE8) continue;
        int32_t rel = *(int32_t*)(p + 1);
        if (p + 5 + rel != target) continue;
        ++allCalls;

        if (p < cableBegin || p >= cableEnd) continue;
        if (g_patchCount >= MAX_CABLEWAY_TRANSFER_CALLS)
        {
            Logf("cablecustoms refused: too many cableway transfer calls");
            return false;
        }
        g_patches[g_patchCount].site = p;
        g_patches[g_patchCount].originalRel = rel;
        ++g_patchCount;
    }

    if (allCalls != EXPECTED_ALL_TRANSFER_CALLS ||
        g_patchCount != EXPECTED_CABLEWAY_TRANSFER_CALLS)
    {
        Logf("cablecustoms refused: WRSR 1.2.0.9 signature expected %d total/%d "
             "cableway calls to exe+0x%X, found %d/%d; no patches installed",
             EXPECTED_ALL_TRANSFER_CALLS, EXPECTED_CABLEWAY_TRANSFER_CALLS,
             P_VEHICLE_TRANSFER_RVA, allCalls, g_patchCount);
        return false;
    }

    g_relay = AllocNear(cableBegin, 32);
    if (!g_relay || !WriteRelay(g_relay, (void*)h_VehicleTransfer))
    {
        Logf("cablecustoms refused: unable to allocate cableway relay");
        return false;
    }

    for (int i = 0; i < g_patchCount; ++i)
    {
        BYTE* site = g_patches[i].site;
        if (!FitsRel32(site + 5, g_relay))
        {
            Logf("cablecustoms refused: relay out of rel32 range at cable call %d", i);
            RollBackCalls(i);
            return false;
        }
        int32_t rel = (int32_t)(g_relay - (site + 5));
        if (!WriteCallDisplacement(site, rel))
        {
            Logf("cablecustoms refused: call patch failed at %p", site);
            RollBackCalls(i);
            return false;
        }
    }

    o_VehicleTransfer = (t_VehicleTransfer)target;
    p_EconomyLedger = (t_EconomyLedger)(g_exeBase + P_ECONOMY_LEDGER_RVA);

    Logf("cablecustoms started v1.0.0: WRSR 1.2.0.9 cableway updater="
         "exe+0x%X, %d/%d cableway callers redirected (complete transfer "
         "signature %d/%d), dynamic workshop type ids resolved by exact identity, "
         "identityCache=%d roles=%d sessions=%d ledger=exe+0x%X "
         "vehicleAction=NONE relay=%p",
         P_CABLEWAY_UPDATE_RVA, g_patchCount,
         EXPECTED_CABLEWAY_TRANSFER_CALLS, allCalls,
         EXPECTED_ALL_TRANSFER_CALLS, MAX_IDENTITY_CACHE_ENTRIES,
         MAX_BUILDING_ROLES, MAX_TRANSFER_SESSIONS,
         P_ECONOMY_LEDGER_RVA,
         g_relay);
    return true;
}

// ---------------------------------------------------------------------------
// Tesmio plugin contract

extern "C" __declspec(dllexport) unsigned TsmPluginApiVersion(void)
{
    return TSM_API_VERSION;
}

extern "C" __declspec(dllexport) int TsmPluginInit(
    const TsmHost* host, TsmPluginInfo* info)
{
    if (info)
    {
        info->name    = "cableway_customs_house";
        info->version = "1.0.0-wrsr1119-final";
    }
    if (!host || host->apiVersion < TSM_API_VERSION_MIN ||
        host->structSize < offsetof(TsmHost, consume) + sizeof(host->consume))
        return 1;

    TsmBind(host);
    if (!g_exeBase || !H->configInt || !H->log || !H->allocNear ||
        !H->readablePtr) return 1;

    g_enabled        = H->configInt(INI_NAME, INI_SECTION, "enabled", 1);
    g_exportEnabled  = H->configInt(INI_NAME, INI_SECTION,
                                    "deterministic_export", 1);
    g_importEnabled  = H->configInt(INI_NAME, INI_SECTION,
                                    "deterministic_import", 1);
    g_diagnostics    = H->configInt(INI_NAME, INI_SECTION, "diagnostics", 0);
    g_currency       = H->configInt(INI_NAME, INI_SECTION,
                                    "border_currency", CURRENCY_RUBLES);
    g_markerFallback = H->configInt(INI_NAME, INI_SECTION,
                                    "identity_marker_backup", 1);
    g_loaderTexelProbe = H->configInt("tesmioloader.ini", "tesmioloader",
                                      "probe_texel", 0);
    if (g_currency != CURRENCY_DOLLARS && g_currency != CURRENCY_RUBLES)
        g_currency = CURRENCY_RUBLES;

    Logf("cablecustoms init v1.0.0 api=%u enabled=%d export=%d import=%d "
         "diagnostics=%d currency=%d markerBackup=%d texelProbe=%d",
         host->apiVersion, g_enabled, g_exportEnabled, g_importEnabled, g_diagnostics,
         g_currency, g_markerFallback, g_loaderTexelProbe);

    if (g_loaderTexelProbe)
    {
        Logf("cablecustoms PERFORMANCE_WARNING tesmioloader probe_texel=1 "
             "globally hooks TextureAccesGetTexel; set probe_texel=0 and "
             "restart the game for normal performance");
    }

    return (!g_enabled || (!g_exportEnabled && !g_importEnabled)) ? 1 : 0;
}

extern "C" __declspec(dllexport) int TsmPluginStart(void)
{
    return InstallVerifiedCablewayEngine() ? 0 : 1;
}
