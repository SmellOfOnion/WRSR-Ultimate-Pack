#if !defined(_WIN64) && !defined(__x86_64__) && !defined(_M_X64)
#error Factory Connections Enhanced requires x86-64.
#endif

#define WINAPI __stdcall
#define DLL_PROCESS_ATTACH 1u

#include "tesmio_api.h"

typedef unsigned char      u8;
typedef unsigned int       u32;
typedef unsigned long long u64;
typedef signed int         i32;
typedef signed long long   i64;
typedef unsigned long long usize;
typedef int                BOOL;
typedef void*              HMODULE;
typedef void*              LPVOID;

__declspec(dllimport) BOOL WINAPI DisableThreadLibraryCalls(HMODULE module);
__declspec(dllimport) u32  WINAPI GetCurrentThreadId(void);

int _fltused = 0;

static void fce_relocation_anchor_target(void) {}
void* volatile fce_relocation_anchor = (void*)&fce_relocation_anchor_target;

typedef void (__fastcall *FactorySnapFn)(i64 game);
typedef void (__fastcall *ConstructionActionFn)(i64 game, int action, u64 context);
typedef void (__fastcall *RouteValidationFn)(u64 manager, char fullValidation);
typedef unsigned long long (__fastcall *PathMergeFn)(void* manager, int pathA, int pathB, unsigned char mode);
typedef void (__fastcall *RefreshWorldFn)(void* manager);
typedef u64 (__fastcall *SpatialQueryFn)(i64 manager, void* position, float radius, float height,
                                         i64 p5, i64 p6, i64* p7, int* p8, char p9, char p10,
                                         char p11, i64 p12, int p13, float p14, char p15,
                                         float p16, float p17, u32 p18, int p19, u64* p20);

#ifndef FCE_VERSION_STRING
#error FCE_VERSION_STRING must be defined by the build.
#endif

static const char MOD_NAME[] = "Factory Connections Enhanced";
static const char MOD_VERSION[] = FCE_VERSION_STRING;
static const char LOG_PREFIX[] = "[FactoryConnectionsEnhanced] ";

static const usize RVA_FACTORY_SNAP      = 0x003F5CF0ull;
static const usize RVA_FACTORY_ACTION    = 0x003F5ED0ull;
static const usize RVA_ROUTE_VALIDATION  = 0x00543770ull;
static const usize RVA_ROAD_ACTION       = 0x003EF150ull;
static const usize RVA_PED_ACTION        = 0x003F5910ull;
static const usize RVA_SPATIAL_QUERY     = 0x00590250ull;
static const usize RVA_PATH_MERGE        = 0x00564AF0ull;
static const usize RVA_WORLD_REFRESH     = 0x00577D90ull;
static const usize RVA_ACTION_HELD       = 0x00A9EF50ull;
static const usize RVA_ACTION_PRESS      = 0x00A9EF51ull;

static const usize GAME_CURSOR_X         = 0x0F9Cull;
static const usize GAME_CURSOR_Y         = 0x0FA0ull;
static const usize GAME_CURSOR_Z         = 0x0FA4ull;
static const usize GAME_SNAP_SEGMENT     = 0x0F6E8ull;
static const usize GAME_SNAP_NODE        = 0x0F6F0ull;
static const usize GAME_SNAP_BUILDING    = 0x0F740ull;
static const usize GAME_ROAD_MANAGER     = 0x0F840ull;
static const usize GAME_PED_MANAGER      = 0x0FA08ull;
static const usize GAME_FACTORY_MANAGER  = 0x0FA60ull;
static const usize GAME_ACTIVE_BUILD_CMD = 0x0D4C8ull;
static const usize GAME_TOOL_ACTIVE      = 0x0D34Cull;

static const usize MGR_WORLD_TYPE       = 0x0258ull;
static const usize MGR_NODE_BEGIN       = 0x0298ull;
static const usize MGR_NODE_END         = 0x02A0ull;
static const usize MGR_CANON_BEGIN      = 0x02B0ull;
static const usize MGR_CANON_END        = 0x02B8ull;
static const usize MGR_ROUTE_VALID      = 0x0315ull;
static const usize MGR_ERROR_CLASS      = 0x0318ull;
static const usize MGR_ERROR_TEXT       = 0x031Cull;
static const u32   ERROR_DIRECT_BUILDINGS = 0x045Cull;

static const usize NODE_X               = 0x0004ull;
static const usize NODE_Y               = 0x0008ull;
static const usize NODE_Z               = 0x000Cull;
static const usize NODE_BINDING         = 0x00C8ull;

static const usize SEG_END_A            = 0x0020ull;
static const usize SEG_END_B            = 0x0028ull;
static const usize SEG_PATH_CLASS       = 0x0120ull;
static const usize SEG_NETWORK_CLASS    = 0x012Cull;
static const i32   FACTORY_CLASS        = 5;
static const float SNAP_RADIUS_SQ       = 36.0f;
static const usize MAX_MANAGER_POINTERS = 262144ull;

