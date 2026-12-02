// Pedestrian Lamp Direction v1.0.1
// Target: Workers & Resources: Soviet Republic 1.1.1.9
// Runtime: Republic Mod Loader Tesmio API 4 compatibility host
// Workshop: 3793404953
//
// Release implementation: the UI still clones WRSR's pedestrian cancel
// descriptor only as a visual/layout donor, but v1.0.1 replaces the donor command
// name with a private identifier that WRSR's native construction dispatcher does not
// recognize. This avoids cancel/delete and route/conversion validation without owning
// the shared pedestrian-action hook. A chain-safe construction-frame hook then
// queries the native pedestrian manager for the path nearest the world cursor and,
// on a fresh left click, reverses only an already-lit asphalt/brick segment.
// Unsupported/unlit targets are a fail-closed no-op. No route preview is built.

extern "C" {
    // clang-cl emits this MSVC ABI marker when the translation unit performs
    // floating-point work; define it locally so this no-CRT plugin stays freestanding.
    __declspec(selectany) int _fltused = 0;

    typedef unsigned long long size_t;
    typedef unsigned long long uintptr_t;
    typedef long long intptr_t;
    typedef unsigned char u8;
    typedef unsigned int u32;
    typedef long long i64;

    __declspec(dllimport) int __stdcall DisableThreadLibraryCalls(void* module);
}

struct TsmPluginInfoCompat {
    const char* name;
    const char* version;
};

struct TsmHostCompat {
    unsigned apiVersion;
    unsigned structSize;
    void* exeModule;
    unsigned char* exeBase;
    size_t exeSize;
    void* engineModule;
    const char* baseDir;
    const char* pluginDir;
    void (*log)(const char* fmt, ...);
    void** (*findIatSlot)(void* module, const char* dll, const char* fn);
    int (*patchIat)(void* module, const char* dll, const char* fn, void* detour, void** original, const char* label);
    int (*installInlineHook)(void* target, void* detour, void** trampoline, const unsigned char* expect, size_t stolen, const char* label);
    unsigned char* (*allocNear)(unsigned char* anchor, size_t size);
    int (*readablePtr)(const void* p, size_t n);
    long (*faultFilter)(const char* what, void* exceptionPointers);
    int (*configInt)(const char* iniName, const char* section, const char* key, int fallback);
    int (*configString)(const char* iniName, const char* section, const char* key, char* out, int outSize, const char* fallback);
    int (*provide)(const char* service, unsigned version, const void* iface);
    const void* (*consume)(const char* service, unsigned version);
    const char* vfsRoot;
};

static_assert(sizeof(TsmHostCompat) == 0x98, "Tesmio API 4 host ABI drift");

// 1.2.0.9 RVAs (ported from 1.1.1.9: GUI -0x80, frame -0x80, path reverse/nearest -0x70); the vanilla prologue bytes below are unchanged.
static const uintptr_t RVA_GUI_TOOL_RESOURCES_INIT = 0x002B1DD0ull;
static const uintptr_t RVA_VECTOR_QWORD_PUSH      = 0x00054960ull;
static const uintptr_t RVA_CONSTRUCTION_FRAME     = 0x0030DD10ull;
static const uintptr_t RVA_PATH_REVERSE           = 0x00520660ull;
static const uintptr_t RVA_FIND_NEAREST_PATH       = 0x00590250ull;
static const uintptr_t RVA_PEDESTRIAN_MANAGER_PTR = 0x00A2E928ull;
static const uintptr_t RVA_C3D_MIDDLEPOINT        = 0x00A34D90ull;
static const uintptr_t RVA_MOUSE_LEFT_HELD         = 0x00A9EF50ull;

static const size_t TOOL_DESCRIPTOR_SIZE = 0x2D0;
static const size_t TOOL_VECTOR_BEGIN     = 0xD320;
static const size_t TOOL_VECTOR_END       = 0xD328;
static const size_t ACTIVE_TOOL_PTR       = 0xD4C8;
static const size_t ROOT_VECTOR_BEGIN     = 0xC968;
static const size_t ROOT_VECTOR_END       = 0xC970;
static const size_t ROOT_STRIDE           = 0xB0;
static const size_t ROOT_ROWS_BEGIN       = 0x50;
static const size_t ROOT_ROWS_END         = 0x58;
static const size_t ROW_STRIDE            = 0x30;
static const size_t ROW_LEAVES_VECTOR     = 0x08;

