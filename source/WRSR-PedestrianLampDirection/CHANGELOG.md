# Changelog

## 1.0.1 — 2026-08-31

Compatibility and metadata patch.

- Removed Pedestrian Lamp Direction's hook on the shared pedestrian-action function at `SOVIET64.exe+0x3D68B0`.
- Changed the custom toolbar leaf to use a private command identifier, so vanilla WRSR ignores it and the mod handles clicks directly without cancel/delete or route-planner dispatch.
- Fixes the RML fail-closed launch abort that could occur when Factory Connections Enhanced loaded after Pedestrian Lamp Direction.
- Changed the RML sidecar plugin ID to `ultimate-universe.pedestrianlampdirection`.
- Bumped Windows file/product version metadata to 1.0.1.0.

## 1.0.0 — 2026-08-31

Initial public release.

- Added the **Change Lamp Direction** pedestrian construction tool.
- Added single-click lamp-side toggling for existing native asphalt-with-lamps and brick-with-lamps pedestrian pathways.
- Unsupported and unlit pedestrian paths are ignored rather than modified.
- Uses native WRSR path orientation and RML-managed hook chaining on WRSR v1.1.1.9.
- Added the Workshop-hosted pedestrian lamp-direction toolbar icon and custom tooltip.
