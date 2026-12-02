#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
BUILD="$ROOT/build"
RUNTIME="$ROOT/runtime/plugins"
VERSION="$(tr -d '\r\n' < "$ROOT/VERSION")"
DLL="FactoryConnectionsEnhanced.dll"
MANIFEST="FactoryConnectionsEnhanced.rml.json"

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([.][0-9]+)?$ ]]; then
  echo "Invalid VERSION: $VERSION" >&2
  exit 1
fi

CFLAGS=(
  --target=x86_64-pc-windows-msvc
  /nologo /c /O2 /GS- /GR- /EHs-c- /Zl /W4 /WX
  /clang:-Wunused-function
  /clang:-Wunused-variable
  /clang:-Wunreachable-code
  /clang:-Wshadow
  /clang:-Wdouble-promotion
  "/DFCE_VERSION_STRING=\"$VERSION\""
)
LDFLAGS=(
  /dll /entry:DllMain /machine:x64 /subsystem:windows
  /dynamicbase /highentropyva /nxcompat /timestamp:0
)

rm -rf "$BUILD" "$ROOT/runtime"
mkdir -p "$BUILD" "$RUNTIME"

lld-link /dll /noentry /timestamp:0 \
  /def:"$ROOT/src/kernel32.def" \
  /out:"$BUILD/kernel32_stub.dll" /implib:"$BUILD/kernel32.lib" /machine:x64

clang-cl "${CFLAGS[@]}" \
  "$ROOT/src/factory_connections_enhanced.c" \
  /Fo"$BUILD/factory_connections_enhanced.obj"

lld-link "${LDFLAGS[@]}" \
  /out:"$BUILD/$DLL" \
  "$BUILD/factory_connections_enhanced.obj" "$BUILD/kernel32.lib"

python3 "$ROOT/tools/pe_version.py" "$BUILD/$DLL" \
  --version "$VERSION" \
  --file-description "Factory Connections Enhanced $VERSION" \
  --original-filename "$DLL" \
  --product-name 'Factory Connections Enhanced' \
  --company-name 'Ultimate-Universe' \
  --copyright 'Copyright (C) 2026 Ultimate-Universe' \
  --comments 'Workers & Resources: Soviet Republic 1.2.0.9 / Republic Mod Loader'

python3 "$ROOT/tools/pe_finalize.py" --timestamp 0 "$BUILD/$DLL"
python3 "$ROOT/tools/verify_pe.py" "$BUILD/$DLL" "$BUILD/PE_VERIFICATION.txt" "$VERSION"

cat > "$RUNTIME/$MANIFEST" <<JSON
{
  "schemaVersion": 1,
  "id": "ultimate-universe.factory-connections-enhanced",
  "name": "Factory Connections Enhanced",
  "version": "$VERSION",
  "author": "Ultimate-Universe",
  "description": "Freeform factory connections with unrestricted staged length and road and pedestrian crossing support.",
  "dll": "$DLL",
  "loaderApi": {"min": 1, "max": 1},
  "supportedGameVersions": ["1.2.0.9"],
  "requiredSymbols": [],
  "optionalSymbols": [],
  "dependencies": [],
  "conflicts": [],
  "loadBefore": [],
  "loadAfter": [],
  "defaultPriority": 1010,
  "enabledByDefault": true
}
JSON

cp "$BUILD/$DLL" "$RUNTIME/$DLL"
sha256sum "$BUILD/$DLL" | tee "$BUILD/BINARY_SHA256.txt"