static const size_t TOOL_CAPTION_ID       = 0x40;
static const size_t TOOL_SUBMENU_PTR       = 0x48;
static const size_t TOOL_ICON_TEXTURE      = 0x58;
static const size_t TOOL_CURSOR_TEXTURE    = 0x60;
static const size_t TOOL_ICON_PATH         = 0xB5;

static const size_t MANAGER_SYSTEM_TYPE    = 0x258;
static const size_t MAIN_WORLD_CURSOR       = 0xF9C;
static const size_t MAIN_PEDESTRIAN_MANAGER = 0xFA08;
static const size_t SEGMENT_ENDPOINT_A      = 0x20;
static const size_t SEGMENT_ENDPOINT_B      = 0x28;
static const size_t SEGMENT_SUBTYPE        = 0x120;
static const size_t SEGMENT_VARIANT        = 0x124;

static const char* TOOL_CANCEL = "pedestrianway_cancel";
static const char* TOOL_ASPHALT_LAMPS = "pedestrianway_aphalt_lamps"; // native spelling
static const char* TOOL_BRICK_LAMPS = "pedestrianway_brick_lamps";
static const char* CUSTOM_ICON_PATH = "workshop_wip/3793404953/editor/tool_pedestrian_lampside.png";
static const char* CUSTOM_TOOL_NAME = "pedestrian_lamp_direction_tool";
static const int CUSTOM_CAPTION_ID = 0x1F43D21;
static wchar_t CUSTOM_CAPTION_TEXT[] = L"Change Lamp Direction";
static const int FALLBACK_CAPTION_ID = 1710;

static const unsigned char GUI_1119[16] = {
    0x4C,0x8B,0xDC,0x55,0x53,0x56,0x57,0x41,0x55,0x49,0x8D,0xAB,0x18,0xFC,0xFF,0xFF
};
static const unsigned char FRAME_1119[14] = {
    0x48,0x8B,0xC4,0x48,0x89,0x58,0x20,0x55,0x56,0x57,0x41,0x55,0x41,0x56
};
struct Vec3 { float x; float y; float z; };

using GuiInitFn = void (__fastcall *)(i64 mainObject);
using ConstructionFrameFn = void (__fastcall *)(unsigned long long mainObject);
// The decompiler exposes three register parameters plus three stack-carried values.
// Keep all six ABI slots so chaining preserves Factory Connections Enhanced / vanilla state.
using LanguageGetStringFn = wchar_t* (__fastcall *)(void* language, int textId);
using ReversePathFn = void (__fastcall *)(void* manager, i64 segment);
using FindNearestPathFn = unsigned long long (__fastcall *)(
    i64 manager, Vec3* point, float radius, float verticalTolerance,
    i64 endpointA, i64 endpointB, i64* outSegment, int* outPointIndex,
    char filterLowSubtype, char useAlternateVector, char reservedFlag,
    i64 excludeSegment, int endpointPadding, float verticalOverride,
    char filterHighSubtype, float lowerVerticalExtra, float upperVerticalExtra,
    u32 scratchValue, int excludedSubtype, unsigned long long* collectVector);
using QwordPushFn = void (__fastcall *)(uintptr_t* vectorTriple, uintptr_t* value);
using CreateManagedTextureFn = void* (__fastcall *)(void* middlepoint, const char* path);
using TextureLoadFn = void (__fastcall *)(void* texture, const char* path, int a, int b);

static const TsmHostCompat* g_host = nullptr;
static u8* g_exe = nullptr;
static GuiInitFn g_guiNext = nullptr;
static ConstructionFrameFn g_frameNext = nullptr;
static LanguageGetStringFn g_getStringNext = nullptr;
static ReversePathFn g_reversePath = nullptr;
static FindNearestPathFn g_findNearestPath = nullptr;
static QwordPushFn g_qwordPush = nullptr;
static CreateManagedTextureFn g_createManagedTexture = nullptr;
static i64 g_main = 0;
static void* g_cancelDonor = nullptr;
static void* g_asphaltLampDonor = nullptr;
static void* g_brickLampDonor = nullptr;
alignas(16) static u8 g_customTool[TOOL_DESCRIPTOR_SIZE] = {};
static int g_customPrepared = 0;
static int g_menuRegistered = 0;
static unsigned g_flipCount = 0;
static unsigned g_rejectCount = 0;
static int g_captionHookReady = 0;
static int g_toolWasActive = 0;
static int g_clickArmed = 0;
static int g_prevLeftDown = 0;
// Force one conventional image-base relocation so ASLR has an explicit .reloc directory.
static void* volatile g_relocAnchor = (void*)g_customTool;

