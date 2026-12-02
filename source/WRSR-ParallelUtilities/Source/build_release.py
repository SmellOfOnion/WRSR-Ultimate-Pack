from __future__ import annotations

import hashlib
import shutil
import struct
import subprocess
from pathlib import Path


SOURCE_DIR = Path(__file__).resolve().parent
REPOSITORY_ROOT = SOURCE_DIR.parent
BASELINE = SOURCE_DIR / "baseline" / "ParallelUtilities-functional-core.dll"
BUILD_DIR = REPOSITORY_ROOT / "build"
OUTPUT_DLL = BUILD_DIR / "ParallelUtilities.dll"

EXPECTED_BASELINE_SHA256 = (
    "252b1fbc9627a358c6b36a31b65ff8fc3ac34a0393607fbd38f3302fcfee5437"
)
IMAGE_BASE = 0x180000000
RELEASE_TIMESTAMP = 1786480200  # 2026-08-11 20:30:00 UTC
VERSION = "1.1.0"
VERSION_TUPLE = (1, 1, 0, 0)

PATCH_SECTION_RVA = 0x79000
LIFECYCLE_HELPER_RVA = 0x79A10
OLD_PATCH_STATE_RVA = 0x799C8
OLD_PATCH_STATE_END_RVA = 0x79A0F
NEW_PATCH_STATE_RVA = 0x76640

# Each item is (instruction RVA, instruction length, old state target RVA).
# The input hash makes these instruction boundaries deterministic. Only the
# RIP-relative displacement is changed; opcodes and control flow are retained.
PATCH_STATE_REFERENCES = (
    (0x790CA, 7, 0x799C8),
    (0x790D1, 7, 0x799E8),
    (0x790D8, 7, 0x799F4),
    (0x790DF, 7, 0x799F5),
    (0x7911C, 7, 0x799C8),
    (0x79125, 7, 0x799D0),
    (0x7912E, 7, 0x799D8),
    (0x79137, 7, 0x799E0),
    (0x79144, 7, 0x799C8),
    (0x7914B, 7, 0x799E8),
    (0x79152, 7, 0x799D0),
    (0x79159, 7, 0x799D8),
    (0x79160, 7, 0x799E0),
    (0x79167, 8, 0x799EC),
    (0x7916F, 8, 0x799F0),
    (0x79177, 7, 0x799F4),
    (0x7917E, 7, 0x799F5),
    (0x79185, 7, 0x799F6),
    (0x7918E, 7, 0x799F6),
    (0x791D6, 7, 0x799E8),
    (0x791E3, 6, 0x799F8),
    (0x791E9, 7, 0x79A00),
    (0x7922A, 8, 0x799EC),
    (0x79232, 8, 0x799F0),
    (0x79267, 6, 0x79A08),
    (0x7926D, 7, 0x799F5),
    (0x79274, 7, 0x799F4),
    (0x7927B, 7, 0x79A0C),
    (0x79284, 7, 0x79A0C),
    (0x792EB, 7, 0x799F4),
    (0x792F2, 7, 0x799F5),
    (0x792FB, 7, 0x79A0D),
    (0x79304, 7, 0x79A0D),
    (0x79334, 7, 0x799FD),
    (0x79340, 7, 0x799FE),
    (0x79349, 7, 0x799FE),
    (0x7937C, 7, 0x799FD),
    (0x793A5, 7, 0x79A08),
    (0x793B9, 7, 0x79A0D),
    (0x793C6, 7, 0x79A0D),
    (0x7941B, 7, 0x799F4),
    (0x7942C, 6, 0x799F8),
    (0x79436, 8, 0x799EC),
    (0x79443, 8, 0x799F0),
    (0x7944B, 7, 0x799E8),
    (0x79452, 7, 0x799FC),
    (0x7945B, 7, 0x799FC),
    (0x7948B, 7, 0x799FD),
    (0x79494, 7, 0x799FE),
    (0x7949D, 7, 0x799FE),
    (0x794CD, 7, 0x799FD),
    (0x794DA, 6, 0x799F8),
    (0x794E4, 8, 0x799EC),
    (0x794F1, 8, 0x799F0),
    (0x79662, 7, 0x79A0E),
    (0x7966B, 7, 0x79A0E),
    (0x796EA, 7, 0x799F4),
    (0x79700, 7, 0x79A00),
    (0x79712, 6, 0x79A08),
    (0x7971D, 7, 0x799F5),
    (0x79757, 7, 0x799FD),
)


