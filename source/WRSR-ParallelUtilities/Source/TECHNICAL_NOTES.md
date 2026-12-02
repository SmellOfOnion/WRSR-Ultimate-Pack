# Parallel Utilities v1.1.0 technical notes

## Compatibility target

- Game: Workers & Resources: Soviet Republic 1.1.1.13
- Executable SHA-256 marker: `4df5fbec` … `2125` (SOVIET64.exe 1.1.1.13, 10 308 096 bytes)
- TesmioLoader plugin API: 4
- Architecture: native Windows x64

## Verified WRSR targets

| Target | 1.1.1.13 RVA |
|---|---:|
| Construction frame | `0x2F0E90` |
| Generic checkbox renderer | `0x395630` |
| Pipeline placement | `0x3AEF10` |
| Water/sewage placement | `0x3B18C0` |
| Heating placement | `0x3B45D0` |
| Underground HV placement | `0x3B6450` |
| Overhead HV placement | `0x3B7DE0` |
| Overhead LV placement | `0x3B8B20` |
| Underground LV placement | `0x3B9480` |
| Live route endpoint builder | `0x4FCA80` |
| Route validation | `0x51D0F0` |

Each preferred RVA is validated against the expected native prologue/signature. The plugin retains unique signature scanning where implemented and refuses an unfamiliar or ambiguous target rather than patching blindly.

## Badge lifecycle

The Infrastructure-mode badge is returned by C3D's managed texture system and is borrowed rather than owned by the plugin. Parallel Utilities never calls the game's texture-free routine for this shared object.

The cached reference and acquisition-attempt flag are invalidated when any of the following changes:

- F4 guide mode.
- Construction/world-controller identity.
- C3D renderer identity.
- Managed texture-manager identity.

The next safe Infrastructure-mode checkbox draw reacquires `editor/ico_bottom_nearsnap.png` from the current manager. If acquisition is unavailable, the ordinary checkbox is drawn without the badge.

## Plugin coexistence

The construction-frame target may already be detoured by another TesmioLoader plugin. Parallel Utilities validates and chains the effective prior hook where supported. It does not intentionally overwrite an unfamiliar detour.

## DLC independence

Core behaviour depends on shared game placement, UI and C3D systems. The near-snap icon is present in the project's pre-DLC `media_soviet` reference set. No DLC-specific asset, object, research ID or entitlement state is required.

## PE layout

The release separates mutable state from patch code:

- `.data` — read/write, non-executable state.
- `.pucode` — read/execute patch code and read-only strings.
- `.pdata` — complete x64 runtime-function entries, including the patch routines that modify stack state.
- `.rsrc` — Windows file/product version metadata only.

No section is both writable and executable.

## Port to 1.1.1.13 (binary patch)

The 1.1.1.13 release moved the native functions above. This port was made by patching the released
`ParallelUtilities.dll` directly (no author-written source for the DLL is available in this repository):

- the 11 preferred RVAs and the generic-checkbox/construction-frame RVAs were replaced (old 1.1.1.9 -> new 1.1.1.13);
  each new address was found by matching the plugin's own expected prologue bytes against the new executable;
- the 24-byte path-point vector helper (preferred RVA `0x21D5A0` -> `0x21D590`) and its byte-compare rows were shifted;
  the plugin's own nearest-match scan would also have found it;
- the engine-side function at `C3DDLL64.dll + 0x80910` (key binding check) is unchanged and its bytes still match;
- the PE checksum was recomputed. Static check: all 25 byte-compare rows agree with the new executable.

Not yet tested in game. Modified with AI assistance (Claude); original author: Ultimate-Universe, GPL-3.0.