static void copy_bytes(void* dst, const void* src, size_t n) {
    u8* d = (u8*)dst;
    const u8* s = (const u8*)src;
    for (size_t i = 0; i < n; ++i) d[i] = s[i];
}

static int bytes_equal(const void* a, const void* b, size_t n) {
    const u8* x = (const u8*)a;
    const u8* y = (const u8*)b;
    for (size_t i = 0; i < n; ++i) if (x[i] != y[i]) return 0;
    return 1;
}

static int string_equal(const char* a, const char* b) {
    if (!a || !b) return 0;
    for (size_t i = 0; i < 256; ++i) {
        char x = a[i], y = b[i];
        if (x != y) return 0;
        if (!x) return 1;
    }
    return 0;
}

static void copy_string(char* dst, size_t cap, const char* src) {
    if (!dst || !cap) return;
    size_t i = 0;
    if (src) {
        for (; i + 1 < cap && src[i]; ++i) dst[i] = src[i];
    }
    dst[i] = 0;
}

static int readable(const void* p, size_t n) {
    return g_host && g_host->readablePtr && p && n && g_host->readablePtr(p, n);
}

static uintptr_t read_ptr(const void* p) {
    uintptr_t v = 0;
    if (readable(p, sizeof(v))) copy_bytes(&v, p, sizeof(v));
    return v;
}

static int read_int(const void* p, int* out) {
    if (!out || !readable(p, 4)) return 0;
    copy_bytes(out, p, 4);
    return 1;
}

static int read_byte(const void* p, u8* out) {
    if (!out || !readable(p, 1)) return 0;
    *out = *(const volatile u8*)p;
    return 1;
}

static void write_ptr(void* p, uintptr_t v) {
    copy_bytes(p, &v, sizeof(v));
}

static void* find_native_tool(i64 mainObject, const char* name) {
    if (!mainObject || !name) return nullptr;
    u8* mainp = (u8*)(uintptr_t)mainObject;
    if (!readable(mainp + TOOL_VECTOR_BEGIN, 16)) return nullptr;
    uintptr_t begin = read_ptr(mainp + TOOL_VECTOR_BEGIN);
    uintptr_t end   = read_ptr(mainp + TOOL_VECTOR_END);
    if (!begin || end < begin) return nullptr;
    uintptr_t bytes = end - begin;
    if (!bytes || (bytes % TOOL_DESCRIPTOR_SIZE) != 0 || bytes > TOOL_DESCRIPTOR_SIZE * 262144ull) return nullptr;
    size_t count = (size_t)(bytes / TOOL_DESCRIPTOR_SIZE);
    for (size_t i = 0; i < count; ++i) {
        char* desc = (char*)(begin + i * TOOL_DESCRIPTOR_SIZE);
        if (!readable(desc, TOOL_DESCRIPTOR_SIZE)) return nullptr;
        if (string_equal(desc, name)) return desc;
    }
    return nullptr;
}

static void resolve_texture_loader() {
    if (g_createManagedTexture || !g_host || !g_host->findIatSlot || !g_host->exeModule) return;
    const char* decorated = "?CreateManagedTexture@C3D_MIDDLEPOINT@@QEAAPEAVC3DAPI_TEXTURE@@PEBD@Z";
    void** slot = g_host->findIatSlot(g_host->exeModule, "C3DDLL64.dll", decorated);
    if (!slot) slot = g_host->findIatSlot(g_host->exeModule, "C3DDLL64.DLL", decorated);
    if (slot && readable(slot, sizeof(void*))) {
        void* fn = nullptr;
        copy_bytes(&fn, slot, sizeof(fn));
        g_createManagedTexture = (CreateManagedTextureFn)fn;
    }
}