static const struct TsmHost* g_host = (const struct TsmHost*)0;
static u8* g_exe = (u8*)0;
static usize g_exe_size = 0;
static FactorySnapFn g_next_factory_snap = (FactorySnapFn)0;
static ConstructionActionFn g_next_factory_action = (ConstructionActionFn)0;
static ConstructionActionFn g_next_road_action = (ConstructionActionFn)0;
static ConstructionActionFn g_next_ped_action = (ConstructionActionFn)0;
static SpatialQueryFn g_next_spatial_query = (SpatialQueryFn)0;
static PathMergeFn g_path_merge = (PathMergeFn)0;
static RefreshWorldFn g_refresh_world = (RefreshWorldFn)0;
static RouteValidationFn g_route_validation = (RouteValidationFn)0;
static u8* g_action_held = (u8*)0;
static u8* g_action_press = (u8*)0;
static usize g_factory_snap_stolen = 0;
static usize g_factory_action_stolen = 0;
static usize g_road_action_stolen = 0;
static usize g_ped_action_stolen = 0;
static usize g_spatial_stolen = 0;
static u8 g_factory_snap_expected[32];
static u8 g_factory_action_expected[32];
static u8 g_road_action_expected[32];
static u8 g_ped_action_expected[32];
static u8 g_spatial_expected[32];
static int g_ready = 0;
static int g_factory_press_latched = 0;
static int g_direct_override_armed = 0;
enum NativeScopeKind {
    NATIVE_SCOPE_NONE = 0,
    NATIVE_SCOPE_ROAD = 1,
    NATIVE_SCOPE_PEDESTRIAN = 2,
    NATIVE_SCOPE_FACTORY = 3
};

static u8* g_last_game = (u8*)0;
static int g_native_scope_depth = 0;
static u32 g_native_scope_thread = 0;
static int g_native_scope_kind = NATIVE_SCOPE_NONE;
static u8* g_active_planning_start_node = (u8*)0;

static int readable(const void* p, usize n) {
    if (!p || !g_host || !g_host->readablePtr) return 0;
    return g_host->readablePtr(p, n) != 0;
}

static void copy_bytes(u8* dst, const u8* src, usize n) {
    usize i;
    for (i = 0; i < n; ++i) dst[i] = src[i];
}

static u32 load_u32(const void* p) {
    const u8* b = (const u8*)p;
    return ((u32)b[0]) | ((u32)b[1] << 8) | ((u32)b[2] << 16) | ((u32)b[3] << 24);
}

static u64 load_u64(const void* p) {
    const u8* b = (const u8*)p;
    return ((u64)b[0]) | ((u64)b[1] << 8) | ((u64)b[2] << 16) | ((u64)b[3] << 24) |
           ((u64)b[4] << 32) | ((u64)b[5] << 40) | ((u64)b[6] << 48) | ((u64)b[7] << 56);
}

static float load_f32(const void* p) {
    union { u32 u; float f; } v;
    v.u = load_u32(p);
    return v.f;
}

static void store_u8(void* p, u8 value) { *(u8*)p = value; }

static void store_u32(void* p, u32 value) {
    u8* b = (u8*)p;
    b[0] = (u8)value;
    b[1] = (u8)(value >> 8);
    b[2] = (u8)(value >> 16);
    b[3] = (u8)(value >> 24);
}

static void store_u64(void* p, u64 value) {
    u8* b = (u8*)p;
    b[0] = (u8)value;
    b[1] = (u8)(value >> 8);
    b[2] = (u8)(value >> 16);
    b[3] = (u8)(value >> 24);
    b[4] = (u8)(value >> 32);
    b[5] = (u8)(value >> 40);
    b[6] = (u8)(value >> 48);
    b[7] = (u8)(value >> 56);
}

static void store_f32(void* p, float value) {
    union { u32 u; float f; } v;
    v.f = value;
    store_u32(p, v.u);
}

static int string_equals_literal(const char* value, const char* literal, usize max_chars) {
    usize i;
    if (!value || !literal || !readable(value, 1)) return 0;
    for (i = 0; i < max_chars; ++i) {
        char a;
        char b;
        if (!readable(value + i, 1)) return 0;
        a = value[i];
        b = literal[i];
        if (a != b) return 0;
        if (b == '\0') return 1;
    }
    return 0;
}

static const char* active_build_command(u8* game) {
    const char* command;
    if (!game || !readable(game + GAME_ACTIVE_BUILD_CMD, 8)) return (const char*)0;
    command = (const char*)(usize)load_u64(game + GAME_ACTIVE_BUILD_CMD);
    if (!command || !readable(command, 1)) return (const char*)0;
    return command;
}

static int command_in_list(u8* game, const char* const* commands, usize count, usize max_chars) {
    const char* active = active_build_command(game);
    usize i;
    if (!active) return 0;
    for (i = 0; i < count; ++i) {
        if (string_equals_literal(active, commands[i], max_chars)) return 1;
    }
    return 0;
}

static int active_factory_draw_command(u8* game) {
    static const char* const commands[] = {
        "factoryconnection",
        "factoryconnection_oneway"
    };
    return command_in_list(game, commands, sizeof(commands) / sizeof(commands[0]), 32);
}

static int active_road_draw_command(u8* game) {
    static const char* const commands[] = {
        "road_mud",
        "road_gravel",
        "road_asphalt",
        "road_onelane",
        "road_panel",
        "road_brick",
        "road_brickside",
        "road_bricktroley",
        "road_bricktram",
        "road_asphaltside",
        "road_asphalttroley",
        "road_asphalttram",
        "road_paneltram"
    };
    return command_in_list(game, commands, sizeof(commands) / sizeof(commands[0]), 32);
}

static int active_pedestrian_draw_command(u8* game) {
    static const char* const commands[] = {
        "pedestrianway_mud",
        "pedestrianway",
        "pedestrianway_asplhalt",
        "pedestrianway_aphalt_lamps",
        "pedestrianway_brick",
        "pedestrianway_brick_lamps"
    };
    return command_in_list(game, commands, sizeof(commands) / sizeof(commands[0]), 40);
}

