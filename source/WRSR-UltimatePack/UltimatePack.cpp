// UltimatePack - one TesmioLoader API 4 plugin that hosts the whole Ultimate-Universe plugin set.
//
// The individual plugin DLLs (ported to Workers & Resources 1.2.0.9) are embedded as RCDATA
// resources. On Init they are written to <pluginDir>\_ultimate_pack\<version>\ (only when missing or
// of a different size) and loaded from there; each embedded plugin receives the host table that
// RML/TesmioLoader gave to this DLL, and its TsmPluginInit / TsmPluginStart are called in a fixed order.
// Individual plugins can be switched off in UltimatePack.ini ([Plugins] Name=0).
//
// GPL-3.0. Wrapper written for the 1.2.0.9 port; the embedded plugins are by Ultimate-Universe.
// Freestanding: links only KERNEL32, no CRT.

typedef unsigned char u8;
typedef unsigned int u32;
typedef unsigned long long usize;

#define K32 extern "C" __declspec(dllimport)
typedef void* HANDLE;
typedef void* HMODULE;

K32 HMODULE __stdcall LoadLibraryA(const char*);
K32 void* __stdcall GetProcAddress(HMODULE, const char*);
K32 int __stdcall FreeLibrary(HMODULE);
K32 HMODULE __stdcall GetModuleHandleA(const char*);
K32 void* __stdcall FindResourceA(HMODULE, const char*, const char*);
K32 void* __stdcall LoadResource(HMODULE, void*);
K32 void* __stdcall LockResource(void*);
K32 u32 __stdcall SizeofResource(HMODULE, void*);
K32 HANDLE __stdcall CreateFileA(const char*, u32, u32, void*, u32, u32, HANDLE);
K32 int __stdcall WriteFile(HANDLE, const void*, u32, u32*, void*);
K32 int __stdcall CloseHandle(HANDLE);
K32 u32 __stdcall GetFileSize(HANDLE, u32*);
K32 int __stdcall CreateDirectoryA(const char*, void*);
K32 int __stdcall DisableThreadLibraryCalls(HMODULE);
K32 int __stdcall GetModuleHandleExA(u32, const void*, HMODULE*);

extern "C" void* memcpy(void* d, const void* s, usize n) {
    u8* dp = (u8*)d; const u8* sp = (const u8*)s;
    while (n--) *dp++ = *sp++;
    return d;
}
extern "C" void* memset(void* d, int c, usize n) {
    u8* dp = (u8*)d;
    while (n--) *dp++ = (u8)c;
    return d;
}

struct TsmPluginInfo { const char* name; const char* version; };
typedef unsigned (*ApiFn)();
typedef int (*InitFn)(const void*, TsmPluginInfo*);
typedef int (*StartFn)();

struct TsmHost {
    unsigned apiVersion;
    unsigned structSize;
    void* exeModule;
    unsigned char* exeBase;
    usize exeSize;
    void* engineModule;
    const char* baseDir;
    const char* pluginDir;
    void (*log)(const char* fmt, ...);
    void** (*findIatSlot)(void*, const char*, const char*);
    int (*patchIat)(void*, const char*, const char*, void*, void**, const char*);
    int (*installInlineHook)(void*, void*, void**, const unsigned char*, usize, const char*);
    unsigned char* (*allocNear)(unsigned char*, usize);
    int (*readablePtr)(const void*, usize);
    long (*faultFilter)(const char*, void*);
    int (*configInt)(const char*, const char*, const char*, int);
    int (*configString)(const char*, const char*, const char*, char*, int, const char*);
    int (*provide)(const char*, unsigned, const void*);
    const void* (*consume)(const char*, unsigned);
    const char* vfsRoot;
};

#define PACK_VERSION "1.1.2"

