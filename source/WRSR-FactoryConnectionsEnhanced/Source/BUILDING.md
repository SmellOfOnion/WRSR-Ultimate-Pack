# Building

Factory Connections Enhanced 1.0.0 builds as a native x64 Windows DLL.

## Requirements

- Bash on Linux or WSL.
- LLVM 17 or later with `clang-cl` and `lld-link` in `PATH`.
- Python 3.10 or later.

The release build does not require Windows SDK headers or libraries. The required `KERNEL32.dll` import library is generated from `src/kernel32.def` during the build.

## Build

From this directory:

```bash
./build.sh
```

The script performs a clean deterministic build and writes:

```text
runtime/plugins/FactoryConnectionsEnhanced.dll
runtime/plugins/FactoryConnectionsEnhanced.rml.json
```

It also validates the release PE structure and writes verification output under `build/`. The two files under `runtime/plugins/` are the files published under the repository's `ModFiles/plugins/` directory.

The published 1.0.0 DLL has SHA-256:

```text
6d9d32651eb5f83ca73e790dafbb165889e7712c694acb265f2b8d46b83c7c76
```

The version is read from `VERSION`. PE timestamps are zeroed and the release build is deterministic for the supplied source and build process.