static int manager_world_type(u8* world) {
    if (!world || !readable(world + MGR_WORLD_TYPE, 4)) return -1;
    return (i32)load_u32(world + MGR_WORLD_TYPE);
}

static int ptr_vector(void* owner, usize begin_off, usize end_off,
                      u8*** out_begin, usize* out_count) {
    u8* base = (u8*)owner;
    u8** begin;
    u8** end;
    usize bytes;
    if (!readable(base + begin_off, 16)) return 0;
    begin = (u8**)(usize)load_u64(base + begin_off);
    end   = (u8**)(usize)load_u64(base + end_off);
    if (!begin || !end || end < begin) return 0;
    bytes = (usize)((u8*)end - (u8*)begin);
    if ((bytes & 7ull) != 0) return 0;
    if ((bytes >> 3) > MAX_MANAGER_POINTERS) return 0;
    if (bytes && !readable(begin, bytes)) return 0;
    *out_begin = begin;
    *out_count = bytes >> 3;
    return 1;
}

static int contains_u32(const u8* p, usize n, u32 needle) {
    usize i;
    for (i = 0; i + 4 <= n; ++i) {
        if (load_u32(p + i) == needle) return 1;
    }
    return 0;
}

static int validate_u32_markers(const u8* p, usize n, const u32* markers, usize count, int minimum) {
    usize i;
    int score = 0;
    if (!p || !markers || !readable(p, n)) return 0;
    for (i = 0; i < count; ++i) {
        if (contains_u32(p, n, markers[i])) ++score;
    }
    return score >= minimum;
}

static usize decode_modrm(const u8* p, usize max, int* rip_relative) {
    u8 modrm, mod, rm;
    usize n = 1;
    if (max < 1) return 0;
    modrm = p[0];
    mod = (u8)(modrm >> 6);
    rm  = (u8)(modrm & 7);
    if (mod == 3) return n;
    if (rm == 4) {
        u8 sib, base;
        if (max < n + 1) return 0;
        sib = p[n++];
        base = (u8)(sib & 7);
        if (mod == 0 && base == 5) {
            if (max < n + 4) return 0;
            *rip_relative = 1;
            return n + 4;
        }
    } else if (mod == 0 && rm == 5) {
        if (max < n + 4) return 0;
        *rip_relative = 1;
        return n + 4;
    }
    if (mod == 1) {
        if (max < n + 1) return 0;
        n += 1;
    } else if (mod == 2) {
        if (max < n + 4) return 0;
        n += 4;
    }
    return n;
}

static usize decode_x64_instruction(const u8* p, usize max, int* unsafe) {
    usize n = 0, m;
    int prefix66 = 0;
    int rex_w = 0;
    u8 op, op2, reg;
    *unsafe = 0;
    if (!p || max == 0) return 0;

    for (;;) {
        if (n >= max) return 0;
        op = p[n];
        if (op == 0x66) { prefix66 = 1; ++n; continue; }
        if (op == 0x67) { *unsafe = 1; return n + 1; }
        if (op == 0xF0 || op == 0xF2 || op == 0xF3 || op == 0x2E || op == 0x36 ||
            op == 0x3E || op == 0x26 || op == 0x64 || op == 0x65) { ++n; continue; }
        if ((op & 0xF0) == 0x40) { rex_w = (op & 8) != 0; ++n; continue; }
        break;
    }

    if (n >= max) return 0;
    op = p[n++];

    if ((op >= 0x50 && op <= 0x5F) || op == 0x90 || op == 0x98 || op == 0x99 ||
        op == 0x9C || op == 0x9D || op == 0xC3 || op == 0xCC) return n;
    if (op >= 0xB8 && op <= 0xBF) {
        usize imm = rex_w ? 8ull : (prefix66 ? 2ull : 4ull);
        if (max < n + imm) return 0;
        return n + imm;
    }
    if (op == 0x68) { if (max < n + 4) return 0; return n + 4; }
    if (op == 0x6A) { if (max < n + 1) return 0; return n + 1; }
    if (op == 0xC2) { if (max < n + 2) return 0; return n + 2; }

    if (op == 0xE8 || op == 0xE9 || op == 0xEB || (op >= 0x70 && op <= 0x7F) ||
        (op >= 0xA0 && op <= 0xA3)) {
        *unsafe = 1;
        return n;
    }

    if (op == 0x0F) {
        if (n >= max) return 0;
        op2 = p[n++];
        if (op2 >= 0x80 && op2 <= 0x8F) { *unsafe = 1; return n; }
        if (op2 == 0x10 || op2 == 0x11 || op2 == 0x1F || op2 == 0x28 || op2 == 0x29 ||
            op2 == 0x2E || op2 == 0x2F || op2 == 0x54 || op2 == 0x55 || op2 == 0x56 ||
            op2 == 0x57 || op2 == 0x6E || op2 == 0x6F || op2 == 0x7E || op2 == 0x7F ||
            op2 == 0xAF || op2 == 0xB6 || op2 == 0xB7 || op2 == 0xBE || op2 == 0xBF) {
            int rip = 0;
            m = decode_modrm(p + n, max - n, &rip);
            if (!m) return 0;
            n += m;
            if (rip) *unsafe = 1;
            return n;
        }
        if (op2 == 0x70 || op2 == 0xBA || op2 == 0xC2 || op2 == 0xA4 || op2 == 0xAC) {
            int rip = 0;
            m = decode_modrm(p + n, max - n, &rip);
            if (!m || max < n + m + 1) return 0;
            n += m + 1;
            if (rip) *unsafe = 1;
            return n;
        }
        return 0;
    }

    if ((op <= 0x03) || (op >= 0x08 && op <= 0x0B) || (op >= 0x10 && op <= 0x13) ||
        (op >= 0x18 && op <= 0x1B) || (op >= 0x20 && op <= 0x23) ||
        (op >= 0x28 && op <= 0x2B) || (op >= 0x30 && op <= 0x33) ||
        (op >= 0x38 && op <= 0x3B) || op == 0x63 ||
        (op >= 0x84 && op <= 0x8F) || (op >= 0x88 && op <= 0x8B) ||
        op == 0xC0 || op == 0xC1 || op == 0xC6 || op == 0xC7 ||
        (op >= 0xD0 && op <= 0xD3) || op == 0xF6 || op == 0xF7 || op == 0xFE || op == 0xFF ||
        op == 0x69 || op == 0x6B || (op >= 0x80 && op <= 0x83)) {
        int rip = 0;
        usize imm = 0;
        if (n >= max) return 0;
        reg = (u8)((p[n] >> 3) & 7);
        m = decode_modrm(p + n, max - n, &rip);
        if (!m) return 0;
        n += m;
        if (rip) *unsafe = 1;
        if (op == 0xC0 || op == 0xC1 || op == 0xC6 || op == 0x6B ||
            op == 0x80 || op == 0x82 || op == 0x83) imm = 1;
        else if (op == 0xC7 || op == 0x69 || op == 0x81) imm = (op == 0xC7) ? 4 : (prefix66 ? 2 : 4);
        else if (op == 0xF6 && (reg == 0 || reg == 1)) imm = 1;
        else if (op == 0xF7 && (reg == 0 || reg == 1)) imm = prefix66 ? 2 : 4;
        if (max < n + imm) return 0;
        return n + imm;
    }

    return 0;
}

