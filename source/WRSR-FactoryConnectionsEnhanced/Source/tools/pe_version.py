#!/usr/bin/env python3
from __future__ import annotations

import argparse
import struct
from pathlib import Path

RT_VERSION = 16
LANG_EN_US = 0x0409
CODEPAGE_UNICODE = 1200
SCN_CNT_INITIALIZED_DATA = 0x00000040
SCN_MEM_READ = 0x40000000


def align(value: int, boundary: int) -> int:
    return (value + boundary - 1) & ~(boundary - 1)


def utf16z(text: str) -> bytes:
    return text.encode("utf-16le") + b"\0\0"


def version_tuple(text: str) -> tuple[int, int, int, int]:
    parts = text.split(".")
    if not 1 <= len(parts) <= 4:
        raise ValueError("version must have one to four numeric components")
    values = [int(part) for part in parts]
    if any(value < 0 or value > 0xFFFF for value in values):
        raise ValueError("version components must fit in uint16")
    return tuple(values + [0] * (4 - len(values)))


def block(key: str, value: bytes, value_len: int, value_type: int, children=()) -> bytes:
    out = bytearray(6)
    out += utf16z(key)
    while len(out) % 4:
        out.append(0)
    out += value
    while len(out) % 4:
        out.append(0)
    for child in children:
        out += child
    struct.pack_into("<HHH", out, 0, len(out), value_len, value_type)
    return bytes(out)


def string_block(name: str, value: str) -> bytes:
    encoded = utf16z(value)
    return block(name, encoded, len(encoded) // 2, 1)


def version_info(args) -> bytes:
    major, minor, patch, build = version_tuple(args.version)
    ms = (major << 16) | minor
    ls = (patch << 16) | build
    fixed = struct.pack(
        "<13I",
        0xFEEF04BD, 0x00010000,
        ms, ls, ms, ls,
        0x3F, 0,
        0x00040004,
        0x00000002,
        0, 0, 0,
    )
    values = [
        ("CompanyName", args.company_name),
        ("FileDescription", args.file_description),
        ("FileVersion", args.version),
        ("InternalName", Path(args.original_filename).stem),
        ("LegalCopyright", args.copyright),
        ("OriginalFilename", args.original_filename),
        ("ProductName", args.product_name),
        ("ProductVersion", args.version),
    ]
    if args.comments:
        values.append(("Comments", args.comments))
    table = block("040904B0", b"", 0, 1, [string_block(k, v) for k, v in values])
    strings = block("StringFileInfo", b"", 0, 1, [table])
    translation = block("Translation", struct.pack("<HH", LANG_EN_US, CODEPAGE_UNICODE), 4, 0)
    variables = block("VarFileInfo", b"", 0, 1, [translation])
    return block("VS_VERSION_INFO", fixed, len(fixed), 0, [strings, variables])


def resource_section(section_rva: int, payload: bytes) -> bytes:
    out = bytearray()

    def reserve(size: int, boundary: int = 4) -> int:
        while len(out) % boundary:
            out.append(0)
        offset = len(out)
        out.extend(b"\0" * size)
        return offset

    def directory(offset: int, entries: int) -> None:
        struct.pack_into("<IIHHHH", out, offset, 0, 0, 0, 0, 0, entries)

    root = reserve(24)
    type_dir = reserve(24)
    lang_dir = reserve(24)
    data_entry = reserve(16)
    payload_offset = reserve(len(payload))
    out[payload_offset:payload_offset + len(payload)] = payload

    directory(root, 1)
    directory(type_dir, 1)
    directory(lang_dir, 1)
    struct.pack_into("<II", out, root + 16, RT_VERSION, 0x80000000 | type_dir)
    struct.pack_into("<II", out, type_dir + 16, 1, 0x80000000 | lang_dir)
    struct.pack_into("<II", out, lang_dir + 16, LANG_EN_US, data_entry)
    struct.pack_into(
        "<IIII", out, data_entry,
        section_rva + payload_offset, len(payload), CODEPAGE_UNICODE, 0,
    )
    return bytes(out)


def inject(path: Path, payload: bytes) -> None:
    data = bytearray(path.read_bytes())
    if len(data) < 0x200 or data[:2] != b"MZ":
        raise ValueError("not a PE file")
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe:pe + 4] != b"PE\0\0":
        raise ValueError("invalid PE signature")
    section_count = struct.unpack_from("<H", data, pe + 6)[0]
    optional_size = struct.unpack_from("<H", data, pe + 20)[0]
    optional = pe + 24
    if struct.unpack_from("<H", data, optional)[0] != 0x20B:
        raise ValueError("expected PE32+")

    section_alignment = struct.unpack_from("<I", data, optional + 32)[0]
    file_alignment = struct.unpack_from("<I", data, optional + 36)[0]
    size_image = struct.unpack_from("<I", data, optional + 56)[0]
    size_headers = struct.unpack_from("<I", data, optional + 60)[0]
    resource_directory = optional + 112 + 2 * 8
    if struct.unpack_from("<II", data, resource_directory) != (0, 0):
        raise ValueError("PE already contains resources")

    section_table = optional + optional_size
    new_header = section_table + section_count * 40
    if new_header + 40 > size_headers:
        raise ValueError("no room for another PE section header")

    max_raw_end = 0
    for index in range(section_count):
        offset = section_table + index * 40
        raw_size, raw_offset = struct.unpack_from("<II", data, offset + 16)
        max_raw_end = max(max_raw_end, raw_offset + raw_size)
    if max_raw_end != len(data):
        raise ValueError("PE overlay prevents safe resource insertion")

    section_rva = align(size_image, section_alignment)
    resource = resource_section(section_rva, payload)
    raw_offset = align(len(data), file_alignment)
    raw_size = align(len(resource), file_alignment)
    data.extend(b"\0" * (raw_offset - len(data)))
    data.extend(resource)
    data.extend(b"\0" * (raw_size - len(resource)))

    data[new_header:new_header + 8] = b".rsrc\0\0\0"
    struct.pack_into(
        "<IIIIIIHHI", data, new_header + 8,
        len(resource), section_rva, raw_size, raw_offset,
        0, 0, 0, 0, SCN_CNT_INITIALIZED_DATA | SCN_MEM_READ,
    )
    struct.pack_into("<H", data, pe + 6, section_count + 1)
    struct.pack_into("<II", data, resource_directory, section_rva, len(resource))
    struct.pack_into("<I", data, optional + 56, align(section_rva + len(resource), section_alignment))
    initialized = struct.unpack_from("<I", data, optional + 8)[0]
    struct.pack_into("<I", data, optional + 8, initialized + raw_size)
    path.write_bytes(data)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("image", type=Path)
    parser.add_argument("--version", required=True)
    parser.add_argument("--file-description", required=True)
    parser.add_argument("--original-filename", required=True)
    parser.add_argument("--product-name", required=True)
    parser.add_argument("--company-name", required=True)
    parser.add_argument("--copyright", required=True)
    parser.add_argument("--comments", default="")
    args = parser.parse_args()
    inject(args.image, version_info(args))


if __name__ == "__main__":
    main()