static void* load_custom_icon() {
    resolve_texture_loader();
    if (!g_createManagedTexture || !g_exe) return nullptr;
    void* middlepoint = (void*)(g_exe + RVA_C3D_MIDDLEPOINT);
    void* texture = g_createManagedTexture(middlepoint, CUSTOM_ICON_PATH);
    if (!texture || !readable(texture, sizeof(void*))) return nullptr;
    uintptr_t vtable = read_ptr(texture);
    if (!vtable || !readable((void*)vtable, 3 * sizeof(void*))) return nullptr;
    uintptr_t load = read_ptr((void*)(vtable + 2 * sizeof(void*)));
    if (!load) return nullptr;
    ((TextureLoadFn)load)(texture, CUSTOM_ICON_PATH, 0, 0);
    return texture;
}

static int prepare_custom_tool(i64 mainObject) {
    g_cancelDonor = find_native_tool(mainObject, TOOL_CANCEL);
    g_asphaltLampDonor = find_native_tool(mainObject, TOOL_ASPHALT_LAMPS);
    g_brickLampDonor = find_native_tool(mainObject, TOOL_BRICK_LAMPS);
    if (!g_cancelDonor || !g_asphaltLampDonor || !g_brickLampDonor) {
        if (g_host && g_host->log) {
            uintptr_t dbgBegin = read_ptr((u8*)(uintptr_t)mainObject + TOOL_VECTOR_BEGIN);
            uintptr_t dbgEnd = read_ptr((u8*)(uintptr_t)mainObject + TOOL_VECTOR_END);
            g_host->log("pedlamps  tool vector main=%p begin=%p end=%p count=%u", (void*)(uintptr_t)mainObject, (void*)dbgBegin, (void*)dbgEnd, (unsigned)((dbgEnd - dbgBegin) / TOOL_DESCRIPTOR_SIZE));
            g_host->log("pedlamps  toolbar donor lookup failed cancel=%p asphalt=%p brick=%p",
                        g_cancelDonor, g_asphaltLampDonor, g_brickLampDonor);
        }
        return 0;
    }

    copy_bytes(g_customTool, g_cancelDonor, TOOL_DESCRIPTOR_SIZE);
    // Critical v1.0.1 compatibility fix: the custom leaf must NOT retain the native
    // "pedestrianway_cancel" command name. WRSR's construction frame dispatches
    // recognized pedestrian tool names into FUN_1403d68b0; retaining the cancel name
    // forced us to hook that shared pedestrian-action seam and made plugin load order
    // significant with Factory Connections Enhanced. A private, unrecognized command
    // name leaves the toolbar descriptor selectable while native construction dispatch
    // ignores it. Our own construction-frame hook handles the click directly.
    copy_string((char*)g_customTool, TOOL_CAPTION_ID, CUSTOM_TOOL_NAME);
    write_ptr(g_customTool + TOOL_SUBMENU_PTR, 0);
    // Tooltip/caption text is read by WRSR from descriptor +0x40 via
    // C3D_LANGUAGE::GetString. Use our private text id only when the IAT hook is live.
    int captionId = g_captionHookReady ? CUSTOM_CAPTION_ID : FALLBACK_CAPTION_ID;
    copy_bytes(g_customTool + TOOL_CAPTION_ID, &captionId, sizeof(captionId));

    // Keep the native cancel cursor semantics, but give the leaf its own Workshop icon.
    void* texture = load_custom_icon();
    if (!texture) {
        texture = (void*)read_ptr((u8*)g_asphaltLampDonor + TOOL_ICON_TEXTURE);
        if (g_host && g_host->log) g_host->log("pedlamps  custom icon load unavailable; native lit-path icon fallback active");
    }
    write_ptr(g_customTool + TOOL_ICON_TEXTURE, (uintptr_t)texture);
    // The carrier is internally based on cancel, but do not inherit its delete cursor.
    // Reuse the native illuminated-asphalt pedestrian cursor instead.
    uintptr_t litCursor = read_ptr((u8*)g_asphaltLampDonor + TOOL_CURSOR_TEXTURE);
    if (litCursor) write_ptr(g_customTool + TOOL_CURSOR_TEXTURE, litCursor);
    copy_string((char*)g_customTool + TOOL_ICON_PATH, 128, CUSTOM_ICON_PATH);

    g_customPrepared = 1;
    if (g_host && g_host->log) {
        g_host->log("pedlamps  leaf prepared donor=%s command=%s caption=%s icon=%s",
                    TOOL_CANCEL, CUSTOM_TOOL_NAME,
                    g_captionHookReady ? "Change Lamp Direction" : "native-fallback", CUSTOM_ICON_PATH);
    }
    return 1;
}

