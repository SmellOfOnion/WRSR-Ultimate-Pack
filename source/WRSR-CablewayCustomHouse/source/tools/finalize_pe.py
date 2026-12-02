from __future__ import annotations

import struct
import sys
from pathlib import Path


def pe_checksum(data: bytes, field_offset: int) -> int:
    total = 0
    dwords = len(data) // 4
    for index in range(dwords):
        if index == field_offset // 4:
            continue
        total += struct.unpack_from("<I", data, index * 4)[0]
        total = (total & 0xFFFFFFFF) + (total >> 32)
    if len(data) & 3:
        tail = data[dwords * 4 :] + bytes(4 - (len(data) & 3))
        total += int.from_bytes(tail, "little")
        total = (total & 0xFFFFFFFF) + (total >> 32)
    total = (total & 0xFFFF) + (total >> 16)
    total += total >> 16
    return (total & 0xFFFF) + len(data)


def main() -> None:
    path = Path(sys.argv[1])
    data = bytearray(path.read_bytes())
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe : pe + 4] != b"PE\0\0":
        raise SystemExit("not a PE file")

    sections = struct.unpack_from("<H", data, pe + 6)[0]
    optional_size = struct.unpack_from("<H", data, pe + 20)[0]
    optional = pe + 24
    table = optional + optional_size

    # LLVM-MinGW emits a deterministic .buildid/CodeView record even without
    # debug symbols. The runtime does not need it. Remove its section mapping
    # and clear IMAGE_DIRECTORY_ENTRY_DEBUG while preserving every later RVA
    # and raw offset.
    buildid = None
    buildid_raw_size = 0
    for index in range(sections):
        header = table + index * 40
        if data[header : header + 8].rstrip(b"\0") == b".buildid":
            buildid = index
            buildid_raw_size = struct.unpack_from("<I", data, header + 16)[0]
            break
    if buildid is not None:
        header = table + buildid * 40
        final_header = table + sections * 40
        data[header : final_header - 40] = data[header + 40 : final_header]
        data[final_header - 40 : final_header] = bytes(40)
        struct.pack_into("<H", data, pe + 6, sections - 1)
        initialized = struct.unpack_from("<I", data, optional + 8)[0]
        if initialized >= buildid_raw_size:
            struct.pack_into("<I", data, optional + 8, initialized - buildid_raw_size)

    debug_directory = optional + 112 + 6 * 8
    struct.pack_into("<II", data, debug_directory, 0, 0)
    struct.pack_into("<I", data, pe + 8, 0)

    checksum_field = optional + 64
    struct.pack_into("<I", data, checksum_field, 0)
    struct.pack_into("<I", data, checksum_field, pe_checksum(data, checksum_field))
    path.write_bytes(data)


if __name__ == "__main__":
    main()