static usize safe_entry_span(const u8* target, usize cap) {
    usize total = 0;
    while (total < 14) {
        int unsafe = 0;
        usize len;
        if (total >= cap) return 0;
        if (!readable(target + total, cap - total)) return 0;
        len = decode_x64_instruction(target + total, cap - total, &unsafe);
        if (!len || unsafe || total + len > cap) return 0;
        total += len;
    }
    return total;
}

static int validate_factory_snap_shape(const u8* p) {
    static const u32 markers[] = {
        0x00000F9Cu, 0x0000F6E8u, 0x0000F6F0u, 0x0000F740u, 0x00011E78u,
        0x00011E80u, 0x00000A10u, 0x00000A18u, 0x000005D0u
    };
    return validate_u32_markers(p, 0x1E0ull, markers, sizeof(markers) / sizeof(markers[0]), 7);
}

static int validate_factory_action_shape(const u8* p) {
    static const u32 markers[] = {
        0x0000FA60u, 0x0000D34Cu, 0x0000D350u, 0x00000F9Cu,
        0x00000FA4u, 0x00000315u, 0x00000318u
    };
    return validate_u32_markers(p, 0x8D0ull, markers, sizeof(markers) / sizeof(markers[0]), 5);
}

static int validate_route_validation_shape(const u8* p) {
    static const u32 markers[] = {
        0x00000318u, 0x0000031Cu, 0x00000315u, 0x0000045Au, 0x00000454u, 0x00000452u
    };
    return validate_u32_markers(p, 0x2800ull, markers, sizeof(markers) / sizeof(markers[0]), 5);
}

static int validate_road_action_shape(const u8* p) {
    static const u32 markers[] = {0x0000F840u, 0x0000D34Cu, 0x00000F9Cu, 0x00000FA4u};
    return validate_u32_markers(p, 0x4E0ull, markers, sizeof(markers) / sizeof(markers[0]), 3);
}

static int validate_ped_action_shape(const u8* p) {
    static const u32 markers[] = {0x0000FA08u, 0x0000D34Cu, 0x0000F840u, 0x00000F9Cu};
    return validate_u32_markers(p, 0x3E0ull, markers, sizeof(markers) / sizeof(markers[0]), 3);
}

static int validate_path_merge_shape(const u8* p) {
    static const u32 markers[] = {0x000002B0u, 0x00000120u, 0x000001BCu, 0x00000258u};
    return validate_u32_markers(p, 0x1600ull, markers, sizeof(markers) / sizeof(markers[0]), 3);
}

static int validate_world_refresh_shape(const u8* p) {
    static const u32 markers[] = {0x000002B0u, 0x00000298u};
    return validate_u32_markers(p, 0x900ull, markers, sizeof(markers) / sizeof(markers[0]), 1);
}

static int validate_spatial_query_shape(const u8* p) {
    static const u32 markers[] = {
        0x000002B0u, 0x000002B8u, 0x00000020u, 0x00000028u, 0x0000012Cu
    };
    return validate_u32_markers(p, 0xB00ull, markers, sizeof(markers) / sizeof(markers[0]), 3);
}

static float dist_sq(float ax, float ay, float az, float bx, float by, float bz) {
    float dx = ax - bx, dy = ay - by, dz = az - bz;
    return dx*dx + dy*dy + dz*dz;
}

static int segment_is_factory(u8* segment) {
    if (!segment || !readable(segment, SEG_NETWORK_CLASS + 4)) return 0;
    return (i32)load_u32(segment + SEG_NETWORK_CLASS) == FACTORY_CLASS;
}

