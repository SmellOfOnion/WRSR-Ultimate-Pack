# WRSR 1.1.1.13 hook map

All addresses are RVAs from the loaded `SOVIET64.exe` base. Version 1.1.1
routes every fixed code-hook installation through the plugin-private adaptive
API proxy described in
[`../Docs/ADAPTIVE_HOOK_COMPATIBILITY.md`](../Docs/ADAPTIVE_HOOK_COMPATIBILITY.md).

| Kind | Purpose | WRSR 1.1.1.13 RVA | Validated bytes |
|---|---|---:|---:|
| Code hook | Railway submenu insertion | `0x449000` | 20 |
| Code hook | Generic vector push used by submenu setup | `0x01DE20` | 14 |
| Code hook | GUI texture finalisation | `0x296090` | 16 |
| Code hook | Native tool command mapping | `0x213050` | 21 |
| Code hook | Speed gateway | `0x3BCE90` | 21 |
| Code hook | Railway submenu path | `0x2126D0` | 20 |
| Code hook | Temporary-track cost lookup | `0x3BECD0` | 20 |
| Code hook | Rail descriptor setup | `0x4C3FD0` | 16 |
| Code hook | Operational render filter | `0x3CA6A0` | 16 |
| Code hook | Construction resources | `0x4C70F0` | 15 |
| Code hook | Rail mesh/material path | `0x54C1F0` | 18 |
| Code hook | Planner preview path | `0x526BD0` | 17 |
| Code hook | Operational railway path | `0x527CB0` | 20 |
| Code hook | Native upgrade compatibility | `0x4FA900` | 18 |
| Direct call | Native resource/descriptor lookup | `0x2AA7B0` | 20 |
| Identity seam | Render identity return-address check | `0x2DA596` | n/a |

## Speed gateway

The 1.1.1.13 prologue is:

```text
0F B6 44 24 28 F3 0F 10 15 2F DD 54 00 F3 0F 10 0D BF D0 54 00
```

The two RIP-relative operands are build-specific. The startup audit and the
actual hook descriptor both use the current bytes above.

## Loader contract

`TsmPluginApiVersion` returns `4`. `TsmPluginInit` and `TsmPluginStart` require
host API 4, matching the current TesmioLoader contract used by the release.

## Failure policy

The separate temporary-rail tool is only exposed after mandatory subtype-3
speed, cost, planner, path-identity and rendering support is installed. Every
code entry must have its native signature or a recognised, validated existing
detour. An unknown modification or missing mandatory hook leaves the tool
inactive, logs the exact hook name and does not modify that entry.

The command-alias and localisation hooks are import-table hooks and naturally
chain through TesmioLoader's current IAT target. The optional
localisation-length import has no slot in the 1.1.1.9 C3D import set; the
primary localisation-string hook remains authoritative.


## Port to 1.1.1.13 (2026-11)

The released DLL was patched in place (no rebuild: the original gcc/binutils toolchain was not available). All hook RVAs above are the 1.1.1.13 values; return-address seams moved 0x2DA616 to 0x2DA596 and 0x3C43AE to 0x3C438E. Compare rows were re-derived from the 1.1.1.13 executable. Not yet tested in game.