class Section:
    def __init__(self, data: bytearray, header: int):
        self.data = data
        self.header = header

    @property
    def name(self) -> str:
        return bytes(self.data[self.header : self.header + 8]).rstrip(b"\0").decode("ascii")

    @property
    def virtual_size(self) -> int:
        return struct.unpack_from("<I", self.data, self.header + 8)[0]

    @virtual_size.setter
    def virtual_size(self, value: int) -> None:
        struct.pack_into("<I", self.data, self.header + 8, value)

    @property
    def rva(self) -> int:
        return struct.unpack_from("<I", self.data, self.header + 12)[0]

    @property
    def raw_size(self) -> int:
        return struct.unpack_from("<I", self.data, self.header + 16)[0]

    @property
    def raw_offset(self) -> int:
        return struct.unpack_from("<I", self.data, self.header + 20)[0]

    @property
    def characteristics(self) -> int:
        return struct.unpack_from("<I", self.data, self.header + 36)[0]

    @characteristics.setter
    def characteristics(self, value: int) -> None:
        struct.pack_into("<I", self.data, self.header + 36, value)


class PeLayout:
    def __init__(self, data: bytearray):
        self.data = data
        self.pe = struct.unpack_from("<I", data, 0x3C)[0]
        if data[self.pe : self.pe + 4] != b"PE\0\0":
            raise RuntimeError("Input is not a PE image")
        self.coff = self.pe + 4
        if struct.unpack_from("<H", data, self.coff)[0] != 0x8664:
            raise RuntimeError("Input is not a native x64 image")
        count = struct.unpack_from("<H", data, self.coff + 2)[0]
        optional_size = struct.unpack_from("<H", data, self.coff + 16)[0]
        self.optional = self.coff + 20
        if struct.unpack_from("<H", data, self.optional)[0] != 0x20B:
            raise RuntimeError("Input is not PE32+")
        table = self.optional + optional_size
        self.sections = [Section(data, table + index * 40) for index in range(count)]

    def section(self, name: str) -> Section:
        matches = [item for item in self.sections if item.name == name]
        if len(matches) != 1:
            raise RuntimeError(f"Expected one {name} section, found {len(matches)}")
        return matches[0]

    def rva_to_raw(self, rva: int) -> int:
        for section in self.sections:
            span = max(section.virtual_size, section.raw_size)
            if section.rva <= rva < section.rva + span and section.raw_size:
                return section.raw_offset + rva - section.rva
        raise RuntimeError(f"RVA is not backed by file data: {rva:#x}")

    def set_directory(self, index: int, rva: int, size: int) -> None:
        directory = self.optional + 112 + index * 8
        struct.pack_into("<II", self.data, directory, rva, size)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def unique_position(data: bytearray, value: bytes, label: str) -> int:
    first = data.find(value)
    if first < 0 or data.find(value, first + 1) >= 0:
        raise RuntimeError(f"{label}: expected exactly one match")
    return first


def compile_lifecycle_helper() -> bytes:
    generated = BUILD_DIR / "generated"
    generated.mkdir(parents=True, exist_ok=True)
    obj = generated / "badge_lifecycle.o"
    elf = generated / "badge_lifecycle.elf"
    binary = generated / "badge_lifecycle.bin"
    subprocess.run(
        ["gcc", "-c", str(SOURCE_DIR / "lifecycle" / "badge_lifecycle.s"), "-o", str(obj)],
        check=True,
    )
    subprocess.run(
        [
            "ld",
            "--no-relax",
            "-T",
            str(SOURCE_DIR / "lifecycle" / "badge_lifecycle.ld"),
            "-o",
            str(elf),
            str(obj),
        ],
        check=True,
    )
    subprocess.run(
        ["objcopy", "-O", "binary", "--only-section=.fix", str(elf), str(binary)],
        check=True,
    )
    return binary.read_bytes()


