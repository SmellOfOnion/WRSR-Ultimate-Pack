// Temporary Railway Track v1.1.0
// Readable native railway-upgrade compatibility source record.

extern "C" {
using usize_t = unsigned long long;

struct TsmHostApi4 {
    unsigned apiVersion;
    unsigned structSize;
    void* exeModule;
    unsigned char* exeBase;
    usize_t exeSize;
    void* engineModule;
    const char* baseDir;
    const char* pluginDir;
    void (*log)(const char* format, ...);
    void** (*findIatSlot)(void* module, const char* dll, const char* function);
    int (*patchIat)(void* module, const char* dll, const char* function,
                    void* detour, void** original, const char* label);
    int (*installInlineHook)(void* target, void* detour, void** trampoline,
                             const unsigned char* expected, usize_t stolen,
                             const char* label);
    unsigned char* (*allocNear)(unsigned char* anchor, usize_t size);
    int (*readablePtr)(const void* pointer, usize_t size);
    long (*faultFilter)(const char* operation, void* exceptionPointers);
    int (*configInt)(const char* ini, const char* section, const char* key,
                     int fallback);
    int (*configString)(const char* ini, const char* section, const char* key,
                        char* output, int outputSize, const char* fallback);
    int (*provide)(const char* service, unsigned version, const void* interfaceValue);
    const void* (*consume)(const char* service, unsigned version);
};
}

namespace temporary_track {

constexpr unsigned long long kUpgradeCompatibilityRva = 0x4FA970ull;
constexpr int kRailwayManagerKind = 1;
constexpr int kTemporarySubtype = 3;

using CompatibilityFunction = unsigned long long (*)(
    void* manager, void* path, unsigned targetType, int targetFlag,
    unsigned* outputType, int* outputFlag);

static const TsmHostApi4* g_host = nullptr;
static CompatibilityFunction g_original = nullptr;
static bool g_loggedFirstUpgrade = false;

static const unsigned char kExpectedPrologue[18] = {
    0x48, 0x89, 0x5C, 0x24, 0x10,
    0x48, 0x89, 0x6C, 0x24, 0x18,
    0x56, 0x57, 0x41, 0x56, 0x48, 0x83, 0xEC, 0x30,
};

static unsigned long long CompatibilityDetour(
    void* manager, void* path, unsigned targetType, int targetFlag,
    unsigned* outputType, int* outputFlag) {
    if (!g_original) {
        return 0;
    }

    // Preserve every native result before considering subtype 3.
    const unsigned long long nativeResult =
        g_original(manager, path, targetType, targetFlag, outputType, outputFlag);
    if (static_cast<unsigned char>(nativeResult) != 0 || !manager || !path) {
        return nativeResult;
    }

    auto* managerBytes = static_cast<unsigned char*>(manager);
    auto* pathBytes = static_cast<unsigned char*>(path);
    const int managerKind = *reinterpret_cast<int*>(managerBytes + 0x258);
    const int currentSubtype = *reinterpret_cast<int*>(pathBytes + 0x120);
    if (managerKind != kRailwayManagerKind || currentSubtype != kTemporarySubtype) {
        return nativeResult;
    }

    const bool toWood = targetType == 0 && targetFlag == 0;
    const bool toElectricWood = targetType == 0 && targetFlag == 1;
    const bool toConcrete = targetType == 1;
    const bool toElectricConcrete = targetType == 2;
    if (!(toWood || toElectricWood || toConcrete || toElectricConcrete)) {
        return nativeResult;
    }

    // Ask the game's native validator to judge the geometry and endpoints as
    // wooden rail, then restore the persistent temporary subtype immediately.
    *reinterpret_cast<int*>(pathBytes + 0x120) = 0;
    unsigned long long promotedResult = 0;
    if (toWood) {
        // Wood-to-wood is not a native upgrade. Concrete is used only as the
        // validity gate; successful outputs are changed back to wooden.
        promotedResult = g_original(manager, path, 1u, 0, nullptr, nullptr);
        if (static_cast<unsigned char>(promotedResult) != 0) {
            if (outputType) *outputType = 0;
            if (outputFlag) *outputFlag = 0;
        }
    } else {
        promotedResult =
            g_original(manager, path, targetType, targetFlag, outputType, outputFlag);
    }
    *reinterpret_cast<int*>(pathBytes + 0x120) = kTemporarySubtype;

    if (static_cast<unsigned char>(promotedResult) != 0 && !g_loggedFirstUpgrade &&
        g_host && g_host->log) {
        g_loggedFirstUpgrade = true;
        g_host->log("temporary_track  native upgrade compatibility active for subtype 3");
    }
    return promotedResult;
}

int InstallUpgradeCompatibility(const TsmHostApi4* host, unsigned char* exeBase) {
    g_host = host;
    if (!g_host || g_host->apiVersion != 4 || !exeBase ||
        !g_host->installInlineHook) {
        return 0;
    }

    void* trampoline = nullptr;
    if (!g_host->installInlineHook(
            exeBase + kUpgradeCompatibilityRva,
            reinterpret_cast<void*>(&CompatibilityDetour),
            &trampoline, kExpectedPrologue, sizeof(kExpectedPrologue),
            "temporary track upgrade compatibility")) {
        return 0;
    }
    g_original = reinterpret_cast<CompatibilityFunction>(trampoline);
    return 1;
}

}  // namespace temporary_track
