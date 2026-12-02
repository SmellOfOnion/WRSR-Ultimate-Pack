from __future__ import annotations

import hashlib
import struct
import sys
from pathlib import Path

import build_release


EXPECTED_EXPORTS = {
    "TsmPluginApiVersion",
    "TsmPluginInit",
    "TsmPluginStart",
}
EXPECTED_RVAS = (
    0x003AEF10,
    0x003B18C0,
    0x003B45D0,
    0x003B6450,
    0x003B7DE0,
    0x003B8B20,
    0x003B9480,
    0x002F0E90,
    0x004FCA80,
    0x0051D0F0,
    0x00395630,
)
STALE_RVAS = (
    0x003AEF30,
    0x003B18E0,
    0x003B45F0,
    0x003B6470,
    0x003B7E00,
    0x003B8B40,
    0x003B94A0,
    0x002F0E70,
    0x004FCA20,
    0x0051D090,
    0x00395650,
    # 1.1.1.9 addresses (before the 1.1.1.13 port)
    0x003AEFD0,
    0x003B1980,
    0x003B4690,
    0x003B6510,
    0x003B7EA0,
    0x003B8BE0,
    0x003B9540,
    0x002F0F10,
    0x004FCAF0,
    0x0051D160,
    0x003956F0,
)


def cstring(data: bytes, offset: int) -> str:
    end = data.index(0, offset)
    return data[offset:end].decode("ascii")


def directory(layout: build_release.PeLayout, index: int) -> tuple[int, int]:
    return struct.unpack_from("<II", layout.data, layout.optional + 112 + index * 8)


def export_names(data: bytearray, layout: build_release.PeLayout) -> set[str]:
    export_rva, export_size = directory(layout, 0)
    if not export_rva or export_size < 40:
        raise RuntimeError("Missing export directory")
    raw = layout.rva_to_raw(export_rva)
    number_of_names = struct.unpack_from("<I", data, raw + 24)[0]
    names_rva = struct.unpack_from("<I", data, raw + 32)[0]
    names_raw = layout.rva_to_raw(names_rva)
    result = set()
    for index in range(number_of_names):
        name_rva = struct.unpack_from("<I", data, names_raw + index * 4)[0]
        result.add(cstring(data, layout.rva_to_raw(name_rva)))
    return result


def imports(data: bytearray, layout: build_release.PeLayout) -> dict[str, list[str]]:
    import_rva, import_size = directory(layout, 1)
    if not import_rva or import_size < 20:
        raise RuntimeError("Missing import directory")
    descriptor = layout.rva_to_raw(import_rva)
    result: dict[str, list[str]] = {}
    while True:
        original, timestamp, chain, name_rva, first_thunk = struct.unpack_from(
            "<IIIII", data, descriptor
        )
        if not any((original, timestamp, chain, name_rva, first_thunk)):
            break
        dll = cstring(data, layout.rva_to_raw(name_rva))
        thunk_rva = original or first_thunk
        thunk = layout.rva_to_raw(thunk_rva)
        functions = []
        while True:
            value = struct.unpack_from("<Q", data, thunk)[0]
            if not value:
                break
            if value >> 63:
                functions.append(f"ordinal:{value & 0xFFFF}")
            else:
                hint_name = layout.rva_to_raw(value)
                functions.append(cstring(data, hint_name + 2))
            thunk += 8
        result[dll] = functions
        descriptor += 20
    return result


def verify_version_resource(data: bytearray, layout: build_release.PeLayout) -> None:
    resource_rva, resource_size = directory(layout, 2)
    if not resource_rva or resource_size < 88:
        raise RuntimeError("Missing version-resource directory")
    root = layout.rva_to_raw(resource_rva)
    named, ids = struct.unpack_from("<HH", data, root + 12)
    if named != 0 or ids != 1:
        raise RuntimeError("Resource root must contain only RT_VERSION")
    resource_type, type_target = struct.unpack_from("<II", data, root + 16)
    if resource_type != 16 or not (type_target & 0x80000000):
        raise RuntimeError("RT_VERSION resource is malformed")
    if b"<assembly" in data:
        raise RuntimeError("Obsolete application manifest remains embedded")
    resource_bytes = bytes(data[root : root + resource_size])
    if struct.pack("<I", 0xFEEF04BD) not in resource_bytes:
        raise RuntimeError("VS_FIXEDFILEINFO signature is missing")
    for expected in (
        "VS_VERSION_INFO",
        "FileVersion",
        "1.1.0.0",
        "ProductVersion",
        "ParallelUtilities.dll",
        "Ultimate Universe",
    ):
        if expected.encode("utf-16le") not in resource_bytes:
            raise RuntimeError(f"Version resource is missing {expected!r}")


def verify_exception_table(data: bytearray, layout: build_release.PeLayout) -> None:
    exception_rva, exception_size = directory(layout, 3)
    if not exception_rva or exception_size % 12:
        raise RuntimeError("Invalid exception directory")
    raw = layout.rva_to_raw(exception_rva)
    entries = [
        struct.unpack_from("<III", data, raw + offset)
        for offset in range(0, exception_size, 12)
    ]
    if entries != sorted(entries):
        raise RuntimeError("Exception table is not ordered by function RVA")
    _, expected_patch_entries = build_release.make_unwind_info()
    if tuple(entries[-4:]) != expected_patch_entries:
        raise RuntimeError("Patch-section unwind entries are missing or incorrect")
    for begin, end, unwind in entries:
        if begin >= end:
            raise RuntimeError("Exception table contains an invalid function range")
        layout.rva_to_raw(unwind)