def replace_release_metadata(data: bytearray, layout: PeLayout) -> None:
    version_slot = unique_position(data, b"PU_CORE_INPUT\0", "version placeholder")
    if any(data[version_slot + 13 : version_slot + 32]):
        raise RuntimeError("Version slot does not have the expected reserved capacity")
    data[version_slot : version_slot + 32] = VERSION.encode("ascii") + b"\0" * (32 - len(VERSION))

    banner_slot = (
        b"roadguidedutilities  @PU_RELEASE_BANNER@"
        b"                                              "
    )
    new_banner = (
        b"roadguidedutilities  v1.1.0 RELEASE: F4 OFF -> ROAD -> "
        b"INFRASTRUCTURE UTILITIES -> OFF"
    )
    if len(new_banner) > len(banner_slot):
        raise RuntimeError("Release banner exceeds its reserved capacity")
    banner_at = unique_position(data, banner_slot, "startup banner placeholder")
    data[banner_at : banner_at + len(banner_slot)] = new_banner.ljust(len(banner_slot), b" ")

    struct.pack_into("<I", data, layout.coff + 4, RELEASE_TIMESTAMP)


def refresh_lifecycle_helper(data: bytearray, layout: PeLayout) -> None:
    helper = compile_lifecycle_helper()
    if len(helper) != 157:
        raise RuntimeError(f"Unexpected lifecycle helper size: {len(helper)}")
    helper_raw = layout.rva_to_raw(LIFECYCLE_HELPER_RVA)
    current = bytes(data[helper_raw : helper_raw + len(helper)])
    if current != helper:
        raise RuntimeError("Lifecycle source does not reproduce the confirmed helper bytes")
    data[helper_raw : helper_raw + len(helper)] = helper


def separate_patch_state(data: bytearray, layout: PeLayout) -> None:
    patch = layout.section(".pu092")
    if patch.rva != PATCH_SECTION_RVA:
        raise RuntimeError("Unexpected patch-section RVA")

    for instruction_rva, instruction_length, old_target in PATCH_STATE_REFERENCES:
        instruction_raw = layout.rva_to_raw(instruction_rva)
        instruction = bytearray(data[instruction_raw : instruction_raw + instruction_length])
        old_displacement = struct.pack("<i", old_target - (instruction_rva + instruction_length))
        position = instruction.find(old_displacement)
        if position < 0 or instruction.find(old_displacement, position + 1) >= 0:
            raise RuntimeError(f"State reference mismatch at RVA {instruction_rva:#x}")
        new_target = NEW_PATCH_STATE_RVA + old_target - OLD_PATCH_STATE_RVA
        new_displacement = struct.pack("<i", new_target - (instruction_rva + instruction_length))
        instruction[position : position + 4] = new_displacement
        data[instruction_raw : instruction_raw + instruction_length] = instruction

    old_state_raw = layout.rva_to_raw(OLD_PATCH_STATE_RVA)
    old_state_size = OLD_PATCH_STATE_END_RVA - OLD_PATCH_STATE_RVA
    if any(data[old_state_raw : old_state_raw + old_state_size]):
        raise RuntimeError("Expected zero-initialized patch state")
    data[old_state_raw : old_state_raw + old_state_size] = b"\0" * old_state_size

    data_section = layout.section(".data")
    if data_section.raw_size != 0:
        raise RuntimeError("Expected zero-initialized .data section")
    required_data_size = (
        NEW_PATCH_STATE_RVA + old_state_size - data_section.rva
    )
    if required_data_size >= 0x67000:
        raise RuntimeError("Relocated patch state would overlap .pdata")
    data_section.virtual_size = max(data_section.virtual_size, required_data_size)
    data_section.characteristics = 0xC0000080  # uninitialized data | read | write
    struct.pack_into("<I", data, layout.optional + 12, data_section.virtual_size)

    # The patch section now contains code and read-only strings only.
    patch.characteristics = 0x60000020  # code | execute | read