static int row_contains(uintptr_t leafBegin, uintptr_t leafEnd, uintptr_t needle) {
    if (!leafBegin || leafEnd < leafBegin || ((leafEnd - leafBegin) & 7ull)) return 0;
    size_t count = (size_t)((leafEnd - leafBegin) / 8ull);
    if (count > 512) return 0;
    for (size_t i = 0; i < count; ++i) {
        uintptr_t v = read_ptr((void*)(leafBegin + i * 8ull));
        if (v == needle) return 1;
    }
    return 0;
}

static int register_menu_leaf(i64 mainObject) {
    if (!g_customPrepared || !g_qwordPush || !mainObject) return 0;
    u8* mainp = (u8*)(uintptr_t)mainObject;
    uintptr_t rootsBegin = read_ptr(mainp + ROOT_VECTOR_BEGIN);
    uintptr_t rootsEnd   = read_ptr(mainp + ROOT_VECTOR_END);
    if (!rootsBegin || rootsEnd < rootsBegin || ((rootsEnd - rootsBegin) % ROOT_STRIDE) != 0) return 0;
    size_t rootCount = (size_t)((rootsEnd - rootsBegin) / ROOT_STRIDE);
    if (!rootCount || rootCount > 128) return 0;

    uintptr_t asphalt = (uintptr_t)g_asphaltLampDonor;
    uintptr_t brick   = (uintptr_t)g_brickLampDonor;
    uintptr_t custom  = (uintptr_t)g_relocAnchor;

    for (size_t r = 0; r < rootCount; ++r) {
        u8* root = (u8*)(rootsBegin + r * ROOT_STRIDE);
        if (!readable(root + ROOT_ROWS_BEGIN, 16)) continue;
        uintptr_t rowsBegin = read_ptr(root + ROOT_ROWS_BEGIN);
        uintptr_t rowsEnd   = read_ptr(root + ROOT_ROWS_END);
        if (!rowsBegin || rowsEnd < rowsBegin || ((rowsEnd - rowsBegin) % ROW_STRIDE) != 0) continue;
        size_t rowCount = (size_t)((rowsEnd - rowsBegin) / ROW_STRIDE);
        if (rowCount > 256) continue;
        for (size_t rowIndex = 0; rowIndex < rowCount; ++rowIndex) {
            u8* row = (u8*)(rowsBegin + rowIndex * ROW_STRIDE);
            if (!readable(row + ROW_LEAVES_VECTOR, 24)) continue;
            uintptr_t leavesBegin = read_ptr(row + ROW_LEAVES_VECTOR + 0);
            uintptr_t leavesEnd   = read_ptr(row + ROW_LEAVES_VECTOR + 8);
            uintptr_t leavesCap   = read_ptr(row + ROW_LEAVES_VECTOR + 16);
            if (leavesEnd < leavesBegin || leavesCap < leavesEnd || ((leavesEnd - leavesBegin) & 7ull)) continue;
            if (!row_contains(leavesBegin, leavesEnd, asphalt) && !row_contains(leavesBegin, leavesEnd, brick)) continue;
            if (row_contains(leavesBegin, leavesEnd, custom)) {
                g_menuRegistered = 1;
                return 1;
            }
            size_t before = (size_t)((leavesEnd - leavesBegin) / 8ull);
            uintptr_t value = custom;
            g_qwordPush((uintptr_t*)(row + ROW_LEAVES_VECTOR), &value);
            uintptr_t newEnd = read_ptr(row + ROW_LEAVES_VECTOR + 8);
            size_t after = newEnd >= read_ptr(row + ROW_LEAVES_VECTOR) ?
                           (size_t)((newEnd - read_ptr(row + ROW_LEAVES_VECTOR)) / 8ull) : 0;
            g_menuRegistered = 1;
            if (g_host && g_host->log) {
                g_host->log("pedlamps  toolbar registered root=%u row=%u leaves=%u->%u",
                            (unsigned)r, (unsigned)rowIndex, (unsigned)before, (unsigned)after);
            }
            return 1;
        }
    }
    return 0;
}