static int node_present_in_manager(u8* manager, u8* node) {
    u8** begin;
    usize count, i;
    if (!manager || !node || !ptr_vector(manager, MGR_NODE_BEGIN, MGR_NODE_END, &begin, &count)) return 0;
    for (i = 0; i < count; ++i) {
        if ((u8*)(usize)load_u64(begin + i) == node) return 1;
    }
    return 0;
}

struct FactoryNodeInfo {
    int degree;
    int path_a;
    int path_b;
    u32 kind_a;
    u32 kind_b;
};

static int inspect_factory_node(u8* manager, u8* node, struct FactoryNodeInfo* info) {
    u8** begin;
    usize count;
    usize i;

    if (!manager || !node || !info) return 0;
    if (!readable(node, NODE_BINDING + 8) || load_u64(node + NODE_BINDING) != 0) return 0;
    if (!ptr_vector(manager, MGR_CANON_BEGIN, MGR_CANON_END, &begin, &count)) return 0;

    info->degree = 0;
    info->path_a = -1;
    info->path_b = -1;
    info->kind_a = 0;
    info->kind_b = 0;

    for (i = 0; i < count; ++i) {
        u8* segment = (u8*)(usize)load_u64(begin + i);
        u8* end_a;
        u8* end_b;
        u32 kind;

        if (!segment || !segment_is_factory(segment) ||
            !readable(segment + SEG_END_A, 16) ||
            !readable(segment + SEG_PATH_CLASS, 4)) continue;

        end_a = (u8*)(usize)load_u64(segment + SEG_END_A);
        end_b = (u8*)(usize)load_u64(segment + SEG_END_B);
        if (end_a != node && end_b != node) continue;

        kind = load_u32(segment + SEG_PATH_CLASS);
        if (kind >= 10u) return 0;

        if (info->degree == 0) {
            info->path_a = (int)i;
            info->kind_a = kind;
        } else if (info->degree == 1) {
            info->path_b = (int)i;
            info->kind_b = kind;
        }
        ++info->degree;
    }

    return 1;
}

static int factory_node_degree(u8* manager, u8* node) {
    struct FactoryNodeInfo info;
    if (!inspect_factory_node(manager, node, &info)) return -1;
    return info.degree;
}

static u8* nearest_free_factory_node(u8* manager, float x, float y, float z, float max_d2) {
    u8** begin;
    usize count, i;
    u8* best = (u8*)0;
    float best_d2 = max_d2;
    if (!manager || !ptr_vector(manager, MGR_NODE_BEGIN, MGR_NODE_END, &begin, &count)) return (u8*)0;
    for (i = 0; i < count; ++i) {
        u8* node = (u8*)(usize)load_u64(begin + i);
        float nx, ny, nz, d2;
        if (!node || !readable(node, NODE_BINDING + 8) || load_u64(node + NODE_BINDING) != 0 ||
            !readable(node + NODE_X, 12)) continue;
        nx = load_f32(node + NODE_X);
        ny = load_f32(node + NODE_Y);
        nz = load_f32(node + NODE_Z);
        d2 = dist_sq(nx, ny, nz, x, y, z);
        if (d2 < best_d2) { best_d2 = d2; best = node; }
    }
    return best;
}

static void snap_cursor_to_free_node(u8* game, u8* node) {
    if (!game || !node || !readable(game + GAME_CURSOR_X, 12) || !readable(node + NODE_X, 12)) return;
    store_f32(game + GAME_CURSOR_X, load_f32(node + NODE_X));
    store_f32(game + GAME_CURSOR_Y, load_f32(node + NODE_Y));
    store_f32(game + GAME_CURSOR_Z, load_f32(node + NODE_Z));
    if (!readable(game + GAME_SNAP_SEGMENT, 16)) return;
    store_u64(game + GAME_SNAP_SEGMENT, 0);
    store_u64(game + GAME_SNAP_NODE, (u64)(usize)node);
}

static int factory_node_incidents(u8* manager, u8* node, int* path_a, int* path_b) {
    struct FactoryNodeInfo info;
    if (!path_a || !path_b || !inspect_factory_node(manager, node, &info)) return 0;
    if (info.degree != 2 || info.path_a < 0 || info.path_b < 0 ||
        info.path_a == info.path_b || info.kind_a != info.kind_b) return 0;
    *path_a = info.path_a;
    *path_b = info.path_b;
    return 1;
}

static int merge_factory_node(u8* manager, u8* node) {
    int path_a = -1;
    int path_b = -1;
    u64 result;
    if (!manager || !node || !g_path_merge) return 0;
    if (!factory_node_incidents(manager, node, &path_a, &path_b)) return 0;
    result = g_path_merge(manager, path_a, path_b, 0);
    if (result && g_refresh_world) g_refresh_world(manager);
    return result != 0;
}

static int enter_native_scope(int kind) {
    u32 thread_id;
    if (kind < NATIVE_SCOPE_ROAD || kind > NATIVE_SCOPE_FACTORY) return 0;
    thread_id = GetCurrentThreadId();
    if (g_native_scope_depth == 0) {
        g_native_scope_thread = thread_id;
        g_native_scope_kind = kind;
        g_native_scope_depth = 1;
        return 1;
    }
    if (g_native_scope_thread != thread_id || g_native_scope_kind != kind) return 0;
    ++g_native_scope_depth;
    return 1;
}