// Order matters: RoadLampDirection must precede PedestrianLampDirection (its preflight reads the GUI finalizer prologue that the pedestrian plugin hooks); services first (ForceNodes.Engine before ForceNodes), ESM last (loadAfter in its manifest).
// Resource id = 100 + index.
struct Entry { const char* name; const char* file; };
static const Entry kPlugins[] = {
    {"DockDistributionOffice",   "DockDistributionOffice.dll"},
    {"ForceNodesEngine",         "ForceNodes.Engine.dll"},
    {"ForceNodes",               "ForceNodes.dll"},
    {"FreeHeliports",            "free_heliports.dll"},
    {"ParallelUtilities",        "ParallelUtilities.dll"},
    {"CablewayCustomsHouse",     "CablewayCustomsHouse.dll"},
    {"HelicopterDistributionOffice", "helicopter_distribution_office.dll"},
    {"RoadLampDirection",        "RoadLampDirection.dll"},
    {"RoadLampDirectionOverlay", "RoadLampDirectionOverlay.dll"},
    {"PedestrianLampDirection",  "PedestrianLampDirection.dll"},
    {"RollingStockRoadTransport","RollingStockRoadTransport.dll"},
    {"TemporaryRailTrack",       "temporary_track.dll"},
    {"WorkerWorkwear",           "worker_workwear.dll"},
    {"FactoryConnectionsEnhanced","FactoryConnectionsEnhanced.dll"},
    {"EnhancedStorageManagement","EnhancedStorageManagement.dll"},
    {"RailManualLaying",         "RailManualLaying.dll"},
};
static const int kCount = (int)(sizeof(kPlugins) / sizeof(kPlugins[0]));

struct Loaded {
    HMODULE mod;
    InitFn init;
    StartFn start;
    int alive;
};
static Loaded g_loaded[16];
static HMODULE g_self;
static const TsmHost* g_host;

// ---- Central configuration -------------------------------------------------------------------------
// Embedded plugins read their settings through host->configInt/configString with their own ini name
// (e.g. plugins/ForceNodes.ini). We hand them a host copy whose config functions look in
// UltimatePack.ini, section [<ini file stem>] (e.g. [ForceNodes]), first, and only then in the plugin's
// own ini file. Keys not present in UltimatePack.ini keep working exactly as before.
static TsmHost g_sub;
static const int kSentinelInt = -2147480123;

static int stemOf(const char* file, char* out, int cap) {
    const char* b = file;
    for (const char* p = file; *p; ++p) if (*p == 92 || *p == '/') b = p + 1;
    int n = 0;
    while (b[n] && n + 1 < cap) { out[n] = b[n]; ++n; }
    out[n] = 0;
    if (n > 4 && out[n-4] == '.' && (out[n-3] | 32) == 'i' && (out[n-2] | 32) == 'n' && (out[n-1] | 32) == 'i') out[n-4] = 0;
    else return 0;  // not an .ini name
    return 1;
}
static int sameStr(const char* a, const char* b) { while (*a && *a == *b) { ++a; ++b; } return *a == *b; }
static int centralSection(const char* file, char* sec, int cap) {
    if (!file || !stemOf(file, sec, cap)) return 0;
    if (sameStr(sec, "UltimatePack") || sameStr(sec, "tesmioloader")) return 0;
    return 1;
}
static int wCfgInt(const char* file, const char* section, const char* key, int def) {
    char sec[128];
    if (centralSection(file, sec, sizeof(sec))) {
        int v = g_host->configInt("UltimatePack.ini", sec, key, kSentinelInt);
        if (v != kSentinelInt) return v;
    }
    return g_host->configInt(file, section, key, def);
}
static int wCfgStr(const char* file, const char* section, const char* key, char* buf, int size, const char* def) {
    char sec[128];
    if (buf && size > 1 && centralSection(file, sec, sizeof(sec))) {
        buf[0] = 1; buf[1] = 0;
        int r = g_host->configString("UltimatePack.ini", sec, key, buf, size, "");
        if (buf[0] != 1) return r;
    }
    return g_host->configString(file, section, key, buf, size, def);
}

static int slen(const char* s) { int n = 0; while (s[n]) ++n; return n; }
static int scopy(char* d, int cap, int at, const char* s) {
    while (*s && at + 1 < cap) d[at++] = *s++;
    d[at] = 0;
    return at;
}

static int extract(HMODULE self, int index, const char* dir, char* outPath, int cap) {
    // resource id = 100 + index
    void* res = FindResourceA(self, (const char*)(usize)(100 + index), (const char*)(usize)10 /*RT_RCDATA*/);
    if (!res) return 0;
    void* h = LoadResource(self, res);
    const void* data = h ? LockResource(h) : 0;
    u32 size = SizeofResource(self, res);
    if (!data || !size) return 0;
    int n = scopy(outPath, cap, 0, dir);
    n = scopy(outPath, cap, n, "\\");
    n = scopy(outPath, cap, n, kPlugins[index].file);

    HANDLE f = CreateFileA(outPath, 0x80000000u /*GENERIC_READ*/, 1 /*SHARE_READ*/, 0, 3 /*OPEN_EXISTING*/, 0x80, 0);
    if ((usize)f != (usize)-1) {
        u32 cur = GetFileSize(f, 0);
        CloseHandle(f);
        if (cur == size) return 1;  // already extracted for this pack version
    }
    f = CreateFileA(outPath, 0x40000000u /*GENERIC_WRITE*/, 0, 0, 2 /*CREATE_ALWAYS*/, 0x80, 0);
    if ((usize)f == (usize)-1) return 0;
    u32 written = 0;
    int ok = WriteFile(f, data, size, &written, 0) && written == size;
    CloseHandle(f);
    return ok;
}

