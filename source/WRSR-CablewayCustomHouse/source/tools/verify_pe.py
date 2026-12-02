from __future__ import annotations

import struct
import sys
from pathlib import Path


REQUIRED_EXPORTS = {
    b"TsmPluginApiVersion",
    b"TsmPluginInit",
    b"TsmPluginStart",
}


def fail(message: str) -> None:
    raise SystemExit(f"verification failed: {message}")


def main() -> None:
    path = Path(sys.argv[1])
    data = path.read_bytes()
    if len(data) < 0x200 or data[:2] != b"MZ":
        fail("missing DOS header")
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe : pe + 4] != b"PE\0\0":
        fail("missing PE header")
    machine, sections = struct.unpack_from("<HH", data, pe + 4)
    if machine != 0x8664:
        fail("not x86-64")
    optional_size = struct.unpack_from("<H", data, pe + 20)[0]
    characteristics = struct.unpack_from("<H", data, pe + 22)[0]
    optional = pe + 24
    if struct.unpack_from("<H", data, optional)[0] != 0x20B:
        fail("not PE32+")
    if not characteristics & 0x2000:
        fail("image is not marked as a DLL")
    dll_characteristics = struct.unpack_from("<H", data, optional + 70)[0]
    for flag, name in ((0x20, "high-entropy VA"), (0x40, "ASLR"), (0x100, "NX")):
        if not dll_characteristics & flag:
            fail(f"missing {name}")
    if struct.unpack_from("<I", data, optional + 64)[0] == 0:
        fail("zero PE checksum")
    debug_rva, debug_size = struct.unpack_from("<II", data, optional + 112 + 6 * 8)
    if debug_rva or debug_size:
        fail("debug directory is present")

    table = optional + optional_size
    for index in range(sections):
        header = table + index * 40
        name = data[header : header + 8].rstrip(b"\0").decode("ascii", "replace")
        flags = struct.unpack_from("<I", data, header + 36)[0]
        if name == ".buildid":
            fail("build identity section is present")
        if flags & 0x20000000 and flags & 0x80000000:
            fail(f"writable/executable section {name}")

    for export in REQUIRED_EXPORTS:
        if export + b"\0" not in data:
            fail(f"missing export {export.decode()}")
    for forbidden in (b"iron\0",):
        if forbidden.lower() in data.lower():
            fail(f"obsolete marker {forbidden!r}")
    if b"1.0.0" not in data:
        fail("missing v1.0.0 identity")
    print(f"verified {path}: PE32+ x86-64 DLL, hardened, v1.0.0")


if __name__ == "__main__":
    main()
