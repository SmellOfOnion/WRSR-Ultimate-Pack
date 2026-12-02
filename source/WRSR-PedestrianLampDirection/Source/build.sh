#!/usr/bin/env bash
set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
OUT=${1:-"$HERE/out"}
CLANG_CL=${CLANG_CL:-clang-cl}
LLD_LINK=${LLD_LINK:-lld-link}
PYTHON=${PYTHON:-python3}
RELEASE_TIMESTAMP=${RELEASE_TIMESTAMP:-1788202800}

command -v "$CLANG_CL" >/dev/null
command -v "$LLD_LINK" >/dev/null
command -v "$PYTHON" >/dev/null
mkdir -p "$OUT"

cat > "$OUT/kernel32.def" <<'DEF'
LIBRARY KERNEL32.dll
EXPORTS
    DisableThreadLibraryCalls
DEF

"$LLD_LINK" /dll /noentry /machine:x64 /timestamp:"$RELEASE_TIMESTAMP" \
  /def:"$OUT/kernel32.def" /out:"$OUT/KERNEL32.dll" /implib:"$OUT/kernel32.lib"

"$PYTHON" "$HERE/make_version_res.py" "$OUT/PedestrianLampDirection.res"

"$CLANG_CL" --target=x86_64-pc-windows-msvc /nologo /c /O2 /GS- /GR- /EHs-c- /Brepro \
  /Fo"$OUT/PedestrianLampDirection.obj" "$HERE/PedestrianLampDirection.cpp"

"$LLD_LINK" /dll /machine:x64 /entry:DllMain /out:"$OUT/PedestrianLampDirection.dll" \
  /nodefaultlib /dynamicbase /highentropyva /nxcompat /release /timestamp:"$RELEASE_TIMESTAMP" /opt:ref /opt:icf \
  "$OUT/PedestrianLampDirection.obj" "$OUT/PedestrianLampDirection.res" "$OUT/kernel32.lib"
