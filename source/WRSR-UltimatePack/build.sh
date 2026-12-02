#!/usr/bin/env bash
# Build UltimatePack.dll (clang-cl + lld-link + llvm-rc). Run from a path WITHOUT spaces or pass OUT.
set -euo pipefail
export MSYS_NO_PATHCONV=1
HERE=$(cd "$(dirname "$0")" && pwd -W)
OUT=${1:-"$HERE/out"}
LLVM=${LLVM:-"S:/Claude/5 WRSR Ultimate/narzedzia/llvm/bin"}
mkdir -p "$OUT"
cat > "$OUT/kernel32.def" <<'DEF'
LIBRARY KERNEL32.dll
EXPORTS
    LoadLibraryA
    GetProcAddress
    FreeLibrary
    GetModuleHandleA
    FindResourceA
    LoadResource
    LockResource
    SizeofResource
    CreateFileA
    WriteFile
    CloseHandle
    GetFileSize
    CreateDirectoryA
    DisableThreadLibraryCalls
    GetModuleHandleExA
DEF
"$LLVM/lld-link.exe" /dll /noentry /machine:x64 /def:"$OUT/kernel32.def" /out:"$OUT/KERNEL32.dll" /implib:"$OUT/kernel32.lib"
python "$HERE/make_rc.py" "$OUT/UltimatePack.rc"
"$LLVM/llvm-rc.exe" /FO "$OUT/UltimatePack.res" "$OUT/UltimatePack.rc"
"$LLVM/clang-cl.exe" --target=x86_64-pc-windows-msvc /nologo /c /O2 /GS- /GR- /EHs-c- /Zl /Brepro /Fo"$OUT/UltimatePack.obj" "$HERE/UltimatePack.cpp"
"$LLVM/lld-link.exe" /dll /machine:x64 /entry:DllMain /out:"$OUT/UltimatePack.dll" /nodefaultlib /dynamicbase /highentropyva /nxcompat /release /opt:ref "$OUT/UltimatePack.obj" "$OUT/UltimatePack.res" "$OUT/kernel32.lib"
ls -l "$OUT/UltimatePack.dll"