static void __fastcall gui_hook(i64 mainObject) {
    if (g_guiNext) g_guiNext(mainObject);
    g_main = mainObject;
    if (!prepare_custom_tool(mainObject)) return;
    if (!register_menu_leaf(mainObject) && g_host && g_host->log) {
        g_host->log("pedlamps  toolbar row containing native lit pedestrian tools was not found");
    }
}

static int custom_tool_is_active() {
    if (!g_customPrepared || !g_main) return 0;
    u8* mainp = (u8*)(uintptr_t)g_main;
    if (!readable(mainp + ACTIVE_TOOL_PTR, sizeof(void*))) return 0;
    return read_ptr(mainp + ACTIVE_TOOL_PTR) == (uintptr_t)g_relocAnchor;
}

static wchar_t* __fastcall language_get_string_hook(void* language, int textId) {
    if (textId == CUSTOM_CAPTION_ID) return CUSTOM_CAPTION_TEXT;
    return g_getStringNext ? g_getStringNext(language, textId) : nullptr;
}

static i64 find_pedestrian_segment_at_cursor(i64 mainObject, i64* outManager, int* outPointIndex) {
    if (outManager) *outManager = 0;
    if (outPointIndex) *outPointIndex = -1;
    if (!mainObject || !g_findNearestPath) return 0;

    u8* mainp = (u8*)(uintptr_t)mainObject;
    if (!readable(mainp + MAIN_WORLD_CURSOR, sizeof(Vec3)) ||
        !readable(mainp + MAIN_PEDESTRIAN_MANAGER, sizeof(uintptr_t))) return 0;

    uintptr_t managerPtr = read_ptr(mainp + MAIN_PEDESTRIAN_MANAGER);
    if (!managerPtr || !readable((void*)(managerPtr + MANAGER_SYSTEM_TYPE), 4)) return 0;

    int systemType = -999;
    if (!read_int((void*)(managerPtr + MANAGER_SYSTEM_TYPE), &systemType) || systemType != 4) return 0;

    // Cross-check the live main-object member against the exact-build global when the
    // global has already been populated. Do not require it during very early startup.
    uintptr_t globalPedManager = read_ptr(g_exe + RVA_PEDESTRIAN_MANAGER_PTR);
    if (globalPedManager && managerPtr != globalPedManager) return 0;

    Vec3 cursor{};
    copy_bytes(&cursor, mainp + MAIN_WORLD_CURSOR, sizeof(cursor));

    i64 segment = 0;
    int pointIndex = -1;
    // Parameters mirror WRSR's own pedestrian-inclusive nearest-path queries around
    // FUN_1403a5930/FUN_140522930: generic low subtypes, endpoint padding 3,
    // native pedestrian vertical tolerance 5.5 m, no exclusion segment/subtype.
    (void)g_findNearestPath((i64)managerPtr, &cursor,
                            1.75f, 5.5f,
                            0, 0, &segment, &pointIndex,
                            1, 0, 0,
                            0, 3, 0.0f,
                            0, 0.0f, 0.0f,
                            0, -999999, nullptr);
    if (!segment) return 0;
    if (outManager) *outManager = (i64)managerPtr;
    if (outPointIndex) *outPointIndex = pointIndex;
    return segment;
}

