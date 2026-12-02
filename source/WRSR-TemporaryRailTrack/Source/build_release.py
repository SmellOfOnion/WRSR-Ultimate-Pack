#!/usr/bin/env python3
"""Build the published Temporary Railway Track v1.1.1 DLL.

The input is the hash-locked audited core in ``Source/Input``. The builder adds
conventional RX and RW PE sections, appends x64 unwind records, and patches the
plugin to use a private API-4 table whose HookCode member points at
``Source/adaptive_hook_proxy.s``.

The shared wrapper covers every HookCode call made by the main plugin and the
embedded upgrade-compatibility module.  Strict duplicate startup audits are
removed; the wrapper itself remains exact for native entries and fail-closed
for unknown modifications.
"""

from __future__ import annotations

from pathlib import Path
import hashlib
import shutil
import struct
import subprocess
import sys
import tempfile


EXPECTED_INPUT_SHA256 = (
    "931ce137f0fecb5113c8bd51581dbce56828d85251abead9753e49193aed540d"
)
RELEASE_VERSION = "1.1.1"
HOOK_RVA = 0x17000
DATA_RVA = 0x18000


def align(value: int, alignment: int) -> int:
    return (value + alignment - 1) & ~(alignment - 1)


def pe_layout(image: bytearray) -> tuple[int, int, int, list[dict[str, int]]]:
    if image[:2] != b"MZ":
        raise ValueError("input is not a PE image")
    pe = struct.unpack_from("<I", image, 0x3C)[0]
    if image[pe:pe + 4] != b"PE\0\0":
        raise ValueError("invalid PE signature")
    if struct.unpack_from("<H", image, pe + 4)[0] != 0x8664:
        raise ValueError("input is not x86-64")
    optional_size = struct.unpack_from("<H", image, pe + 20)[0]
    optional = pe + 24
    if struct.unpack_from("<H", image, optional)[0] != 0x20B:
        raise ValueError("input is not PE32+")
    count = struct.unpack_from("<H", image, pe + 6)[0]
    table = optional + optional_size
    sections: list[dict[str, int]] = []
    for index in range(count):
        entry = table + index * 40
        virtual_size, rva, raw_size, raw = struct.unpack_from(
            "<IIII", image, entry + 8
        )
        sections.append(
            {
                "entry": entry,
                "rva": rva,
                "virtual_size": virtual_size,
                "raw": raw,
                "raw_size": raw_size,
            }
        )
    return pe, optional, table, sections


def rva_to_offset(rva: int, sections: list[dict[str, int]]) -> int:
    for section in sections:
        start = section["rva"]
        size = max(section["virtual_size"], section["raw_size"])
        if start <= rva < start + size:
            delta = rva - start
            if delta >= section["raw_size"]:
                raise ValueError(f"RVA 0x{rva:x} is not file-backed")
            return section["raw"] + delta
    raise ValueError(f"RVA 0x{rva:x} is unmapped")


def patch_rva(
    image: bytearray,
    sections: list[dict[str, int]],
    rva: int,
    expected: bytes,
    replacement: bytes,
) -> None:
    if len(expected) != len(replacement):
        raise ValueError("in-place patch lengths differ")
    offset = rva_to_offset(rva, sections)
    actual = bytes(image[offset:offset + len(expected)])
    if actual != expected:
        raise ValueError(
            f"unexpected bytes at RVA 0x{rva:x}: {actual.hex()} != {expected.hex()}"
        )
    image[offset:offset + len(replacement)] = replacement


def rel32(source_rva: int, target_rva: int) -> bytes:
    displacement = target_rva - (source_rva + 5)
    if not -(1 << 31) <= displacement < (1 << 31):
        raise ValueError("relative branch is out of range")
    return b"\xE8" + struct.pack("<i", displacement)


def pe_checksum(image: bytearray, field: int) -> int:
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


def tool(name: str) -> str:
    value = shutil.which(name)
    if value is None:
        raise RuntimeError(f"required build tool not found: {name}")
    return value


