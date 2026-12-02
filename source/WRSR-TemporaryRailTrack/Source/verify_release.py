#!/usr/bin/env python3
"""Static and structural verifier for Temporary Railway Track v1.1.1."""

from __future__ import annotations

from pathlib import Path
import hashlib
import struct
import sys


EXPECTED_SHA256 = "3079face53a2e41e471386054797d3da0ef21151e83d544e9eb146d8971a2dbd"
REQUIRED_EXPORTS = {b"TsmPluginApiVersion", b"TsmPluginInit", b"TsmPluginStart"}


def checksum(image: bytes, field: int) -> int:
    data = bytearray(image)
    data[field:field + 4] = b"\0\0\0\0"
    if len(data) & 1:
        data.append(0)
    total = 0
    for offset in range(0, len(data), 2):
        total += struct.unpack_from("<H", data, offset)[0]
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total + len(image)) & 0xFFFFFFFF


def main() -> None:
    root = Path(__file__).resolve().parent.parent
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else root / "build" / "temporary_track.dll"
    image = path.read_bytes()
    digest = hashlib.sha256(image).hexdigest()
    assert digest == EXPECTED_SHA256, f"unexpected SHA-256: {digest}"
    assert image[:2] == b"MZ"
    pe = struct.unpack_from("<I", image, 0x3C)[0]
    assert image[pe:pe + 4] == b"PE\0\0"
    assert struct.unpack_from("<H", image, pe + 4)[0] == 0x8664
    section_count = struct.unpack_from("<H", image, pe + 6)[0]
    assert section_count == 12
    characteristics = struct.unpack_from("<H", image, pe + 22)[0]
    assert characteristics & 0x2000, "not marked as a DLL"
    optional_size = struct.unpack_from("<H", image, pe + 20)[0]
    optional = pe + 24
    assert struct.unpack_from("<H", image, optional)[0] == 0x20B
    assert struct.unpack_from("<I", image, optional + 56)[0] == 0x19000
    flags = struct.unpack_from("<H", image, optional + 70)[0]
    assert flags & 0x20 and flags & 0x40 and flags & 0x100
    checksum_field = optional + 64
    stored_checksum = struct.unpack_from("<I", image, checksum_field)[0]
    assert stored_checksum and stored_checksum == checksum(image, checksum_field)

    directories = optional + 112
    export_rva, export_size = struct.unpack_from("<II", image, directories)
    import_rva, import_size = struct.unpack_from("<II", image, directories + 8)
    resource_rva, resource_size = struct.unpack_from("<II", image, directories + 16)
    exception_rva, exception_size = struct.unpack_from("<II", image, directories + 24)
    reloc_rva, reloc_size = struct.unpack_from("<II", image, directories + 40)
    debug_rva, debug_size = struct.unpack_from("<II", image, directories + 48)
    clr_rva, clr_size = struct.unpack_from("<II", image, directories + 14 * 8)
    assert export_rva and export_size
    assert import_rva and import_size and b"KERNEL32.dll\0" in image
    assert resource_rva and resource_size
    assert exception_rva == 0x10000 and exception_size == 0x198
    assert reloc_rva and reloc_size
    assert debug_rva == 0 and debug_size == 0
    assert clr_rva == 0 and clr_size == 0
    assert b"RSDS" not in image and b".pdb" not in image.lower()

    table = optional + optional_size
    mapped: list[tuple[bytes, int, int, int, int, int]] = []
    names = []
    for index in range(section_count):
        entry = table + index * 40
        name = image[entry:entry + 8].rstrip(b"\0")
        virtual_size, rva, raw_size, raw = struct.unpack_from(
            "<IIII", image, entry + 8
        )
        section_flags = struct.unpack_from("<I", image, entry + 36)[0]
        assert not (
            section_flags & 0x20000000 and section_flags & 0x80000000
        ), f"RWX section: {name!r}"
        names.append(name)
        mapped.append((name, rva, max(virtual_size, raw_size), raw, raw_size, section_flags))
    assert names == [
        b".text",
        b".rdata",
        b".data",
        b".pdata",
        b".reloc",
        b".utext",
        b".urdata",
        b".udata",
        b".idata",
        b".rsrc",
        b".ahook",
        b".adata",
    ]
    ahook = next(section for section in mapped if section[0] == b".ahook")
    adata = next(section for section in mapped if section[0] == b".adata")
    assert ahook[1] == 0x17000
    assert ahook[5] & 0x20000000 and ahook[5] & 0x40000000
    assert not ahook[5] & 0x80000000
    assert adata[1] == 0x18000
    assert adata[5] & 0x40000000 and adata[5] & 0x80000000
    assert not adata[5] & 0x20000000

    def rva_to_offset(rva: int) -> int:
        for _name, start, size, raw, raw_size, _flags in mapped:
            if start <= rva < start + size:
                delta = rva - start
                assert delta < raw_size
                return raw + delta
        raise AssertionError(f"unmapped RVA 0x{rva:x}")

    def data(rva: int, size: int) -> bytes:
        offset = rva_to_offset(rva)
        return image[offset:offset + size]

    # TsmPluginInit calls the leaf API-copy helper, which installs the private
    # HookCode slot.  All original calls through g_api+0x50 consequently share
    # the adaptive wrapper without changing TesmioLoader's global table.
    init_patch = data(0x1133, 7)
    assert init_patch[0] == 0xE8 and init_patch[5:] == b"\x90\x90"
    init_target = 0x1138 + struct.unpack_from("<i", init_patch, 1)[0]
    assert init_target == 0x17000
    assert data(0x17000, 14) == bytes.fromhex(
        "48 85 c9 0f 84 82 00 00 00 83 39 04 75 7d"
    )
    assert data(0x17075, 15) == bytes.fromhex(
        "4c 8d 05 24 00 00 00 4c 89 40 50 48 89 05 c1"
    )

    # Duplicate pre-audits are unreachable; individual installs remain
    # authoritative through the wrapper.  The two aggregate audit helpers
    # return success without touching stack/nonvolatile state.
    startup = data(0x1628, 8)
    assert startup[0] == 0xE9 and startup[5:] == b"\x90\x90\x90"
    assert 0x162D + struct.unpack_from("<i", startup, 1)[0] == 0x1997
    for rva in (0x2270, 0x23C0):
        assert data(rva, 6) == bytes.fromhex("b8 01 00 00 00 c3")

    # Speed relocation data comes from the immutable signature, not a live
    # entry that another plugin may already have detoured.
    assert data(0x1B7C, 7) == bytes.fromhex("48 63 05 06 67 00 00")
    assert data(0x1B83, 7) == bytes.fromhex("48 63 15 07 67 00 00")
    assert data(0x8280, 21) == bytes.fromhex(
        "0f b6 44 24 28 f3 0f 10 15 5f dc 54 00 f3 0f 10 0d f3 cf 54 00"
    )
    assert data(0x1FAB, 7) == bytes.fromhex("4c 8d 0d ae 60 00 00")

    # The directly-called ResourceGet dependency uses the expanded callable
    # validator rather than the older four-form code-cave implementation.
    resource_jump = data(0x12340, 5)
    assert resource_jump[0] == 0xE9
    assert 0x12345 + struct.unpack_from("<i", resource_jump, 1)[0] == 0x174B0

    # New x64 runtime-function and unwind records are exact and sorted.
    pdata = rva_to_offset(exception_rva)
    runtime = [
        struct.unpack_from("<III", image, pdata + index * 12)
        for index in range(exception_size // 12)
    ]
    assert all(begin < end for begin, end, _unwind in runtime)
    assert all(runtime[index][0] < runtime[index + 1][0] for index in range(len(runtime) - 1))
    assert runtime[-2:] == [
        (0x170A0, 0x174AE, 0x1766C),
        (0x174B0, 0x1766A, 0x17674),
    ]
    assert data(0x1766C, 8) == bytes.fromhex("01 04 01 00 04 e2 00 00")
    assert data(0x17674, 8) == bytes.fromhex("01 04 01 00 04 62 00 00")
    for _begin, _end, unwind_rva in runtime:
        unwind = rva_to_offset(unwind_rva)
        version = image[unwind] & 0x7
        code_count = image[unwind + 2]
        assert version in (1, 2)
        assert unwind + 4 + code_count * 2 <= len(image)

    # Large-registry safety and command-identity changes remain in place.
    assert data(0x794C, 7) == bytes.fromhex("49 81 f8 d0 02 d0 02")
    assert data(0x7956, 7) == bytes.fromhex("48 81 f9 d0 02 a0 05")
    assert data(0x7969, 18) == bytes.fromhex(
        "b8 01 00 00 00 85 c0 90 90 90 90 90 90 90 90 90 90 90"
    )
    assert data(0x7A29, 8) == bytes.fromhex("48 89 f0 e9 6a ff ff ff")

    required_messages = (
        b"temporary_track  v1.1.1 adaptive HookCode proxy active",
        b"adaptive hook chained: %s via %s -> %p",
        b"adaptive hook refused: %s target=%p has an unknown or unsafe entry layout",
    )
    for message in required_messages:
        assert message in image
    assert image.count("1.1.1".encode("utf-16le")) == 2
    fixed = image.index(b"\xbd\x04\xef\xfe")
    assert struct.unpack_from("<I", image, fixed + 12)[0] == 0x00010000
    assert struct.unpack_from("<I", image, fixed + 20)[0] == 0x00010000

    export = rva_to_offset(export_rva)
    count = struct.unpack_from("<I", image, export + 24)[0]
    names_rva = struct.unpack_from("<I", image, export + 32)[0]
    ordinals_rva = struct.unpack_from("<I", image, export + 36)[0]
    functions_rva = struct.unpack_from("<I", image, export + 28)[0]
    exports = set()
    api_rva = None
    for index in range(count):
        name_rva = struct.unpack_from(
            "<I", image, rva_to_offset(names_rva) + index * 4
        )[0]
        name_offset = rva_to_offset(name_rva)
        end = image.index(0, name_offset)
        name = image[name_offset:end]
        exports.add(name)
        if name == b"TsmPluginApiVersion":
            ordinal = struct.unpack_from(
                "<H", image, rva_to_offset(ordinals_rva) + index * 2
            )[0]
            api_rva = struct.unpack_from(
                "<I", image, rva_to_offset(functions_rva) + ordinal * 4
            )[0]
    assert exports == REQUIRED_EXPORTS
    assert data(api_rva, 6) == b"\xB8\x04\0\0\0\xC3"

    print(f"verified {path}")
    print(f"SHA-256 {digest}")
    print("adaptive HookCode forms FF25/E9/EB/RAX/R10/R11; unknown layouts fail closed")
    print(f"exports {', '.join(sorted(name.decode() for name in exports))}")
    print(f"unwind records {exception_size // 12}")


if __name__ == "__main__":
    main()