static void leave_native_scope(int entered) {
    if (!entered) return;
    if (g_native_scope_depth <= 0) {
        g_native_scope_depth = 0;
        g_native_scope_thread = 0;
        g_native_scope_kind = NATIVE_SCOPE_NONE;
        return;
    }
    --g_native_scope_depth;
    if (g_native_scope_depth == 0) {
        g_native_scope_thread = 0;
        g_native_scope_kind = NATIVE_SCOPE_NONE;
        g_last_game = (u8*)0;
    }
}

static int manager_matches_game_world(u8* game, usize manager_off, u8* manager) {
    u8* expected;
    if (!game || !manager || !readable(game + manager_off, 8)) return 0;
    expected = (u8*)(usize)load_u64(game + manager_off);
    return expected && expected == manager;
}

static int should_ignore_spatial_world(u8* manager) {
    u8* game = g_last_game;
    if (!manager || !game || g_native_scope_depth <= 0 ||
        g_native_scope_thread != GetCurrentThreadId()) return 0;

    if (g_native_scope_kind == NATIVE_SCOPE_ROAD ||
        g_native_scope_kind == NATIVE_SCOPE_PEDESTRIAN) {
        return manager_matches_game_world(game, GAME_FACTORY_MANAGER, manager) &&
               manager_world_type(manager) == FACTORY_CLASS;
    }

    if (g_native_scope_kind == NATIVE_SCOPE_FACTORY) {
        return manager_matches_game_world(game, GAME_ROAD_MANAGER, manager) ||
               manager_matches_game_world(game, GAME_PED_MANAGER, manager);
    }

    return 0;
}

static void __fastcall factory_snap_hook(i64 game_value) {
    u8* game = (u8*)(usize)game_value;
    u8* manager;
    u8* node;
    float cx, cy, cz;
    int press;
    g_next_factory_snap(game_value);

    if (!active_factory_draw_command(game)) {
        g_factory_press_latched = 0;
        g_active_planning_start_node = (u8*)0;
        return;
    }
    if (!game || !readable(game + GAME_CURSOR_X, 12) || !readable(game + GAME_SNAP_BUILDING, 8) ||
        !readable(game + GAME_FACTORY_MANAGER, 8)) return;

    press = (g_action_press && readable(g_action_press, 1) && *g_action_press) ? 1 : 0;
    if (load_u64(game + GAME_SNAP_BUILDING) != 0) {
        if (!press) g_factory_press_latched = 0;
        return;
    }
    manager = (u8*)(usize)load_u64(game + GAME_FACTORY_MANAGER);
    if (!manager || manager_world_type(manager) != FACTORY_CLASS) return;
    cx = load_f32(game + GAME_CURSOR_X);
    cy = load_f32(game + GAME_CURSOR_Y);
    cz = load_f32(game + GAME_CURSOR_Z);
    node = nearest_free_factory_node(manager, cx, cy, cz, SNAP_RADIUS_SQ);
    if (!node) {
        if (!press) g_factory_press_latched = 0;
        return;
    }
    snap_cursor_to_free_node(game, node);
    if (!press) {
        g_factory_press_latched = 0;
        return;
    }
    if (g_factory_press_latched) return;
    g_factory_press_latched = 1;
    g_active_planning_start_node = factory_node_degree(manager, node) == 1 ? node : (u8*)0;
}

static int manager_has_direct_building_error(u8* manager) {
    return manager && readable(manager + MGR_ERROR_CLASS, 8) &&
           load_u32(manager + MGR_ERROR_TEXT) == ERROR_DIRECT_BUILDINGS;
}

static void reset_route_error_for_revalidation(u8* manager) {
    if (!manager || !readable(manager + MGR_ROUTE_VALID, 1) || !readable(manager + MGR_ERROR_CLASS, 8)) return;
    store_u8(manager + MGR_ROUTE_VALID, 1);
    store_u32(manager + MGR_ERROR_CLASS, 0xFFFFFFFFu);
    store_u32(manager + MGR_ERROR_TEXT, 0xFFFFFFFFu);
}

static int revalidate_without_direct_building_rule(u8* manager) {
    if (!manager_has_direct_building_error(manager) || !g_route_validation) return 0;
    reset_route_error_for_revalidation(manager);
    g_route_validation((u64)(usize)manager, 1);
    return readable(manager + MGR_ROUTE_VALID, 1) && *(u8*)(manager + MGR_ROUTE_VALID) != 0;
}

static u64 __fastcall spatial_query_hook(i64 manager_value, void* position, float radius, float height,
                                       i64 p5, i64 p6, i64* p7, int* p8, char p9, char p10,
                                       char p11, i64 p12, int p13, float p14, char p15,
                                       float p16, float p17, u32 p18, int p19, u64* p20) {
    u8* manager = (u8*)(usize)manager_value;
    if (should_ignore_spatial_world(manager)) return 0;
    return g_next_spatial_query(manager_value, position, radius, height, p5, p6, p7, p8, p9, p10,
                                p11, p12, p13, p14, p15, p16, p17, p18, p19, p20);
}

static void run_scoped_action(i64 game, int action, u64 context, int kind, int active, ConstructionActionFn next) {
    int scoped = 0;
    if (active) {
        g_last_game = (u8*)(usize)game;
        scoped = enter_native_scope(kind);
    }
    next(game, action, context);
    leave_native_scope(scoped);
}

static void __fastcall road_action_hook(i64 game, int action, u64 context) {
    u8* g = (u8*)(usize)game;
    run_scoped_action(game, action, context, NATIVE_SCOPE_ROAD, active_road_draw_command(g), g_next_road_action);
}

