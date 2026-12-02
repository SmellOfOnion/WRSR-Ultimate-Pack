# Technical reference

## Target

Factory Connections Enhanced 1.0.0 targets Workers & Resources: Soviet Republic 1.1.1.13.

Verified executable SHA-256:

```text
296644a9f207d609031fc2ae73fed2dcb34619a1d55a35d1c7b51965ce6841b8
```

The plugin modifies the native factory-connection construction workflow. It adds no assets, network type, configuration file, background worker, or persistent save data.

## Runtime hooks

| WRSR function | RVA | Purpose |
| --- | ---: | --- |
| `FUN_1403D6C90` | `0x3D6C90` | Resume construction from a free factory endpoint. |
| `FUN_1403D6E70` | `0x3D6E70` | Factory construction scope, staged-route validation and endpoint collapse. |
| `FUN_1403D00F0` | `0x3D00F0` | Road construction scope for factory crossings. |
| `FUN_1403D68B0` | `0x3D68B0` | Pedestrian construction scope for factory crossings. |
| `FUN_140569D70` | `0x569D70` | Scoped infrastructure collision query. |

Validated native calls:

- `FUN_14051D160` (`0x51D160`) — route validation.
- `FUN_14053E630` (`0x53E630`) — path merge.
- `FUN_1405518B0` (`0x5518B0`) — path-world refresh.

All targets are checked against the expected 1.1.1.13 code shape before hooks are installed. Validation failure stops initialization before game memory is patched.

## Staged routing

The native factory-construction rule expects a direct building-to-building route. The plugin permits a route to end at a free factory endpoint, then permits a later section to resume from that endpoint.

When a resumed endpoint becomes an unbound degree-2 continuation with compatible incident factory segments, the native path merge is used to remove the staging node. The plugin does not split existing completed factory connections to create routing points. This is required to keep completed routes compatible with WRSR systems that depend on direct factory-connection adjacency.

## Road and pedestrian crossings

Crossing suppression is active only during the current construction action and only on the calling thread.

- During road or pedestrian construction, the spatial query ignores the exact live factory-connection world.
- During factory construction, it ignores the exact live road and pedestrian worlds.

The bypass does not create graph adjacency between the networks. Factory-to-factory, rail, utility, building, terrain and slope validation remains handled by WRSR.

## Loader interface

The DLL exports the Tesmio API 4-compatible plugin lifecycle used by Republic Mod Loader's compatibility host. The adjacent `.rml.json` manifest provides the RML-facing identity `ultimate-universe.factory-connections-enhanced` and declares loader API 1 and WRSR 1.1.1.13 support.
