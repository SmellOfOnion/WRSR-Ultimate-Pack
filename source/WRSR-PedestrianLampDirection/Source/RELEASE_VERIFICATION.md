# Release Verification — v1.0.1

## Why this patch exists

The v1.0.0 Workshop run captured in the 2026-08-31 RML diagnostics did not fail with a native WRSR access violation. RML deliberately aborted its trial process under fail-closed hook-integrity policy.

The observed order placed Pedestrian Lamp Direction before Factory Connections Enhanced. v1.0.0 had already installed an RML-managed detour on `SOVIET64.exe+0x3D68B0`. Factory Connections Enhanced v1.0.0 later requested the same pedestrian-action target while still expecting the vanilla 20-byte entry. RML correctly refused the incompatible shared-hook request; FCE returned nonzero after three hooks were already active, and RML terminated the trial process instead of continuing with a partial chain.

## v1.0.1 compatibility change

The v1.0.1 source no longer hooks `SOVIET64.exe+0x3D68B0`.

The custom toolbar descriptor is still cloned from native `pedestrianway_cancel` as a layout/visual donor, but its 0x40-byte command-name field is replaced with the private identifier `pedestrian_lamp_direction_tool`. In the WRSR 1.1.1.9 construction-frame decompile, pedestrian construction dispatch is entered only for recognized command names (`pedestrianway`, lit-path variants, `pedestrianway_mud`, `pedestrianway_cancel`, etc.). The private name therefore falls through without entering native cancel/delete or route/conversion processing.

The mod's existing construction-frame hook remains responsible for the single-click nearest-path lookup and native segment reversal. This removes the shared pedestrian-action ownership that caused the FCE load-order collision.

## Runtime validation status

The underlying direct single-click/reversal mechanics were previously validated in the v0.0.2-test2 / v1.0.0 baseline. The v1.0.1 load-order fix changes how the custom toolbar leaf is dispatched and therefore requires one live RML/WRSR validation run before publication should be considered fully verified.

Expected v1.0.1 Deep Test result:

- Pedestrian Lamp Direction should request hooks for GUI tool registration and construction frame, but **not** `SOVIET64.exe+0x3D68B0`.
- Factory Connections Enhanced should be free to install/own its pedestrian-action hook regardless of whether it starts before or after Pedestrian Lamp Direction.
- The custom `Change Lamp Direction` leaf should remain selectable and single-click flips should continue to work.
- Final RML hook-chain audit should report zero issues attributable to this interaction.

## DLC audit

- No DLC-specific object, research, entitlement flag or asset is required by the plugin core.
- Native lit pedestrian path tool assets are present in the retained pre-DLC media reference set.
- Relevant 1.1.1.9 engine paths are part of the normal pedestrian infrastructure system.

## Release DLL static verification

`PedestrianLampDirection.dll`

- SHA-256: `be4c6897e9a24b30fd2e1bd033412b2307855f752329da938d4dd5dd1c90d23b`
- PE checksum: `0x0000f5cc`
- Native AMD64 PE32+: PASS
- Normal KERNEL32 import table: PASS
- Exports `TsmPluginApiVersion`, `TsmPluginInit`, `TsmPluginStart`: PASS
- HIGH_ENTROPY_VA: PASS
- DYNAMIC_BASE / ASLR: PASS
- NX_COMPAT / DEP: PASS
- x64 exception/unwind metadata: PASS
- Base relocation directory: PASS
- Nonzero recomputed PE checksum: PASS
- Windows VERSIONINFO resource: PASS — version 1.0.1.0
- Debug directory absent: PASS
- CLR header absent: PASS
- Embedded PDB path absent: PASS
- Writable+executable sections absent: PASS

## Reproducibility check

Two consecutive clean builds with the maintained `build.sh` defaults produced byte-identical `PedestrianLampDirection.dll` files with SHA-256 `be4c6897e9a24b30fd2e1bd033412b2307855f752329da938d4dd5dd1c90d23b`.

Run `verify_release.py` against `ModFiles/plugins/PedestrianLampDirection.dll` to reproduce the static checks.