static void try_flip_at_cursor(i64 mainObject) {
    i64 manager = 0;
    int pointIndex = -1;
    i64 segment = find_pedestrian_segment_at_cursor(mainObject, &manager, &pointIndex);
    if (!segment) {
        if (g_host && g_host->log && g_rejectCount++ < 12)
            g_host->log("pedlamps  click ignored: no pedestrian segment close to cursor");
        return;
    }

    u8* seg = (u8*)(uintptr_t)segment;
    if (!readable(seg, SEGMENT_VARIANT + 4)) {
        if (g_host && g_host->log && g_rejectCount++ < 12)
            g_host->log("pedlamps  click ignored: nearest pedestrian segment unreadable");
        return;
    }

    int subtype = -999;
    int variant = -999;
    read_int(seg + SEGMENT_SUBTYPE, &subtype);
    read_int(seg + SEGMENT_VARIANT, &variant);
    uintptr_t endpointA = read_ptr(seg + SEGMENT_ENDPOINT_A);
    uintptr_t endpointB = read_ptr(seg + SEGMENT_ENDPOINT_B);

    if (subtype != 2 || (variant != 0 && variant != 1) || !endpointA || !endpointB) {
        if (g_host && g_host->log && g_rejectCount++ < 12) {
            g_host->log("pedlamps  click ignored: nearest pedestrian segment is not a supported lit path subtype=%d variant=%d point=%d",
                        subtype, variant, pointIndex);
        }
        return;
    }

    if (!g_reversePath || !readable((void*)g_reversePath, 16)) return;
    g_reversePath((void*)(uintptr_t)manager, segment);
    ++g_flipCount;
    if (g_host && g_host->log && g_flipCount <= 8) {
        g_host->log("pedlamps  flipped lit pedestrian segment=%p variant=%s point=%d count=%u",
                    (void*)(uintptr_t)segment, variant == 0 ? "asphalt" : "brick", pointIndex, g_flipCount);
        if (g_flipCount == 8)
            g_host->log("pedlamps  further successful flip logs suppressed for this session");
    }
}

static void __fastcall construction_frame_hook(unsigned long long mainObject) {
    // Let the complete existing RML chain/game frame run first. The custom descriptor
    // uses a private command name, so vanilla construction dispatch ignores it entirely.
    if (g_frameNext) g_frameNext(mainObject);
    g_main = (i64)mainObject;

    int active = custom_tool_is_active();
    u8 downByte = 0;
    int leftDown = read_byte(g_exe + RVA_MOUSE_LEFT_HELD, &downByte) ? (downByte != 0) : 0;

    if (!active) {
        g_toolWasActive = 0;
        g_clickArmed = 0;
        g_prevLeftDown = leftDown;
        return;
    }

    // Selecting the toolbar leaf itself occurs while LMB is already held. Require a
    // full release before arming so that toolbar selection can never flip a world path.
    if (!g_toolWasActive) {
        g_toolWasActive = 1;
        g_clickArmed = 0;
        g_prevLeftDown = leftDown;
        return;
    }
    if (!g_clickArmed) {
        g_prevLeftDown = leftDown;
        if (!leftDown) g_clickArmed = 1;
        return;
    }

    int freshPress = leftDown && !g_prevLeftDown;
    g_prevLeftDown = leftDown;
    if (freshPress) try_flip_at_cursor((i64)mainObject);
}

static int target_is_known_or_rml_managed(void* target, const unsigned char* vanilla, size_t n) {
    if (!target || !readable(target, n)) return 0;
    if (bytes_equal(target, vanilla, n)) return 1;
    const u8* p = (const u8*)target;
    // RML's canonical x64 absolute-jump publication form. We do not follow it;
    // the host's own chain registry validates/returns the continuation.
    if (n >= 14 && p[0] == 0xFF && p[1] == 0x25 && p[2] == 0 && p[3] == 0 && p[4] == 0 && p[5] == 0) return 1;
    return 0;
}

extern "C" __declspec(dllexport) unsigned TsmPluginApiVersion(void) {
    return 4;
}

extern "C" __declspec(dllexport) int TsmPluginInit(const void* hostPtr, TsmPluginInfoCompat* info) {
    g_host = (const TsmHostCompat*)hostPtr;
    if (info) {
        info->name = "Pedestrian Lamp Direction";
        info->version = "1.0.1";
    }
    if (!g_host || g_host->structSize < sizeof(TsmHostCompat) || g_host->apiVersion < 4 || !g_host->exeBase || !g_host->installInlineHook) return -1;
    g_exe = g_host->exeBase;
    g_reversePath = (ReversePathFn)(g_exe + RVA_PATH_REVERSE);
    g_findNearestPath = (FindNearestPathFn)(g_exe + RVA_FIND_NEAREST_PATH);
    g_qwordPush = (QwordPushFn)(g_exe + RVA_VECTOR_QWORD_PUSH);
    resolve_texture_loader();
    if (g_host->log) {
        g_host->log("pedlamps  init v1.0.1 api=%u workshop=3793404953 target=WRSR-1.2.0.9", g_host->apiVersion);
    }
    return 0;
}

