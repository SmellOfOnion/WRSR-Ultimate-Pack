/*
 * Native Linux harness for the Windows-x64 ABI used by adaptive_hook_proxy.s.
 * GCC's ms_abi attribute supplies the same register/stack argument layout as
 * TesmioLoader.  No Windows API is needed: loader services are small stubs.
 */

#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>

#if !defined(__x86_64__)
#error This harness requires x86-64.
#endif

#define MSABI __attribute__((ms_abi))

typedef int (MSABI *hook_code_fn)(
    void *, void *, void **, const void *, size_t, const char *);
typedef int (MSABI *readable_fn)(const void *, size_t);

extern int MSABI adaptive_hook(
    void *, void *, void **, const void *, size_t, const char *);
extern uint64_t original_api;
extern uint64_t original_hook_code;
extern unsigned char resolver_announced;

uint64_t plugin_api_global;

static unsigned char *arena;
static size_t arena_size;
static int host_calls;
static int host_force_fail;
static const void *host_expected;
static void **host_original_slot;
static void *host_trampoline = (void *)(uintptr_t)0x0000000022220000ULL;

static int MSABI readable_stub(const void *pointer, size_t length) {
    uintptr_t start = (uintptr_t)pointer;
    uintptr_t end = start + length;
    uintptr_t low = (uintptr_t)arena;
    uintptr_t high = low + arena_size;
    return end >= start && start >= low && end <= high;
}

static int MSABI hook_code_stub(
    void *target,
    void *detour,
    void **original,
    const void *expected,
    size_t length,
    const char *name) {
    (void)detour;
    (void)name;
    ++host_calls;
    host_expected = expected;
    host_original_slot = original;
    if (memcmp(target, expected, length) != 0) {
        return 0;
    }
    if (host_force_fail) {
        return 0;
    }
    if (original != NULL) {
        *original = host_trampoline;
    }
    return 1;
}

static void put_u32(unsigned char *at, int32_t value) {
    memcpy(at, &value, sizeof(value));
}

static void put_u64(unsigned char *at, uint64_t value) {
    memcpy(at, &value, sizeof(value));
}

static void reset_host(void) {
    host_calls = 0;
    host_force_fail = 0;
    host_expected = NULL;
    host_original_slot = NULL;
}

int main(void) {
    arena_size = 0x8000;
    arena = mmap(
        NULL,
        arena_size,
        PROT_READ | PROT_WRITE,
        MAP_PRIVATE | MAP_ANONYMOUS,
        -1,
        0);
    assert(arena != MAP_FAILED);

    uint64_t api[16] = {0};
    api[0x60 / 8] = (uint64_t)(uintptr_t)(readable_fn)readable_stub;
    original_api = (uint64_t)(uintptr_t)api;
    original_hook_code = (uint64_t)(uintptr_t)(hook_code_fn)hook_code_stub;
    resolver_announced = 1; /* keep the harness independent of vararg logging */

    unsigned char native[20] = {
        0x40, 0x57, 0x48, 0x83, 0xec, 0x30, 0x48, 0xc7, 0x44, 0x24,
        0x20, 0xfe, 0xff, 0xff, 0xff, 0x48, 0x89, 0x5c, 0x24, 0x50,
    };
    unsigned char *target = arena + 0x2000;
    void *detour = arena + 0x7000;
    void *prior = arena + 0x5000;
    void *original = NULL;

    memcpy(target, native, sizeof(native));
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "native") == 1);
    assert(host_calls == 1 && host_expected == native);
    assert(host_original_slot == &original);
    assert(original == host_trampoline);

    memset(target, 0x90, sizeof(native));
    target[0] = 0xff;
    target[1] = 0x25;
    put_u32(target + 2, 0);
    put_u64(target + 6, (uint64_t)(uintptr_t)prior);
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "ff25") == 1);
    assert(host_calls == 1 && host_expected == target);
    assert(host_original_slot == &original);
    assert(original == host_trampoline); /* copy-safe trampoline retained */

    memset(target, 0x90, sizeof(native));
    target[0] = 0xe9;
    put_u32(target + 1, (int32_t)((unsigned char *)prior - (target + 5)));
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "e9-forward") == 1);
    assert(host_calls == 1 && host_expected == target);
    assert(host_original_slot != &original); /* unsafe trampoline is private */
    assert(original == prior); /* relocated E9 trampoline was deliberately replaced */

    /* A failed host install clears the prebound caller output and reports no success. */
    original = (void *)(uintptr_t)0x33330000;
    reset_host();
    host_force_fail = 1;
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "e9-host-fail") == 0);
    assert(host_calls == 1 && host_original_slot != &original);
    assert(original == NULL);

    target = arena + 0x5000;
    prior = arena + 0x1000;
    memset(target, 0x90, sizeof(native));
    target[0] = 0xe9;
    put_u32(target + 1, (int32_t)((unsigned char *)prior - (target + 5)));
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "e9-backward") == 1);
    assert(host_original_slot != &original);
    assert(original == prior);

    target = arena + 0x2000;
    prior = arena + 0x6000;
    unsigned char *slot = arena + 0x3000;
    put_u64(slot, (uint64_t)(uintptr_t)prior);
    memset(target, 0x90, sizeof(native));
    target[0] = 0xff;
    target[1] = 0x25;
    put_u32(target + 2, (int32_t)(slot - (target + 6)));
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "ff25-slot") == 1);
    assert(host_original_slot != &original);
    assert(original == prior);

    memset(target, 0x90, sizeof(native));
    target[0] = 0x49;
    target[1] = 0xbb;
    put_u64(target + 2, (uint64_t)(uintptr_t)prior);
    target[10] = 0x41;
    target[11] = 0xff;
    target[12] = 0xe3;
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "r11") == 1);
    assert(original == host_trampoline);

    memset(target, 0xcc, sizeof(native));
    original = NULL;
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "unknown") == 0);
    assert(host_calls == 0 && original == NULL);

    memset(target, 0x90, sizeof(native));
    target[0] = 0xff;
    target[1] = 0x25;
    put_u32(target + 2, 0);
    put_u64(target + 6, (uint64_t)(uintptr_t)detour);
    reset_host();
    assert(adaptive_hook(
               target, detour, &original, native, sizeof(native), "self") == 0);
    assert(host_calls == 0);

    munmap(arena, arena_size);
    puts("adaptive hook ABI harness: 9 Windows-x64 call/chain/refusal cases passed");
    return 0;
}
