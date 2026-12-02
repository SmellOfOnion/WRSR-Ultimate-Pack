#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
toolchain_bin="${LLVM_MINGW:-}"
if [[ -n "$toolchain_bin" && -d "$toolchain_bin/bin" ]]; then
    toolchain_bin="$toolchain_bin/bin"
fi

compiler="${toolchain_bin:+$toolchain_bin/}x86_64-w64-mingw32-clang++"
windres="${toolchain_bin:+$toolchain_bin/}x86_64-w64-mingw32-windres"
stripper="${toolchain_bin:+$toolchain_bin/}x86_64-w64-mingw32-strip"

command -v "$compiler" >/dev/null
command -v "$windres" >/dev/null
command -v "$stripper" >/dev/null

build_dir="$script_dir/build"
plugin_dir="$build_dir/plugins"
mkdir -p "$plugin_dir"

"$windres" "$script_dir/src/CablewayCustomsHouse.rc" -O coff \
    -o "$build_dir/CablewayCustomsHouse.res"

"$compiler" -std=c++17 -O2 -DNDEBUG -Wall -Wextra -Werror \
    -shared -static -static-libgcc -static-libstdc++ \
    -Wl,--dynamicbase,--high-entropy-va,--nxcompat,--enable-reloc-section \
    -Wl,--no-insert-timestamp \
    -o "$plugin_dir/CablewayCustomsHouse.dll" \
    "$script_dir/src/CablewayCustomsHouse.cpp" \
    "$build_dir/CablewayCustomsHouse.res" \
    "$script_dir/src/CablewayCustomsHouse.def"

"$stripper" --strip-unneeded "$plugin_dir/CablewayCustomsHouse.dll"
python3 "$script_dir/tools/finalize_pe.py" \
    "$plugin_dir/CablewayCustomsHouse.dll"
python3 "$script_dir/tools/verify_pe.py" \
    "$plugin_dir/CablewayCustomsHouse.dll"

cp "$script_dir/../mod/plugins/CablewayCustomsHouse.ini" "$plugin_dir/"
printf 'Built %s\n' "$plugin_dir/CablewayCustomsHouse.dll"
