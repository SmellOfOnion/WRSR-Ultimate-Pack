#!/usr/bin/env python3
"""Generate a minimal Windows .res file containing VERSIONINFO for the release DLL.

This avoids requiring the Windows SDK resource compiler when building with clang-cl/lld-link.
The resulting .res is accepted directly by lld-link.
"""
from __future__ import annotations
import struct
import sys
from pathlib import Path

VERSION = (1, 0, 1, 0)
LANG = 0x0409
CODEPAGE = 0x04B0

STRINGS = {
    "CompanyName": "Ultimate Universe",
    "FileDescription": "Pedestrian Lamp Direction",
    "FileVersion": "1.0.1.0",
    "InternalName": "PedestrianLampDirection",
    "LegalCopyright": "Copyright (C) 2026 Ultimate Universe",
    "OriginalFilename": "PedestrianLampDirection.dll",
    "ProductName": "Pedestrian Lamp Direction",
    "ProductVersion": "1.0.1.0",
}

def w(s: str) -> bytes:
    return s.encode("utf-16le") + b"\0\0"

def pad4(b: bytes) -> bytes:
    return b + b"\0" * ((-len(b)) & 3)

def block(key: str, value: bytes, value_length: int, value_type: int, children: bytes = b"") -> bytes:
    body = struct.pack("<HHH", 0, value_length, value_type) + w(key)
    body = pad4(body)
    body += value
    if children:
        body = pad4(body)
        body += children
    body = struct.pack("<H", len(body)) + body[2:]
    return body

def string_block(key: str, value: str) -> bytes:
    vb = w(value)
    return block(key, vb, len(value) + 1, 1)

def make_version_info() -> bytes:
    string_children = b"".join(string_block(k, v) for k, v in STRINGS.items())
    string_table = block(f"{LANG:04X}{CODEPAGE:04X}", b"", 0, 1, string_children)
    string_file_info = block("StringFileInfo", b"", 0, 1, string_table)

    translation = struct.pack("<HH", LANG, CODEPAGE)
    var = block("Translation", translation, len(translation), 0)
    var_file_info = block("VarFileInfo", b"", 0, 1, var)

    major, minor, patch, build = VERSION
    fixed = struct.pack(
        "<13I",
        0xFEEF04BD,            # dwSignature
        0x00010000,            # dwStrucVersion
        (major << 16) | minor,  # dwFileVersionMS
        (patch << 16) | build,  # dwFileVersionLS
        (major << 16) | minor,  # dwProductVersionMS
        (patch << 16) | build,  # dwProductVersionLS
        0x0000003F,            # dwFileFlagsMask
        0x00000000,            # dwFileFlags
        0x00040004,            # VOS_NT_WINDOWS32
        0x00000002,            # VFT_DLL
        0x00000000,            # dwFileSubtype
        0x00000000,            # dwFileDateMS
        0x00000000,            # dwFileDateLS
    )
    return block("VS_VERSION_INFO", fixed, len(fixed), 0, string_file_info + var_file_info)

def ordinal(i: int) -> bytes:
    return struct.pack("<HH", 0xFFFF, i)

def make_res(data: bytes) -> bytes:
    # Empty leading resource header required by the .res format.
    null_header = (
        struct.pack("<II", 0, 32) +
        ordinal(0) + ordinal(0) +
        struct.pack("<IHHII", 0, 0, 0, 0, 0)
    )
    assert len(null_header) == 32

    # RT_VERSION (16), resource id 1, English (US).
    tail = struct.pack("<IHHII", 0, 0x0030, LANG, 0, 0)
    header_payload = ordinal(16) + ordinal(1)
    header_size = 8 + len(header_payload) + len(tail)
    assert header_size == 32
    entry = struct.pack("<II", len(data), header_size) + header_payload + tail
    entry = pad4(entry) + data
    entry = pad4(entry)
    return null_header + entry

def main() -> int:
    out = Path(sys.argv[1] if len(sys.argv) > 1 else "PedestrianLampDirection.res")
    out.write_bytes(make_res(make_version_info()))
    print(out)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
