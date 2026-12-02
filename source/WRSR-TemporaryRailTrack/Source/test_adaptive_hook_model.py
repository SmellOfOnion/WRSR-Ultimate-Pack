#!/usr/bin/env python3
"""Behavioural model tests for the v1.1.1 adaptive HookCode policy."""

from __future__ import annotations

from dataclasses import dataclass
import struct


LOW = 0x10000
HIGH = 0x00007FFFFFFFFFFF


@dataclass(frozen=True)
class Decision:
    accepted: bool
    mode: str = ""
    kind: str = ""
    prior: int = 0


def valid_destination(prior: int, target: int, length: int, detour: int) -> bool:
    if not LOW <= prior <= HIGH:
        return False
    if prior == detour:
        return False
    if target <= prior < target + length:
        return False
    return True


def classify(
    entry: bytes,
    native: bytes,
    target: int,
    detour: int,
    slots: dict[int, int] | None = None,
) -> Decision:
    slots = slots or {}
    length = len(native)
    if not 5 <= length <= 64 or len(entry) < length:
        return Decision(False)
    if entry[:length] == native:
        return Decision(True, "native", "native", target)

    prior = 0
    mode = ""
    kind = ""
    if entry[:2] == b"\xff\x25" and length >= 14:
        displacement = struct.unpack_from("<i", entry, 2)[0]
        if displacement == 0:
            prior = struct.unpack_from("<Q", entry, 6)[0]
            mode, kind = "copy", "FF25 inline absolute"
        else:
            slot = target + 6 + displacement
            prior = slots.get(slot, 0)
            mode, kind = "direct", "FF25 RIP-slot direct"
    elif entry[0] == 0xE9:
        prior = target + 5 + struct.unpack_from("<i", entry, 1)[0]
        mode, kind = "direct", "E9 direct"
    elif entry[0] == 0xEB:
        prior = target + 2 + struct.unpack_from("<b", entry, 1)[0]
        mode, kind = "direct", "EB direct"
    elif length >= 12 and entry[:2] == b"\x48\xb8" and entry[10:12] in (
        b"\xff\xe0",
        b"\x50\xc3",
    ):
        prior = struct.unpack_from("<Q", entry, 2)[0]
        mode, kind = "copy", "RAX absolute"
    elif (
        length >= 13
        and entry[:2] == b"\x49\xba"
        and entry[10:13] == b"\x41\xff\xe2"
    ):
        prior = struct.unpack_from("<Q", entry, 2)[0]
        mode, kind = "copy", "R10 absolute"
    elif (
        length >= 13
        and entry[:2] == b"\x49\xbb"
        and entry[10:13] == b"\x41\xff\xe3"
    ):
        prior = struct.unpack_from("<Q", entry, 2)[0]
        mode, kind = "copy", "R11 absolute"
    else:
        return Decision(False)

    if not valid_destination(prior, target, length, detour):
        return Decision(False)
    return Decision(True, mode, kind, prior)


def padded(stub: bytes, length: int = 20) -> bytes:
    return stub + b"\x90" * (length - len(stub))


def run() -> None:
    target = 0x00007FF601B09070
    prior = 0x00007FFC72BB3ED0
    detour = 0x00007FFC70004000
    native = bytes.fromhex(
        "40 57 48 83 ec 30 48 c7 44 24 20 fe ff ff ff 48 89 5c 24 50"
    )

    assert classify(native, native, target, detour).mode == "native"

    ff25 = padded(b"\xff\x25\0\0\0\0" + struct.pack("<Q", prior))
    result = classify(ff25, native, target, detour)
    assert (result.accepted, result.mode, result.prior) == (True, "copy", prior)

    slot = target - 0x180
    displacement = slot - (target + 6)
    ff25_slot = padded(b"\xff\x25" + struct.pack("<i", displacement))
    result = classify(ff25_slot, native, target, detour, {slot: prior})
    assert (result.accepted, result.mode, result.prior) == (True, "direct", prior)

    for destination in (target - 0x2000, target + 0x3000):
        e9 = padded(b"\xe9" + struct.pack("<i", destination - (target + 5)))
        result = classify(e9, native, target, detour)
        assert (result.accepted, result.mode, result.prior) == (
            True,
            "direct",
            destination,
        )

    eb_destination = target - 0x40
    eb = padded(b"\xeb" + struct.pack("<b", eb_destination - (target + 2)))
    assert classify(eb, native, target, detour).prior == eb_destination

    stubs = (
        b"\x48\xb8" + struct.pack("<Q", prior) + b"\xff\xe0",
        b"\x48\xb8" + struct.pack("<Q", prior) + b"\x50\xc3",
        b"\x49\xba" + struct.pack("<Q", prior) + b"\x41\xff\xe2",
        b"\x49\xbb" + struct.pack("<Q", prior) + b"\x41\xff\xe3",
    )
    for stub in stubs:
        result = classify(padded(stub), native, target, detour)
        assert (result.accepted, result.mode, result.prior) == (True, "copy", prior)

    assert not classify(padded(b"\xcc" * 14), native, target, detour).accepted
    assert not classify(
        padded(b"\xff\x25\0\0\0\0" + struct.pack("<Q", detour)),
        native,
        target,
        detour,
    ).accepted
    assert not classify(
        padded(b"\xff\x25\0\0\0\0" + struct.pack("<Q", target + 8)),
        native,
        target,
        detour,
    ).accepted
    assert not classify(
        padded(b"\xff\x25\0\0\0\0" + struct.pack("<Q", 0x1234)),
        native,
        target,
        detour,
    ).accepted
    assert not classify(
        padded(b"\xff\x25\0\0\0\0" + struct.pack("<Q", HIGH + 1)),
        native,
        target,
        detour,
    ).accepted
    assert not classify(ff25_slot, native, target, detour, {}).accepted

    print("adaptive hook model: 16 native/detour/refusal cases passed")


if __name__ == "__main__":
    run()