extern "C" __declspec(dllexport) unsigned TsmPluginApiVersion() { return 4; }

extern "C" __declspec(dllexport) int TsmPluginInit(const void* hostv, TsmPluginInfo* info) {
    const TsmHost* host = (const TsmHost*)hostv;
    g_host = host;
    {
        u8* dst = (u8*)&g_sub; const u8* src = (const u8*)host;
        unsigned sz = host->structSize < sizeof(TsmHost) ? host->structSize : (unsigned)sizeof(TsmHost);
        for (unsigned i = 0; i < sz; ++i) dst[i] = src[i];
        g_sub.configInt = wCfgInt;
        g_sub.configString = wCfgStr;
    }
    info->name = "UltimatePack";
    info->version = PACK_VERSION;

    char dir[1024];
    int n = scopy(dir, sizeof(dir), 0, host->pluginDir);
    n = scopy(dir, sizeof(dir), n, "\\_ultimate_pack");
    CreateDirectoryA(dir, 0);
    n = scopy(dir, sizeof(dir), n, "\\" PACK_VERSION);
    CreateDirectoryA(dir, 0);

    int okCount = 0;
    for (int i = 0; i < kCount; ++i) {
        Loaded& L = g_loaded[i];
        L.mod = 0; L.init = 0; L.start = 0; L.alive = 0;
        if (!host->configInt("UltimatePack.ini", "Plugins", kPlugins[i].name, 1)) {
            host->log("UltimatePack: %s disabled in UltimatePack.ini", kPlugins[i].name);
            continue;
        }
        char path[1100];
        if (!extract(g_self, i, dir, path, sizeof(path))) {
            host->log("UltimatePack: cannot extract %s", kPlugins[i].file);
            continue;
        }
        HMODULE m = LoadLibraryA(path);
        if (!m) { host->log("UltimatePack: LoadLibrary failed for %s", path); continue; }
        ApiFn api = (ApiFn)GetProcAddress(m, "TsmPluginApiVersion");
        InitFn init = (InitFn)GetProcAddress(m, "TsmPluginInit");
        StartFn start = (StartFn)GetProcAddress(m, "TsmPluginStart");
        if (!api || !init) { host->log("UltimatePack: %s has no Tsm exports", kPlugins[i].file); FreeLibrary(m); continue; }
        unsigned v = api();
        if (v < 3 || v > 4) { host->log("UltimatePack: %s reports unsupported API %u", kPlugins[i].file, v); FreeLibrary(m); continue; }
        TsmPluginInfo sub = {0, 0};
        int r = init(&g_sub, &sub);
        if (r != 0) {
            host->log("UltimatePack: %s TsmPluginInit returned %d, skipped", kPlugins[i].file, r);
            FreeLibrary(m);
            continue;
        }
        L.mod = m; L.init = init; L.start = start; L.alive = 1;
        ++okCount;
        host->log("UltimatePack: %s %s initialised", sub.name ? sub.name : kPlugins[i].name, sub.version ? sub.version : "");
    }
    host->log("UltimatePack: %d of %d plugins initialised", okCount, kCount);
    return okCount > 0 ? 0 : 1;
}

extern "C" __declspec(dllexport) int TsmPluginStart() {
    int started = 0, failed = 0;
    for (int i = 0; i < kCount; ++i) {
        Loaded& L = g_loaded[i];
        if (!L.alive || !L.start) continue;
        int r = L.start();
        if (r != 0) {
            ++failed;
            L.alive = 0;
            if (g_host) g_host->log("UltimatePack: %s TsmPluginStart returned %d", kPlugins[i].file, r);
        } else {
            ++started;
        }
    }
    if (g_host) g_host->log("UltimatePack: %d plugins started, %d failed to start", started, failed);
    return (started == 0 && failed > 0) ? 1 : 0;
}

extern "C" int __stdcall DllMain(HMODULE mod, u32 reason, void*) {
    if (reason == 1) { g_self = mod; DisableThreadLibraryCalls(mod); }
    return 1;
}
