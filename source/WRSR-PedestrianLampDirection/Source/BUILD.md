# Building Pedestrian Lamp Direction

## Target

- Workers & Resources: Soviet Republic v1.1.1.13
- Native Windows x64 DLL
- Tesmio API 4 lifecycle, hosted by Republic Mod Loader

## Toolchain

The maintained release build uses:

- `clang-cl`
- `lld-link`
- Python 3

The plugin is freestanding and does not depend on the Microsoft C/C++ runtime. The only normal PE import is `KERNEL32.dll!DisableThreadLibraryCalls`.

`version.rc` documents the Windows version resource in ordinary RC syntax. `make_version_res.py` generates an equivalent `.res` file directly so the build does not require the Windows SDK resource compiler.

## Build

From `Source/`:

```bash
./build.sh
```

or choose an output directory:

```bash
./build.sh /path/to/output
```

The resulting DLL is:

```text
out/PedestrianLampDirection.dll
```

Copy it to:

```text
ModFiles/plugins/PedestrianLampDirection.dll
```

## Verify

Run:

```bash
python3 verify_release.py ../ModFiles/plugins/PedestrianLampDirection.dll
```

The verifier checks the release PE requirements used by this project, including architecture, expected imports/exports, ASLR/high-entropy VA, DEP/NX, unwind metadata, base relocations, PE checksum, VERSIONINFO, CLR/debug/PDB absence, and writable+executable sections.

## Reproducibility notes

The source tree contains no compiler intermediates or PDB files. `build.sh` creates its import library, object file and generated resource only inside the selected output directory.

The script uses the v1.0.1 release PE timestamp (`1788202800`, 2026-08-31 19:00:00 UTC) by default so a rebuild with the same clang/lld toolchain is byte-reproducible. Override `RELEASE_TIMESTAMP` only when deliberately producing a later development build.