def build_proxy(source_dir: Path) -> tuple[bytes, bytes, dict[str, int]]:
    assembler = tool("gcc")
    linker = tool("ld")
    objcopy = tool("objcopy")
    nm = tool("nm")
    source = source_dir / "adaptive_hook_proxy.s"
    script = source_dir / "adaptive_hook_proxy.ld"
    with tempfile.TemporaryDirectory(prefix="temporary-track-adaptive-") as temp:
        root = Path(temp)
        obj = root / "proxy.o"
        elf = root / "proxy.elf"
        code = root / "proxy.text.bin"
        data = root / "proxy.data.bin"
        subprocess.run(
            [assembler, "-c", "-x", "assembler-with-cpp", "-o", obj, source],
            check=True,
        )
        subprocess.run([linker, "-T", script, "-o", elf, obj], check=True)
        subprocess.run(
            [objcopy, "-O", "binary", "--only-section=.text", elf, code],
            check=True,
        )
        subprocess.run(
            [objcopy, "-O", "binary", "--only-section=.data", elf, data],
            check=True,
        )
        symbols: dict[str, int] = {}
        output = subprocess.check_output([nm, "-n", elf], text=True)
        wanted = {
            "init_proxy",
            "adaptive_hook",
            "adaptive_hook_end",
            "adaptive_unwind",
            "validate_resource_get",
            "validate_resource_get_end",
            "resource_get_unwind",
            "proxy_api",
            "original_api",
            "original_hook_code",
            "resolver_announced",
        }
        for line in output.splitlines():
            fields = line.split()
            if len(fields) == 3 and fields[2] in wanted:
                symbols[fields[2]] = int(fields[0], 16)
        missing = wanted.difference(symbols)
        if missing:
            raise RuntimeError(f"missing proxy symbols: {sorted(missing)}")
        return code.read_bytes(), data.read_bytes(), symbols


def add_section_header(
    image: bytearray,
    entry: int,
    name: bytes,
    virtual_size: int,
    rva: int,
    raw_size: int,
    raw: int,
    characteristics: int,
) -> None:
    if len(name) > 8:
        raise ValueError("PE section name is too long")
    if any(image[entry:entry + 40]):
        raise ValueError("new section header would overwrite nonzero data")
    image[entry:entry + 8] = name.ljust(8, b"\0")
    struct.pack_into(
        "<IIIIIIHHI",
        image,
        entry + 8,
        virtual_size,
        rva,
        raw_size,
        raw,
        0,
        0,
        0,
        0,
        characteristics,
    )