static void __fastcall pedestrian_action_hook(i64 game, int action, u64 context) {
    u8* g = (u8*)(usize)game;
    run_scoped_action(game, action, context, NATIVE_SCOPE_PEDESTRIAN, active_pedestrian_draw_command(g), g_next_ped_action);
}

static void __fastcall factory_action_hook(i64 game_value, int action, u64 context) {
    u8* game = (u8*)(usize)game_value;
    u8* manager = (u8*)0;
    int tool_active = 0;
    int release_attempt = 0;
    int releasing_armed_route = 0;
    int scoped = 0;

    g_last_game = game;
    if (game && active_factory_draw_command(game) && readable(game + GAME_FACTORY_MANAGER, 8)) {
        manager = (u8*)(usize)load_u64(game + GAME_FACTORY_MANAGER);
        if (manager && manager_world_type(manager) == FACTORY_CLASS) {
            int held = 0;
            tool_active = readable(game + GAME_TOOL_ACTIVE, 1) && *(u8*)(game + GAME_TOOL_ACTIVE) != 0;
            held = g_action_held && readable(g_action_held, 1) && *g_action_held != 0;
            release_attempt = tool_active && !held;
            if (g_direct_override_armed && release_attempt) {
                reset_route_error_for_revalidation(manager);
                releasing_armed_route = 1;
            }
            scoped = enter_native_scope(NATIVE_SCOPE_FACTORY);
        }
    } else {
        g_direct_override_armed = 0;
        g_active_planning_start_node = (u8*)0;
    }

    g_next_factory_action(game_value, action, context);

    if (manager && active_factory_draw_command(game)) {
        if (manager_has_direct_building_error(manager)) {
            g_direct_override_armed = revalidate_without_direct_building_rule(manager);
        } else if (readable(manager + MGR_ROUTE_VALID, 1) && *(u8*)(manager + MGR_ROUTE_VALID) == 0) {
            g_direct_override_armed = 0;
        } else if (!tool_active) {
            g_direct_override_armed = 0;
        }

        if (release_attempt) {
            if (g_active_planning_start_node) {
                if (node_present_in_manager(manager, g_active_planning_start_node) &&
                    factory_node_degree(manager, g_active_planning_start_node) == 2) {
                    merge_factory_node(manager, g_active_planning_start_node);
                }
                g_active_planning_start_node = (u8*)0;
            }
            if (releasing_armed_route) g_direct_override_armed = 0;
        }
    }

    leave_native_scope(scoped);

    if (!active_factory_draw_command(game) ||
        (readable(game + GAME_TOOL_ACTIVE, 1) && *(u8*)(game + GAME_TOOL_ACTIVE) == 0)) {
        g_direct_override_armed = 0;
        g_active_planning_start_node = (u8*)0;
        g_factory_press_latched = 0;
    }
}

static int validate_offsets_against_exe(void) {
    u8* factory_snap;
    u8* factory_action;
    u8* validation;
    u8* road_action;
    u8* ped_action;
    u8* spatial_query;
    u8* merge;
    u8* refresh;
    if (!g_exe || g_exe_size <= RVA_ACTION_PRESS) return 0;
    if (RVA_FACTORY_SNAP + 0x1E0ull > g_exe_size) return 0;
    if (RVA_FACTORY_ACTION + 0x8D0ull > g_exe_size) return 0;
    if (RVA_ROUTE_VALIDATION + 0x2800ull > g_exe_size) return 0;
    if (RVA_ROAD_ACTION + 0x4E0ull > g_exe_size) return 0;
    if (RVA_PED_ACTION + 0x3E0ull > g_exe_size) return 0;
    if (RVA_SPATIAL_QUERY + 0xB00ull > g_exe_size) return 0;
    if (RVA_PATH_MERGE + 0x1600ull > g_exe_size) return 0;
    if (RVA_WORLD_REFRESH + 0x900ull > g_exe_size) return 0;

    factory_snap = g_exe + RVA_FACTORY_SNAP;
    factory_action = g_exe + RVA_FACTORY_ACTION;
    validation = g_exe + RVA_ROUTE_VALIDATION;
    road_action = g_exe + RVA_ROAD_ACTION;
    ped_action = g_exe + RVA_PED_ACTION;
    spatial_query = g_exe + RVA_SPATIAL_QUERY;
    merge = g_exe + RVA_PATH_MERGE;
    refresh = g_exe + RVA_WORLD_REFRESH;

    if (!validate_factory_snap_shape(factory_snap)) return 0;
    if (!validate_factory_action_shape(factory_action)) return 0;
    if (!validate_route_validation_shape(validation)) return 0;
    if (!validate_road_action_shape(road_action)) return 0;
    if (!validate_ped_action_shape(ped_action)) return 0;
    if (!validate_spatial_query_shape(spatial_query)) return 0;
    if (!validate_path_merge_shape(merge)) return 0;
    if (!validate_world_refresh_shape(refresh)) return 0;

    g_factory_snap_stolen = safe_entry_span(factory_snap, sizeof(g_factory_snap_expected));
    g_factory_action_stolen = safe_entry_span(factory_action, sizeof(g_factory_action_expected));
    g_road_action_stolen = safe_entry_span(road_action, sizeof(g_road_action_expected));
    g_ped_action_stolen = safe_entry_span(ped_action, sizeof(g_ped_action_expected));
    g_spatial_stolen = safe_entry_span(spatial_query, sizeof(g_spatial_expected));
    if (g_factory_snap_stolen < 14 || g_factory_snap_stolen > sizeof(g_factory_snap_expected)) return 0;
    if (g_factory_action_stolen < 14 || g_factory_action_stolen > sizeof(g_factory_action_expected)) return 0;
    if (g_road_action_stolen < 14 || g_road_action_stolen > sizeof(g_road_action_expected)) return 0;
    if (g_ped_action_stolen < 14 || g_ped_action_stolen > sizeof(g_ped_action_expected)) return 0;
    if (g_spatial_stolen < 14 || g_spatial_stolen > sizeof(g_spatial_expected)) return 0;
    copy_bytes(g_factory_snap_expected, factory_snap, g_factory_snap_stolen);
    copy_bytes(g_factory_action_expected, factory_action, g_factory_action_stolen);
    copy_bytes(g_road_action_expected, road_action, g_road_action_stolen);
    copy_bytes(g_ped_action_expected, ped_action, g_ped_action_stolen);
    copy_bytes(g_spatial_expected, spatial_query, g_spatial_stolen);

    g_route_validation = (RouteValidationFn)(void*)validation;
    g_path_merge = (PathMergeFn)(void*)merge;
    g_refresh_world = (RefreshWorldFn)(void*)refresh;
    g_action_held = g_exe + RVA_ACTION_HELD;
    g_action_press = g_exe + RVA_ACTION_PRESS;
    if (!readable(g_action_held, 2)) return 0;
    return 1;
}

