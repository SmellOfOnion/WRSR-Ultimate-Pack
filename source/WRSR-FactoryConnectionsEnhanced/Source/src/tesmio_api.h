#pragma once

struct TsmPluginInfo {
    const char* name;
    const char* version;
};

struct TsmHost {
    unsigned int apiVersion;
    unsigned int structSize;
    void* exeModule;
    unsigned char* exeBase;
    unsigned long long exeSize;
    void* engineModule;
    const char* baseDir;
    const char* pluginDir;
    void (*log)(const char* fmt, ...);
    void** (*findIatSlot)(void* module, const char* dll, const char* fn);
    int (*patchIat)(void* module, const char* dll, const char* fn, void* detour, void** original, const char* label);
    int (*installInlineHook)(void* target, void* detour, void** trampoline,
                             const unsigned char* expect, unsigned long long stolen,
                             const char* label);
    unsigned char* (*allocNear)(unsigned char* anchor, unsigned long long size);
    int (*readablePtr)(const void* p, unsigned long long n);
    long (*faultFilter)(const char* what, void* exceptionPointers);
    int (*configInt)(const char* iniName, const char* section, const char* key, int fallback);
    int (*configString)(const char* iniName, const char* section, const char* key,
                        char* out, int outSize, const char* fallback);
    int (*provide)(const char* service, unsigned int version, const void* iface);
    const void* (*consume)(const char* service, unsigned int version);
};
