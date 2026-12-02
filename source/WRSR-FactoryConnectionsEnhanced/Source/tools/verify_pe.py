#!/usr/bin/env python3
from __future__ import annotations

import hashlib
import struct
import sys
from pathlib import Path

DYNAMIC_BASE = 0x40
NX_COMPAT = 0x100
HIGH_ENTROPY_VA = 0x20
SCN_MEM_EXECUTE = 0x20000000
SCN_MEM_READ = 0x40000000
SCN_MEM_WRITE = 0x80000000


def checksum(data: bytearray, checksum_offset: int) -> int:
    total = 0
    padded = data + (b"\0" if len(data) & 1 else b"")
    for index in range(0, len(padded), 2):
        word = 0 if checksum_offset <= index < checksum_offset + 4 else padded[index] | (padded[index + 1] << 8)
        total += word
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total + len(data)) & 0xFFFFFFFF


def parse(path: Path):
    data = bytearray(path.read_bytes())
    if data[:2] != b"MZ":
        raise ValueError("not a PE image")

    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe:pe + 4] != b"PE\0\0":
        raise ValueError("invalid PE signature")

    machine, section_count, _, _, _, optional_size, characteristics = struct.unpack_from("<HHIIIHH", data, pe + 4)
    optional = pe + 24
    dll_characteristics = struct.unpack_from("<H", data, optional + 70)[0]
    checksum_offset = optional + 64
    stored_checksum = struct.unpack_from("<I", data, checksum_offset)[0]
    directories = [struct.unpack_from("<II", data, optional + 112 + index * 8) for index in range(16)]

    section_table = optional + optional_size
    sections = []
    for index in range(section_count):
        offset = section_table + index * 40
        name = bytes(data[offset:offset + 8]).split(b"\0")[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_offset = struct.unpack_from("<IIII", data, offset + 8)
        section_characteristics = struct.unpack_from("<I", data, offset + 36)[0]
        sections.append((name, virtual_size, rva, raw_size, raw_offset, section_characteristics))

    def rva_to_offset(rva: int):
        for _, virtual_size, section_rva, raw_size, raw_offset, _ in sections:
            if section_rva <= rva < section_rva + max(virtual_size, raw_size):
                return raw_offset + rva - section_rva
        return None

    imports = []
    import_rva, _ = directories[1]
    if import_rva:
        offset = rva_to_offset(import_rva)
        while offset is not None:
            original_thunk, timestamp, forwarder, name_rva, first_thunk = struct.unpack_from("<IIIII", data, offset)
            if not any((original_thunk, timestamp, forwarder, name_rva, first_thunk)):
                break
            name_offset = rva_to_offset(name_rva)
            if name_offset is None:
                raise ValueError("invalid import name RVA")
            name_end = data.find(b"\0", name_offset)
            dll = bytes(data[name_offset:name_end]).decode("ascii", "replace")
            names = []
            thunk_offset = rva_to_offset(original_thunk or first_thunk)
            while thunk_offset is not None:
                value = struct.unpack_from("<Q", data, thunk_offset)[0]
                if value == 0:
                    break
                if value >> 63:
                    names.append(f"ordinal:{value & 0xFFFF}")
                else:
                    hint_name = rva_to_offset(value)
                    if hint_name is None:
                        raise ValueError("invalid import thunk RVA")
                    name_end = data.find(b"\0", hint_name + 2)
                    names.append(bytes(data[hint_name + 2:name_end]).decode("ascii", "replace"))
                thunk_offset += 8
            imports.append((dll, names))
            offset += 20

    exports = []
    export_rva, _ = directories[0]
    if export_rva:
        offset = rva_to_offset(export_rva)
        if offset is None:
            raise ValueError("invalid export RVA")
        fields = struct.unpack_from("<IIHHIIIIIII", data, offset)
        name_count = fields[7]
        names_rva = fields[9]
        names_offset = rva_to_offset(names_rva)
        if names_offset is None:
            raise ValueError("invalid export name table RVA")
        for index in range(name_count):
            name_rva = struct.unpack_from("<I", data, names_offset + index * 4)[0]
            name_offset = rva_to_offset(name_rva)
            if name_offset is None:
                raise ValueError("invalid export name RVA")
            name_end = data.find(b"\0", name_offset)
            exports.append(bytes(data[name_offset:name_end]).decode("ascii", "replace"))

    return (
        data,
        optional,
        machine,
        characteristics,
        dll_characteristics,
        stored_checksum,
        checksum_offset,
        directories,
        sections,
        imports,
        exports,
    )


def main() -> None:
    path = Path(sys.argv[1])
    output = Path(sys.argv[2])
    expected_version = sys.argv[3] if len(sys.argv) > 3 else ""
    (
        data,
        optional,
        machine,
        characteristics,
        dll_characteristics,
        stored_checksum,
        checksum_offset,
        directories,
        sections,
        imports,
        exports,
    ) = parse(path)

    sha256 = hashlib.sha256(data).hexdigest()
    recomputed_checksum = checksum(bytearray(data), checksum_offset)
    rwx_sections = [name for name, _, _, _, _, flags in sections if flags & SCN_MEM_EXECUTE and flags & SCN_MEM_WRITE]
    pdb_marker = b".pdb" in data.lower() or b"RSDS" in data
    required_exports = {"TsmPluginApiVersion", "TsmPluginInit", "TsmPluginStart"}
    normal_kernel_import = any(
        dll.upper() == "KERNEL32.DLL" and "DisableThreadLibraryCalls" in names
        for dll, names in imports
    )
    version_marker = "Factory Connections Enhanced".encode("utf-16le") in data and (
        not expected_version or expected_version.encode("utf-16le") in data
    )

    checks = [
        ("Machine AMD64 / 0x8664", machine == 0x8664),
        ("PE32+ optional header / 0x020B", struct.unpack_from("<H", data, optional)[0] == 0x20B),
        ("IMAGE_FILE_DLL set", bool(characteristics & 0x2000)),
        ("Normal KERNEL32 import", normal_kernel_import),
        ("Tesmio API exports", required_exports.issubset(exports)),
        ("DYNAMIC_BASE / ASLR", bool(dll_characteristics & DYNAMIC_BASE)),
        ("HIGH_ENTROPY_VA", bool(dll_characteristics & HIGH_ENTROPY_VA)),
        ("NX_COMPAT / DEP", bool(dll_characteristics & NX_COMPAT)),
        ("x64 exception/unwind directory", directories[3] != (0, 0)),
        ("Base relocation directory", directories[5] != (0, 0)),
        ("Nonzero PE checksum", stored_checksum != 0),
        ("PE checksum recomputes exactly", stored_checksum == recomputed_checksum),
        ("No writable+executable sections", not rwx_sections),
        ("No CLR header/payload", directories[14] == (0, 0)),
        ("No PE debug directory", directories[6] == (0, 0)),
        ("No embedded PDB/CodeView marker", not pdb_marker),
        ("Windows VERSIONINFO marker", version_marker),
    ]

    title = f"Factory Connections Enhanced {expected_version or 'build'} - PE verification"
    lines = [
        title,
        "=" * len(title),
        "",
        f"File: {path.name}",
        f"SHA256: {sha256}",
        "",
        "Target: Workers & Resources: Soviet Republic 1.1.1.13",
        "Architecture: native AMD64 plugin with Tesmio API 4 compatibility",
        "",
    ]
    lines.extend(f"[{'PASS' if ok else 'FAIL'}] {label}" for label, ok in checks)
    lines.extend(("", "Imports:"))
    lines.extend(f"  {dll}: {', '.join(names)}" for dll, names in imports)
    lines.extend(("", "Exports:"))
    lines.extend(f"  {name}" for name in sorted(exports))
    lines.extend(("", "Sections:"))
    for name, _, rva, raw_size, _, flags in sections:
        permissions = (
            ("R" if flags & SCN_MEM_READ else "-")
            + ("W" if flags & SCN_MEM_WRITE else "-")
            + ("X" if flags & SCN_MEM_EXECUTE else "-")
        )
        lines.append(f"  {name:<8} {permissions} RVA=0x{rva:08X} raw=0x{raw_size:X}")
    lines.extend(
        (
            "",
            "Runtime verification status:",
            "  NOT RUN IN WRSR in this build environment. Static PE/build checks only.",
            "  In-game freeform routing and crossing behavior require runtime testing.",
            "",
        )
    )
    output.write_text("\n".join(lines), encoding="utf-8")

    failed = [label for label, ok in checks if not ok]
    print(output)
    if failed:
        print("FAILED:", ", ".join(failed), file=sys.stderr)
        raise SystemExit(1)


if __name__ == "__main__":
    main()