def verify_checksum(data: bytearray, layout: build_release.PeLayout) -> None:
    checksum_offset = layout.optional + 64
    recorded = struct.unpack_from("<I", data, checksum_offset)[0]
    if not recorded:
        raise RuntimeError("PE checksum is zero")
    copy = bytearray(data)
    calculated = build_release.pe_checksum(copy, checksum_offset)
    if calculated != recorded:
        raise RuntimeError(
            f"PE checksum mismatch: {recorded:#x} != {calculated:#x}"
        )


def verify_state_relocation(data: bytearray, layout: build_release.PeLayout) -> None:
    state_size = (
        build_release.OLD_PATCH_STATE_END_RVA
        - build_release.OLD_PATCH_STATE_RVA
    )
    old_state = layout.rva_to_raw(build_release.OLD_PATCH_STATE_RVA)
    if any(data[old_state : old_state + state_size]):
        raise RuntimeError("Mutable state remains in the executable patch section")
    data_section = layout.section(".data")
    required = (
        build_release.NEW_PATCH_STATE_RVA + state_size - data_section.rva
    )
    if data_section.virtual_size < required:
        raise RuntimeError("Writable .data does not cover relocated patch state")
    if data_section.characteristics != 0xC0000080:
        raise RuntimeError(".data is not conventional read/write uninitialized data")
    recorded_uninitialized = struct.unpack_from("<I", data, layout.optional + 12)[0]
    if recorded_uninitialized != data_section.virtual_size:
        raise RuntimeError("PE uninitialized-data size does not match .data")

    for instruction_rva, instruction_length, old_target in build_release.PATCH_STATE_REFERENCES:
        raw = layout.rva_to_raw(instruction_rva)
        instruction = bytes(data[raw : raw + instruction_length])
        new_target = (
            build_release.NEW_PATCH_STATE_RVA
            + old_target
            - build_release.OLD_PATCH_STATE_RVA
        )
        expected = struct.pack("<i", new_target - (instruction_rva + instruction_length))
        if instruction.count(expected) != 1:
            raise RuntimeError(f"Bad relocated state reference at {instruction_rva:#x}")


def verify(path: Path) -> None:
    data = bytearray(path.read_bytes())
    layout = build_release.PeLayout(data)
    if struct.unpack_from("<H", data, layout.coff + 18)[0] & 0x2000 == 0:
        raise RuntimeError("PE image is not marked as a DLL")

    dll_characteristics = struct.unpack_from("<H", data, layout.optional + 70)[0]
    required_dll_flags = 0x20 | 0x40 | 0x100
    if dll_characteristics & required_dll_flags != required_dll_flags:
        raise RuntimeError("High-entropy VA, ASLR or NX is not enabled")

    for section in layout.sections:
        writable = bool(section.characteristics & 0x80000000)
        executable = bool(section.characteristics & 0x20000000)
        if writable and executable:
            raise RuntimeError(f"RWX section found: {section.name}")

    if directory(layout, 6) != (0, 0):
        raise RuntimeError("Debug directory must be absent")
    if directory(layout, 14) != (0, 0):
        raise RuntimeError("CLR directory must be absent")
    if b".pdb" in data.lower() or b"rsds" in data.lower():
        raise RuntimeError("Embedded PDB/debug path found")

    if export_names(data, layout) != EXPECTED_EXPORTS:
        raise RuntimeError("Unexpected Tesmio export set")
    if imports(data, layout) != {"KERNEL32.dll": ["DisableThreadLibraryCalls"]}:
        raise RuntimeError("Unexpected import table")

    if data.count(bytes.fromhex("b8 04 00 00 00 c3")) != 1:
        raise RuntimeError("Tesmio API 4 export is missing or ambiguous")
    if data.count(bytes.fromhex("83 39 04 0f 85")) != 1:
        raise RuntimeError("Tesmio API 4 host check is missing or ambiguous")

    for rva in EXPECTED_RVAS:
        if data.count(b"\xB9" + struct.pack("<I", rva)) != 1:
            raise RuntimeError(f"WRSR 1.1.1.13 preferred RVA missing: {rva:#x}")
    for rva in STALE_RVAS:
        if b"\xB9" + struct.pack("<I", rva) in data:
            raise RuntimeError(f"Stale WRSR preferred RVA remains: {rva:#x}")

    if b"1.1.0\0" not in data:
        raise RuntimeError("Plugin version 1.1.0 is missing")
    for forbidden in (b"test1", b"test2", b"cross-utility-clearance"):
        if forbidden in data:
            raise RuntimeError(f"Old/test version marker remains: {forbidden!r}")

    verify_state_relocation(data, layout)
    verify_exception_table(data, layout)
    verify_version_resource(data, layout)
    verify_checksum(data, layout)

    image_size = struct.unpack_from("<I", data, layout.optional + 56)[0]
    absolute_self_pointers = []
    for offset in range(0, len(data) - 7):
        if offset == layout.optional + 24:  # PE ImageBase field
            continue
        value = struct.unpack_from("<Q", data, offset)[0]
        if build_release.IMAGE_BASE <= value < build_release.IMAGE_BASE + image_size:
            absolute_self_pointers.append((offset, value))
    if absolute_self_pointers:
        raise RuntimeError(
            "Position-independent image unexpectedly contains absolute self pointers"
        )

    print(f"PASS: {path}")
    print(f"SHA-256: {hashlib.sha256(data).hexdigest()}")
    print(f"Sections: {', '.join(section.name for section in layout.sections)}")
    print(f"Exports: {', '.join(sorted(EXPECTED_EXPORTS))}")
    print("Tesmio API: 4")
    print("WRSR target: 1.1.1.13")
    print("RWX sections: none")
    print("Version metadata: 1.1.0.0")


if __name__ == "__main__":
    target = Path(sys.argv[1]) if len(sys.argv) == 2 else build_release.OUTPUT_DLL
    verify(target)