def make_unwind_info() -> tuple[bytes, tuple[tuple[int, int, int], ...]]:
    # local_projection_builder: eight nonvolatile pushes and 0x48 stack bytes.
    first = bytes(
        [
            0x01,
            0x10,
            0x09,
            0x00,
            0x10,
            0x82,
            0x0C,
            0x30,
            0x0B,
            0x50,
            0x0A,
            0x70,
            0x09,
            0x60,
            0x08,
            0xC0,
            0x06,
            0xD0,
            0x04,
            0xE0,
            0x02,
            0xF0,
            0x00,
            0x00,
        ]
    )
    # checkbox_nearsnap_wrapper: six nonvolatile pushes, 0x78 stack bytes,
    # and XMM6 saved at RSP+0x60.
    second = bytes(
        [
            0x01,
            0x11,
            0x09,
            0x00,
            0x11,
            0x68,
            0x06,
            0x00,
            0x0C,
            0xE2,
            0x08,
            0x30,
            0x07,
            0x50,
            0x06,
            0x70,
            0x05,
            0x60,
            0x04,
            0xE0,
            0x02,
            0xF0,
            0x00,
            0x00,
        ]
    )
    third = bytes([0x01, 0x04, 0x01, 0x00, 0x04, 0x32, 0x00, 0x00])
    fourth = bytes([0x01, 0x09, 0x01, 0x00, 0x09, 0x02, 0x00, 0x00])

    unwind_rva = 0x79AB0
    blob = first + second + third + fourth
    functions = (
        (0x79010, 0x7950A, unwind_rva),
        (0x79510, 0x796E0, unwind_rva + len(first)),
        (0x796E0, 0x79732, unwind_rva + len(first) + len(second)),
        (
            0x79732,
            0x79769,
            unwind_rva + len(first) + len(second) + len(third),
        ),
    )
    return blob, functions


def install_unwind_metadata(data: bytearray, layout: PeLayout) -> None:
    unwind_blob, functions = make_unwind_info()
    unwind_rva = functions[0][2]
    unwind_raw = layout.rva_to_raw(unwind_rva)
    if any(data[unwind_raw : unwind_raw + len(unwind_blob)]):
        raise RuntimeError("Unwind-data target is not empty")
    data[unwind_raw : unwind_raw + len(unwind_blob)] = unwind_blob

    pdata = layout.section(".pdata")
    if pdata.virtual_size % 12:
        raise RuntimeError("Existing exception table has an invalid size")
    append_raw = pdata.raw_offset + pdata.virtual_size
    entries = b"".join(struct.pack("<III", *item) for item in functions)
    if append_raw + len(entries) > pdata.raw_offset + pdata.raw_size:
        raise RuntimeError("No room for patch-section exception entries")
    if any(data[append_raw : append_raw + len(entries)]):
        raise RuntimeError("Exception-table padding is not empty")
    data[append_raw : append_raw + len(entries)] = entries
    pdata.virtual_size += len(entries)
    layout.set_directory(3, pdata.rva, pdata.virtual_size)

    patch = layout.section(".pu092")
    patch.virtual_size = max(patch.virtual_size, unwind_rva + len(unwind_blob) - patch.rva)


def rename_patch_section(layout: PeLayout) -> None:
    patch = layout.section(".pu092")
    layout.data[patch.header : patch.header + 8] = b".pucode\0"


def utf16z(value: str) -> bytes:
    return value.encode("utf-16le") + b"\0\0"


def pad4(value: bytes) -> bytes:
    return value + b"\0" * ((-len(value)) & 3)


def version_block(
    key: str,
    value: bytes = b"",
    children: bytes = b"",
    *,
    value_length: int = 0,
    text: bool = False,
) -> bytes:
    body = pad4(struct.pack("<HHH", 0, value_length, int(text)) + utf16z(key))
    body += pad4(value)
    body += children
    result = bytearray(body)
    struct.pack_into("<H", result, 0, len(result))
    return bytes(result)


def string_block(key: str, value: str) -> bytes:
    encoded = utf16z(value)
    return version_block(
        key,
        encoded,
        value_length=len(encoded) // 2,
        text=True,
    )


