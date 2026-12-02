# Building the plugin

`CablewayCustomsHouse.dll` is a native 64-bit Windows TesmioLoader plugin. The
release source has one implementation of the hook, import selector, export
transaction and import transaction. It builds directly from the files in
`source/src/`.

## Requirements

- LLVM-MinGW with Clang 17 or newer (UCRT or MSVCRT build).
- Python 3.10 or newer.
- A 64-bit Windows or Linux host supported by LLVM-MinGW.

Prebuilt LLVM-MinGW toolchains are published at:

https://github.com/mstorsjo/llvm-mingw/releases

## Windows

Set `LLVM_MINGW` to the extracted toolchain directory and run:

```powershell
cd source
.\build.ps1
```

## Linux

Set `LLVM_MINGW` to the extracted toolchain directory and run:

```bash
cd source
chmod +x build.sh
./build.sh
```

The output is written to `source/build/plugins/`. Both scripts compile the
resource metadata, link a static-runtime x86-64 DLL, strip nonessential
symbols, set a nonzero PE checksum and run the static verifier.

The published v1.0.0 package was source-compiled with LLVM-MinGW 20260616
(Clang 22.1.8) as a reproducibility check. The runtime DLL in `mod/plugins/`
is the in-game-validated release binary.
