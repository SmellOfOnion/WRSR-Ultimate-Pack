#!/usr/bin/env python3
"""Focused PE verifier for Pedestrian Lamp Direction release DLLs."""
from __future__ import annotations
import hashlib
import struct
import sys
from pathlib import Path

IMAGE_FILE_DLL = 0x2000
IMAGE_SCN_MEM_EXECUTE = 0x20000000
IMAGE_SCN_MEM_WRITE = 0x80000000
HIGH_ENTROPY_VA = 0x0020
DYNAMIC_BASE = 0x0040
NX_COMPAT = 0x0100


def u16(data, off): return struct.unpack_from('<H', data, off)[0]
def u32(data, off): return struct.unpack_from('<I', data, off)[0]
def u64(data, off): return struct.unpack_from('<Q', data, off)[0]

def pe_checksum(data: bytes, checksum_off: int) -> int:
    b = bytearray(data)
    b[checksum_off:checksum_off + 4] = b'\0\0\0\0'
    total = 0
    end = len(b) - (len(b) % 2)
    for i in range(0, end, 2):
        total += b[i] | (b[i + 1] << 8)
        total = (total & 0xFFFF) + (total >> 16)
    if len(b) & 1:
        total += b[-1]
        total = (total & 0xFFFF) + (total >> 16)
    total = (total & 0xFFFF) + (total >> 16)
    return (total + len(b)) & 0xFFFFFFFF

def main() -> int:
    path = Path(sys.argv[1] if len(sys.argv) > 1 else '../ModFiles/plugins/PedestrianLampDirection.dll')
    data = path.read_bytes()
    errors = []
    checks = []
    def check(label, ok, detail=''):
        checks.append((label, bool(ok), detail))
        if not ok: errors.append(label)

    check('DOS MZ header', data[:2] == b'MZ')
    if errors:
        for label, ok, detail in checks: print(('PASS' if ok else 'FAIL'), label, detail)
        return 1

    pe = u32(data, 0x3C)
    check('PE signature', data[pe:pe+4] == b'PE\0\0')
    machine = u16(data, pe + 4)
    sections_count = u16(data, pe + 6)
    opt_size = u16(data, pe + 20)
    characteristics = u16(data, pe + 22)
    opt = pe + 24
    magic = u16(data, opt)
    checksum_off = opt + 64
    checksum_header = u32(data, checksum_off)
    dll_chars = u16(data, opt + 70)
    number_dirs = u32(data, opt + 108)
    dirs = []
    for i in range(min(number_dirs, 16)):
        dirs.append((u32(data, opt + 112 + i*8), u32(data, opt + 116 + i*8)))
    while len(dirs) < 16: dirs.append((0,0))

    check('AMD64 machine', machine == 0x8664, hex(machine))
    check('PE32+ optional header', magic == 0x20B, hex(magic))
    check('DLL characteristic', bool(characteristics & IMAGE_FILE_DLL))
    check('normal import directory', dirs[1] != (0,0), str(dirs[1]))
    check('VERSIONINFO/resource directory', dirs[2] != (0,0), str(dirs[2]))
    check('x64 exception/unwind directory', dirs[3] != (0,0), str(dirs[3]))
    check('base relocation directory', dirs[5] != (0,0), str(dirs[5]))
    check('debug directory absent', dirs[6] == (0,0), str(dirs[6]))
    check('CLR header absent', dirs[14] == (0,0), str(dirs[14]))
    check('HIGH_ENTROPY_VA', bool(dll_chars & HIGH_ENTROPY_VA), hex(dll_chars))
    check('DYNAMIC_BASE / ASLR', bool(dll_chars & DYNAMIC_BASE), hex(dll_chars))
    check('NX_COMPAT / DEP', bool(dll_chars & NX_COMPAT), hex(dll_chars))
    check('PE checksum nonzero', checksum_header != 0, hex(checksum_header))
    check('PE checksum matches', pe_checksum(data, checksum_off) == checksum_header,
          f'header={checksum_header:#x} recomputed={pe_checksum(data, checksum_off):#x}')

    section_table = opt + opt_size
    names = []
    rwx = []
    for i in range(sections_count):
        off = section_table + i * 40
        name = data[off:off+8].split(b'\0',1)[0].decode('ascii', 'replace')
        chars = u32(data, off + 36)
        names.append(name)
        if (chars & IMAGE_SCN_MEM_EXECUTE) and (chars & IMAGE_SCN_MEM_WRITE):
            rwx.append(name)
    check('no writable+executable section', not rwx, ','.join(rwx))
    check('.pdata section present', '.pdata' in names, ','.join(names))
    check('.reloc section present', '.reloc' in names, ','.join(names))
    check('.rsrc section present', '.rsrc' in names, ','.join(names))

    check('KERNEL32 import name present', b'KERNEL32.dll' in data)
    check('DisableThreadLibraryCalls import present', b'DisableThreadLibraryCalls' in data)
    for export in (b'TsmPluginApiVersion', b'TsmPluginInit', b'TsmPluginStart'):
        check(f'export {export.decode()}', export in data)
    check('embedded PDB path absent', b'.pdb' not in data.lower())
    check('VERSIONINFO product string present', 'Pedestrian Lamp Direction'.encode('utf-16le') in data)
    check('VERSIONINFO version string present', '1.0.1.0'.encode('utf-16le') in data)

    sha = hashlib.sha256(data).hexdigest()
    for label, ok, detail in checks:
        suffix = f' — {detail}' if detail else ''
        print(f'{"PASS" if ok else "FAIL"}: {label}{suffix}')
    print(f'SHA-256: {sha}')
    return 1 if errors else 0

if __name__ == '__main__':
    raise SystemExit(main())