extern "C" __declspec(dllexport) int TsmPluginStart(void) {
    if (!g_host || !g_exe || !g_host->installInlineHook) return -1;
    void* guiTarget = g_exe + RVA_GUI_TOOL_RESOURCES_INIT;
    void* frameTarget = g_exe + RVA_CONSTRUCTION_FRAME;

    if (!target_is_known_or_rml_managed(guiTarget, GUI_1119, sizeof(GUI_1119))) {
        if (g_host->log) g_host->log("pedlamps  REFUSED: GUI hook target does not match WRSR 1.2.0.9 or an RML-managed entry");
        return 0;
    }
    if (!target_is_known_or_rml_managed(frameTarget, FRAME_1119, sizeof(FRAME_1119))) {
        if (g_host->log) g_host->log("pedlamps  REFUSED: construction-frame target does not match WRSR 1.2.0.9 or an RML-managed entry");
        return 0;
    }
    if (!readable((void*)g_reversePath, 16) || !readable((void*)g_findNearestPath, 16) ||
        !readable((void*)g_qwordPush, 16)) {
        if (g_host->log) g_host->log("pedlamps  REFUSED: required native callables are not readable at the verified 1.2.0.9 RVAs");
        return 0;
    }

    // Localised custom tooltip. RML chains IAT owners just like inline hooks.
    if (g_host->patchIat && g_host->exeModule) {
        const char* getString = "?GetString@C3D_LANGUAGE@@QEAAPEA_WH@Z";
        void* getStringContinuation = nullptr;
        int ok = g_host->patchIat(g_host->exeModule, "C3DDLL64.dll", getString,
                                  (void*)&language_get_string_hook, &getStringContinuation,
                                  "PedestrianLampDirection tooltip text");
        if (!ok) {
            getStringContinuation = nullptr;
            ok = g_host->patchIat(g_host->exeModule, "C3DDLL64.DLL", getString,
                                  (void*)&language_get_string_hook, &getStringContinuation,
                                  "PedestrianLampDirection tooltip text");
        }
        if (ok && getStringContinuation) {
            g_getStringNext = (LanguageGetStringFn)getStringContinuation;
            g_captionHookReady = 1;
        } else if (g_host->log) {
            g_host->log("pedlamps  tooltip IAT hook unavailable; native caption fallback will be used");
        }
    }

    // v1.0.1 no longer hooks FUN_1403d68b0. The custom descriptor has a private
    // command name that vanilla construction dispatch does not recognize, eliminating
    // the Factory Connections Enhanced load-order collision at that shared seam.
    // Install direct click handling first; expose the GUI leaf only after it is live.
    void* frameContinuation = nullptr;
    if (!g_host->installInlineHook(frameTarget, (void*)&construction_frame_hook, &frameContinuation, nullptr,
                                   sizeof(FRAME_1119), "PedestrianLampDirection direct path click")) {
        if (g_host->log) g_host->log("pedlamps  construction-frame hook unavailable; custom tool not exposed");
        return 0;
    }
    g_frameNext = (ConstructionFrameFn)frameContinuation;

    void* guiContinuation = nullptr;
    if (!g_host->installInlineHook(guiTarget, (void*)&gui_hook, &guiContinuation, nullptr,
                                   sizeof(GUI_1119), "PedestrianLampDirection GUI menu registration")) {
        if (g_host->log) g_host->log("pedlamps  GUI hook unavailable; gameplay hooks installed but dormant (no custom tool exposed)");
        return 0;
    }
    g_guiNext = (GuiInitFn)guiContinuation;

    if (g_host->log) {
        g_host->log("pedlamps  ready v1.0.1 - single-click tool active; private command dispatch avoids shared pedestrian-action hook");
    }
    return 0;
}

extern "C" int __stdcall DllMain(void* module, unsigned reason, void*) {
    if (reason == 1) DisableThreadLibraryCalls(module);
    return 1;
}