def build(input_path: Path, output_path: Path) -> str:
    image = bytearray(input_path.read_bytes())
    digest = hashlib.sha256(image).hexdigest()
    if digest != EXPECTED_INPUT_SHA256:
        raise ValueError(f"unsupported input SHA-256: {digest}")

    source_dir = Path(__file__).resolve().parent
    code, data, symbols = build_proxy(source_dir)
    if not code or len(code) > 0x1000:
        raise ValueError(f"unexpected adaptive code size: 0x{len(code):x}")
    if not data or len(data) > 0x1000:
        raise ValueError(f"unexpected adaptive data size: 0x{len(data):x}")
    if symbols["init_proxy"] != HOOK_RVA:
        raise ValueError("init_proxy was linked at the wrong RVA")
    if symbols["proxy_api"] != DATA_RVA:
        raise ValueError("proxy_api was linked at the wrong RVA")

    pe, optional, section_table, sections = pe_layout(image)
    section_count = len(sections)
    if section_count != 10:
        raise ValueError(f"expected 10 input sections, found {section_count}")
    file_alignment = struct.unpack_from("<I", image, optional + 36)[0]
    section_alignment = struct.unpack_from("<I", image, optional + 32)[0]
    header_size = struct.unpack_from("<I", image, optional + 60)[0]
    if file_alignment != 0x200 or section_alignment != 0x1000:
        raise ValueError("unexpected PE alignment")
    if section_table + (section_count + 2) * 40 > header_size:
        raise ValueError("not enough room for adaptive section headers")

    # Route this plugin's API pointer through init_proxy.  The helper is a
    # leaf function and returns with RCX pointing at the private API copy.
    patch_rva(
        image,
        sections,
        0x1133,
        bytes.fromhex("48 89 0d 0e 9f 00 00"),
        rel32(0x1133, symbols["init_proxy"]) + b"\x90\x90",
    )

    # The wrapper now performs the authoritative native/detour validation at
    # each installation.  Skip the four duplicate startup audits and their
    # strict command-map comparison after the core API-pointer checks.
    patch_rva(
        image,
        sections,
        0x1628,
        bytes.fromhex("48 81 78 18 84 90 44 00"),
        b"\xE9" + struct.pack("<i", 0x1997 - (0x1628 + 5)) + b"\x90\x90\x90",
    )

    # These two helpers duplicated native-byte audits for the speed gateway
    # and the eight placement-support entries.  HookCode validation is now
    # centralised in adaptive_hook, so they only report that preflight may
    # proceed; unknown entries still fail at the corresponding install.
    for rva in (0x2270, 0x23C0):
        patch_rva(
            image,
            sections,
            rva,
            bytes.fromhex("56 57 48 83 ec 28"),
            bytes.fromhex("b8 01 00 00 00 c3"),
        )

    # The speed-preserving generated detour needs two RIP displacements from
    # the native prologue.  Read them from the immutable signature copy rather
    # than the live entry, which may already contain another plugin's detour.
    patch_rva(
        image,
        sections,
        0x1B7C,
        bytes.fromhex("48 63 83 59 cf 3b 00"),
        bytes.fromhex("48 63 05 06 67 00 00"),
    )
    patch_rva(
        image,
        sections,
        0x1B83,
        bytes.fromhex("48 63 93 61 cf 3b 00"),
        bytes.fromhex("48 63 15 07 67 00 00"),
    )

    # Restore the GUI hook's immutable native signature. adaptive_hook chooses
    # live bytes only after it has classified and validated a recognised
    # pre-existing detour.
    patch_rva(
        image,
        sections,
        0x1FAB,
        bytes.fromhex("49 89 c9 90 90 90 90"),
        bytes.fromhex("4c 8d 0d ae 60 00 00"),
    )

    # ResourceGet at exe+0x2AA830 is called rather than hooked.  Keep that
    # dependency dynamic too: replace the earlier four-form validator with the
    # shared build's full callable-entry validator (including EB, R10 and
    # nonzero-displacement FF25 forms plus destination readability checks).
    resource_jump = b"\xE9" + struct.pack(
        "<i", symbols["validate_resource_get"] - (0x12340 + 5)
    )
    patch_rva(
        image,
        sections,
        0x12340,
        bytes.fromhex("48 ba 40 55 57"),
        resource_jump,
    )

    code_raw = align(len(code), file_alignment)
    data_raw = align(len(data), file_alignment)
    code_offset = align(len(image), file_alignment)
    if code_offset != len(image):
        image.extend(b"\0" * (code_offset - len(image)))
    image.extend(code)
    image.extend(b"\0" * (code_raw - len(code)))
    data_offset = len(image)
    image.extend(data)
    image.extend(b"\0" * (data_raw - len(data)))

    first_new_header = section_table + section_count * 40
    add_section_header(
        image,
        first_new_header,
        b".ahook",
        len(code),
        HOOK_RVA,
        code_raw,
        code_offset,
        0x60000020,  # code | execute | read
    )
    add_section_header(
        image,
        first_new_header + 40,
        b".adata",
        len(data),
        DATA_RVA,
        data_raw,
        data_offset,
        0xC0000040,  # initialised data | read | write
    )
    struct.pack_into("<H", image, pe + 6, section_count + 2)

    size_of_code = struct.unpack_from("<I", image, optional + 4)[0]
    size_of_init = struct.unpack_from("<I", image, optional + 8)[0]
    struct.pack_into("<I", image, optional + 4, size_of_code + code_raw)
    struct.pack_into("<I", image, optional + 8, size_of_init + data_raw)
    struct.pack_into("<I", image, optional + 56, 0x19000)  # SizeOfImage

    # Append both non-leaf helpers' RUNTIME_FUNCTION records to spare .pdata
    # raw space and point them at hand-audited UWOP_ALLOC_SMALL records.
    pdata = next(section for section in sections if section["rva"] == 0x10000)
    exception_directory = optional + 112 + 3 * 8
    exception_rva, exception_size = struct.unpack_from(
        "<II", image, exception_directory
    )
    if exception_rva != 0x10000 or exception_size != 0x180:
        raise ValueError("unexpected exception directory")
    runtime_offset = pdata["raw"] + exception_size
    if any(image[runtime_offset:runtime_offset + 24]):
        raise ValueError(".pdata append slot is not empty")
    struct.pack_into(
        "<III",
        image,
        runtime_offset,
        symbols["adaptive_hook"],
        symbols["adaptive_hook_end"],
        symbols["adaptive_unwind"],
    )
    struct.pack_into(
        "<III",
        image,
        runtime_offset + 12,
        symbols["validate_resource_get"],
        symbols["validate_resource_get_end"],
        symbols["resource_get_unwind"],
    )
    struct.pack_into("<I", image, exception_directory + 4, exception_size + 24)
    struct.pack_into("<I", image, pdata["entry"] + 8, exception_size + 24)

    checksum_field = optional + 64
    struct.pack_into("<I", image, checksum_field, 0)
    struct.pack_into("<I", image, checksum_field, pe_checksum(image, checksum_field))

    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_bytes(image)
    output_digest = hashlib.sha256(image).hexdigest()
    print(f"built {output_path}")
    print(f"audited core {digest}")
    print(f"release {RELEASE_VERSION} ({output_digest})")
    print(
        "adaptive symbols "
        f"init=0x{symbols['init_proxy']:x} "
        f"hook=0x{symbols['adaptive_hook']:x}-0x{symbols['adaptive_hook_end']:x} "
        f"unwind=0x{symbols['adaptive_unwind']:x}"
    )
    return output_digest


def main() -> None:
    root = Path(__file__).resolve().parent.parent
    if len(sys.argv) == 1:
        input_path = root / "Source" / "Input" / "temporary_track_core.dll"
        output_path = root / "build" / "temporary_track.dll"
    elif len(sys.argv) == 3:
        input_path = Path(sys.argv[1])
        output_path = Path(sys.argv[2])
    else:
        raise SystemExit("usage: build_release.py [INPUT_DLL OUTPUT_DLL]")
    build(input_path, output_path)


if __name__ == "__main__":
    main()