__declspec(dllexport) u32 TsmPluginApiVersion(void) {
    return 4u;
}

__declspec(dllexport) int TsmPluginInit(const void* host_ptr, struct TsmPluginInfo* info) {
    const struct TsmHost* host = (const struct TsmHost*)host_ptr;
    if (info) {
        info->name = MOD_NAME;
        info->version = MOD_VERSION;
    }
    if (!host || host->apiVersion < 3u || host->apiVersion > 4u || !host->exeBase ||
        !host->log || !host->readablePtr || !host->installInlineHook) return 1;
    g_host = host;
    g_exe = host->exeBase;
    g_exe_size = host->exeSize;
    if (!validate_offsets_against_exe()) {
        host->log("%sWRSR 1.2.0.9 target validation failed; no game memory will be patched", LOG_PREFIX);
        return 1;
    }
    g_ready = 1;
    host->log("%svalidated for WRSR 1.2.0.9", LOG_PREFIX);
    return 0;
}

__declspec(dllexport) int TsmPluginStart(void) {
    int ok;
    void* factory_snap_trampoline = (void*)0;
    void* factory_action_trampoline = (void*)0;
    void* road_action_trampoline = (void*)0;
    void* ped_action_trampoline = (void*)0;
    void* spatial_trampoline = (void*)0;
    if (!g_ready || !g_host) return 1;

    ok = g_host->installInlineHook(g_exe + RVA_FACTORY_SNAP, (void*)&factory_snap_hook, &factory_snap_trampoline,
                                   g_factory_snap_expected, g_factory_snap_stolen,
                                   "Factory Connections Enhanced: factory snap");
    if (!ok || !factory_snap_trampoline) {
        g_host->log("%sfactory snap hook failed; staged factory routing unavailable", LOG_PREFIX);
        return 1;
    }
    g_next_factory_snap = (FactorySnapFn)factory_snap_trampoline;

    ok = g_host->installInlineHook(g_exe + RVA_FACTORY_ACTION, (void*)&factory_action_hook, &factory_action_trampoline,
                                   g_factory_action_expected, g_factory_action_stolen,
                                   "Factory Connections Enhanced: factory action");
    if (!ok || !factory_action_trampoline) {
        g_host->log("%sfactory action hook failed; staged factory routing unavailable", LOG_PREFIX);
        return 1;
    }
    g_next_factory_action = (ConstructionActionFn)factory_action_trampoline;

    ok = g_host->installInlineHook(g_exe + RVA_ROAD_ACTION, (void*)&road_action_hook, &road_action_trampoline,
                                   g_road_action_expected, g_road_action_stolen,
                                   "Factory Connections Enhanced: road action");
    if (!ok || !road_action_trampoline) {
        g_host->log("%sroad action scope hook failed; road/factory crossing unavailable", LOG_PREFIX);
        return 1;
    }
    g_next_road_action = (ConstructionActionFn)road_action_trampoline;

    ok = g_host->installInlineHook(g_exe + RVA_PED_ACTION, (void*)&pedestrian_action_hook, &ped_action_trampoline,
                                   g_ped_action_expected, g_ped_action_stolen,
                                   "Factory Connections Enhanced: pedestrian action");
    if (!ok || !ped_action_trampoline) {
        g_host->log("%spedestrian action scope hook failed; pedestrian/factory crossing unavailable", LOG_PREFIX);
        return 1;
    }
    g_next_ped_action = (ConstructionActionFn)ped_action_trampoline;

    ok = g_host->installInlineHook(g_exe + RVA_SPATIAL_QUERY, (void*)&spatial_query_hook, &spatial_trampoline,
                                   g_spatial_expected, g_spatial_stolen,
                                   "Factory Connections Enhanced: crossing query");
    if (!ok || !spatial_trampoline) {
        g_host->log("%sspatial query hook failed; factory/road/ped crossing unavailable", LOG_PREFIX);
        return 1;
    }
    g_next_spatial_query = (SpatialQueryFn)spatial_trampoline;

    g_host->log("%sactive", LOG_PREFIX);
    return 0;
}

BOOL WINAPI DllMain(HMODULE module, u32 reason, LPVOID reserved) {
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(module);
    return 1;
}
