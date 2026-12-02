# Source and reproducible release

This directory contains only the inputs and tools required to reproduce and
audit the published Temporary Railway Track v1.1.1 DLL for WRSR 1.1.1.9 and
TesmioLoader API 4.

The complete original high-level implementation was not available. The
hash-locked `Input/temporary_track_core.dll` is therefore the audited core
input. `build_release.py` applies the documented production transformations,
assembles the adaptive hook proxy, adds conventional PE sections and unwind
records, recalculates the checksum and produces the exact public DLL. It will
reject any different input image.

## Files

- `Input/temporary_track_core.dll` — audited, version-1.1.1 core image required
  by the deterministic builder.
- `build_release.py` — production builder and fixed-RVA validation.
- `adaptive_hook_proxy.s` — plugin-private API-4 copy, adaptive `HookCode`
  resolver and direct-call validator.
- `adaptive_hook_proxy.ld` — fixed-RVA section layout for the proxy.
- `verify_release.py` — hash, PE, API, version, security, section, checksum,
  hook-patch, large-registry and unwind verification.
- `test_adaptive_hook_model.py` — platform-independent classification and
  refusal-policy tests.
- `test_adaptive_hook_abi.c` — native harness for the Windows-x64 calling
  convention used by the assembly proxy.
- `HOOKS_WRSR_1_1_1_9.md` — supported executable target map.

## Requirements

- Python 3.10 or newer.
- An x86-64 GNU toolchain providing `gcc`, `ld`, `objcopy` and `nm`.
- `gcc` is also required to compile the optional native ABI harness.

No WRSR executable, proprietary game DLL or decompiled game archive is needed
to run the public build.

## Build and verify

From the repository root:

```text
python Source/build_release.py
python Source/verify_release.py
python Source/test_adaptive_hook_model.py
```

The builder writes `build/temporary_track.dll`. The expected hashes are:

```text
Source/Input/temporary_track_core.dll
931ce137f0fecb5113c8bd51581dbce56828d85251abead9753e49193aed540d

build/temporary_track.dll
3079face53a2e41e471386054797d3da0ef21151e83d544e9eb146d8971a2dbd
```

To run the native ABI harness on x86-64 Linux or WSL:

```text
gcc -O2 -Wall -Wextra -no-pie \
  Source/test_adaptive_hook_abi.c Source/adaptive_hook_proxy.s \
  -o build/test_adaptive_hook_abi
./build/test_adaptive_hook_abi
```

The published `ModFiles/plugins/temporary_track.dll` must be byte-identical to
the builder output. `verify_release.py` rejects any output with a different
SHA-256 or production structure.
