# Technical Notes

## Release target

Pedestrian Lamp Direction v1.0.1 targets the exact WRSR v1.1.1.13 executable used during development:

```text
SOVIET64.exe SHA-256
296644a9f207d609031fc2ae73fed2dcb34619a1d55a35d1c7b51965ce6841b8
```

The plugin is intentionally narrow and fails closed when its required 1.1.1.9 entry points do not match either the verified vanilla bytes or an RML-managed hook entry.

## Gameplay design

The tool does not invoke WRSR's ordinary pedestrian construction/conversion planner.

The custom toolbar descriptor is cloned from the native `pedestrianway_cancel` descriptor only as a layout/visual donor, then its command-name field is replaced with the private identifier `pedestrian_lamp_direction_tool`. The 1.1.1.9 construction frame dispatches only recognized pedestrian command names, so the private leaf receives no native cancel/delete or route/conversion action.

A fresh left click is handled from the construction-frame chain:

1. Read the current world cursor and live pedestrian manager.
2. Query WRSR's nearest pedestrian segment routine.
3. Require pedestrian manager system type `4`.
4. Require segment subtype `2` and native variant `0` (asphalt) or `1` (brick).
5. Require valid native endpoints.
6. Call WRSR's native segment-reversal routine.

This changes the segment's internal orientation. WRSR's own pedestrian decoration logic derives lamp placement from that local orientation, so the existing lamps move to the opposite side without the plugin moving individual lamp objects or storing a separate lamp-side table.

## Verified 1.1.1.9 seams

| Purpose | RVA |
| --- | ---: |
| Tool resource / menu finalisation | `0x296110` |
| Construction frame | `0x2F0F10` |
| Native segment reversal | `0x4FA070` |
| Native nearest-path query | `0x569D70` |
| QWORD vector push helper | `0x0B0E90` |

The runtime also uses the current main-object world-cursor and pedestrian-manager members identified in the 1.1.1.9 decompile.

## Compatibility

All inline patches are requested through the Tesmio API 4 compatibility host supplied by RML. If an entry is already represented by RML's canonical `FF 25` absolute-jump publication form, the plugin lets RML validate and return the previous effective owner as its continuation instead of overwriting it.

This is particularly important for `0x2F0F10`, which is also used by ForceNodes, Parallel Utilities and Enhanced Storage Management.

v1.0.1 deliberately no longer hooks `0x3D68B0`, the shared pedestrian-action function also used by Factory Connections Enhanced.

## UI

The custom leaf is inserted into the pedestrian tool row containing the native illuminated asphalt/brick pathway tools.

The tooltip uses a private text ID resolved by a chainable `C3D_LANGUAGE::GetString` IAT hook and displays:

```text
Change Lamp Direction
```

The icon is loaded from Workshop item `3793404953`:

```text
workshop_wip/3793404953/editor/tool_pedestrian_lampside.png
```

## Save data

The plugin does not define or serialize custom save data. The operation changes native path state only.

## DLC independence

Core functionality uses the base pedestrian path manager, native illuminated pedestrian path descriptors and generic construction/UI systems. It does not require DLC-specific objects, IDs, research, assets or entitlement state and does not alter or bypass DLC ownership checks.

The retained pre-DLC `media_soviet` reference snapshot contains both native illuminated pedestrian toolbar images (`tool_pedestrianway_aphalt_lamps.png` and `tool_pedestrianway_brick_lamps.png`), and the 1.1.1.9 decompile shows the relevant pedestrian path/tool code on the ordinary pedestrian system path rather than a DLC-gated subsystem.

## Supported scope

v1.0.1 intentionally supports only the native surface pedestrian pathways with lamps:

- asphalt with lamps — subtype `2`, variant `0`;
- brick with lamps — subtype `2`, variant `1`.

Unknown or unsupported targets are no-ops rather than guessed conversions.


## v1.0.1 load-order compatibility fix

The v1.0.0/test2 mechanics used a native `pedestrianway_cancel` descriptor as the toolbar carrier and suppressed its execution by hooking `FUN_1403d68b0` (`SOVIET64.exe+0x3D68B0`). That worked when Factory Connections Enhanced already owned the seam, because Pedestrian Lamp Direction could chain on top. In the reverse order, FCE v1.0.0 expected vanilla bytes and refused to install after Pedestrian Lamp Direction's detour, causing RML's fail-closed bootstrap to abort.

v1.0.1 removes ownership of `FUN_1403d68b0` entirely. The cloned descriptor's first 0x40-byte command-name field is replaced with `pedestrian_lamp_direction_tool`. The 1.1.1.9 construction-frame decompile dispatches pedestrian behavior only for recognized names such as `pedestrianway`, `pedestrianway_aphalt_lamps`, `pedestrianway_brick_lamps`, `pedestrianway_mud`, and `pedestrianway_cancel`; the private name therefore receives no native pedestrian construction/delete dispatch. The existing RML-managed construction-frame hook detects the active descriptor pointer and performs the direct nearest-segment reversal itself.