def build_version_blob() -> bytes:
    major, minor, patch, build = VERSION_TUPLE
    version_ms = (major << 16) | minor
    version_ls = (patch << 16) | build
    fixed = struct.pack(
        "<13I",
        0xFEEF04BD,
        0x00010000,
        version_ms,
        version_ls,
        version_ms,
        version_ls,
        0x0000003F,
        0,
        0x00040004,
        2,
        0,
        0,
        0,
    )
    strings = b"".join(
        string_block(key, value)
        for key, value in (
            ("CompanyName", "Ultimate Universe"),
            (
                "FileDescription",
                "Parallel Utilities for Workers & Resources: Soviet Republic",
            ),
            ("FileVersion", "1.1.0.0"),
            ("InternalName", "ParallelUtilities"),
            ("LegalCopyright", "Copyright (C) 2026 Ultimate Universe"),
            ("OriginalFilename", "ParallelUtilities.dll"),
            ("ProductName", "Parallel Utilities"),
            ("ProductVersion", "1.1.0.0"),
        )
    )
    string_table = version_block("040904B0", children=strings, text=True)
    string_file_info = version_block(
        "StringFileInfo", children=string_table, text=True
    )
    translation = version_block(
        "Translation",
        struct.pack("<HH", 0x0409, 0x04B0),
        value_length=4,
    )
    var_file_info = version_block("VarFileInfo", children=translation, text=True)
    return version_block(
        "VS_VERSION_INFO",
        fixed,
        string_file_info + var_file_info,
        value_length=len(fixed),
    )


def install_version_resource(data: bytearray, layout: PeLayout) -> None:
    resource = layout.section(".rsrc")
    version = build_version_blob()
    blob_offset = 88
    content = bytearray(blob_offset + len(version))

    # Root -> RT_VERSION (16) -> resource 1 -> en-US (0x0409) -> data.
    struct.pack_into("<IIHHHH", content, 0, 0, RELEASE_TIMESTAMP, 0, 0, 0, 1)
    struct.pack_into("<II", content, 16, 16, 0x80000000 | 24)
    struct.pack_into("<IIHHHH", content, 24, 0, RELEASE_TIMESTAMP, 0, 0, 0, 1)
    struct.pack_into("<II", content, 40, 1, 0x80000000 | 48)
    struct.pack_into("<IIHHHH", content, 48, 0, RELEASE_TIMESTAMP, 0, 0, 0, 1)
    struct.pack_into("<II", content, 64, 0x0409, 72)
    struct.pack_into(
        "<IIII",
        content,
        72,
        resource.rva + blob_offset,
        len(version),
        1200,
        0,
    )
    content[blob_offset:] = version

    if len(content) > resource.raw_size:
        raise RuntimeError("Version resource exceeds .rsrc capacity")
    start = resource.raw_offset
    data[start : start + resource.raw_size] = content.ljust(resource.raw_size, b"\0")
    resource.virtual_size = len(content)
    layout.set_directory(2, resource.rva, len(content))


def pe_checksum(data: bytearray, checksum_offset: int) -> int:
    struct.pack_into("<I", data, checksum_offset, 0)
    total = 0
    index = 0
    while index + 1 < len(data):
        total = (total + data[index] + (data[index + 1] << 8)) & 0xFFFFFFFF
        total = (total & 0xFFFF) + (total >> 16)
        index += 2
    if index < len(data):
        total = (total + data[index]) & 0xFFFFFFFF
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return ((total & 0xFFFF) + len(data)) & 0xFFFFFFFF


def finalize_checksum(data: bytearray, layout: PeLayout) -> int:
    checksum_offset = layout.optional + 64
    checksum = pe_checksum(data, checksum_offset)
    struct.pack_into("<I", data, checksum_offset, checksum)
    return checksum


def build() -> bytes:
    baseline = BASELINE.read_bytes()
    actual = sha256_bytes(baseline)
    if actual != EXPECTED_BASELINE_SHA256:
        raise RuntimeError(f"Unexpected functional-core SHA-256: {actual}")

    data = bytearray(baseline)
    layout = PeLayout(data)
    replace_release_metadata(data, layout)
    refresh_lifecycle_helper(data, layout)
    separate_patch_state(data, layout)
    install_unwind_metadata(data, layout)
    rename_patch_section(layout)
    install_version_resource(data, layout)
    checksum = finalize_checksum(data, layout)
    if not checksum:
        raise RuntimeError("PE checksum is zero")
    return bytes(data)


def main() -> None:
    if BUILD_DIR.exists():
        shutil.rmtree(BUILD_DIR)
    BUILD_DIR.mkdir(parents=True)
    output = build()
    OUTPUT_DLL.write_bytes(output)
    print(f"Built: {OUTPUT_DLL}")
    print(f"SHA-256: {sha256_bytes(output)}")


if __name__ == "__main__":
    main()
