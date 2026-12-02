# Pedestrian Lamp Direction

Pedestrian Lamp Direction is a plugin mod for **Workers & Resources: Soviet Republic** that changes which side of an existing illuminated pedestrian pathway carries its lamps.

**Current version:** 1.0.1  
**Steam Workshop ID:** 3793404953

- [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3793404953)
- [GitHub repository](https://github.com/Ultimate-Universe/WRSR-PedestrianLampDirection)
- [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749)

## Features

- Adds a dedicated **Change Lamp Direction** tool to the pedestrian-path construction menu.
- Changes lamp orientation with a single click on a supported existing illuminated pathway.
- Supports the native asphalt-with-lamps and brick-with-lamps pedestrian pathways.
- Leaves the pathway itself intact and does not create a replacement route.
- Ignores unlit and unsupported pedestrian paths.
- Requires no DLC.

## Requirements

- Workers & Resources: Soviet Republic **v1.1.1.13** on 64-bit Windows.
- [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).

A separate TesmioLoader installation is not required when the mod is run through Republic Mod Loader.

## Installation

1. Subscribe to Pedestrian Lamp Direction on the Steam Workshop.
2. Install and run Republic Mod Loader.
3. Ensure `PedestrianLampDirection.dll` is enabled in RML.
4. Launch Workers & Resources through RML.

## Usage

Open the pedestrian pathway construction menu and select **Change Lamp Direction**.

Click an existing illuminated asphalt or brick pedestrian pathway. The lamps move to the opposite side of that path segment. Click the same segment again to change them back.

The tool is intentionally single-click; it does not use the normal click-and-drag pathway construction interface.

## Compatibility and safety

Pedestrian Lamp Direction v1.0.1 targets WRSR v1.1.1.13. The toolbar leaf uses a private command name that vanilla WRSR construction dispatch does not recognize, so the mod no longer hooks the shared pedestrian-action function used by Factory Connections Enhanced. Direct single-click handling remains on RML's chain-managed construction-frame path.

The v1.0.1 patch specifically removes the load-order-sensitive `SOVIET64.exe+0x3D68B0` hook that could cause RML's fail-closed bootstrap to abort when Factory Connections Enhanced loaded after Pedestrian Lamp Direction.

The plugin does not add custom save data. Back up important republics before using plugin mods.

## Troubleshooting

If **Change Lamp Direction** is missing or does not change a lit path:

1. Confirm the Workshop item is subscribed and fully downloaded.
2. Confirm `PedestrianLampDirection.dll` is enabled in Republic Mod Loader.
3. Confirm the game version is WRSR v1.1.1.13.
4. Fully restart RML and WRSR.
5. Confirm `plugins/PedestrianLampDirection.rml.json` exists beside the DLL. v1.0.1 uses this sidecar to publish the RML identity `ultimate-universe.pedestrianlampdirection`; if RML instead shows a synthetic `tesmio.pedestrianlampdirection` ID, the sidecar is missing from the installed Workshop content.
6. If the problem remains, enable **Detailed Diagnostic Logging** in RML, reproduce the problem, and attach the runtime/session logs or support archive to a [GitHub issue](https://github.com/Ultimate-Universe/WRSR-PedestrianLampDirection/issues).

## Source and building

The complete maintained source, build script, release verifier and technical notes are in `Source/`.

See:

- [`Source/BUILD.md`](Source/BUILD.md)
- [`Source/TECHNICAL_NOTES.md`](Source/TECHNICAL_NOTES.md)
- [`Source/RELEASE_VERIFICATION.md`](Source/RELEASE_VERIFICATION.md)

## License

The plugin source code is distributed under the **GNU General Public License version 3**. See [`LICENSE`](LICENSE).

The toolbar icon contains game-derived visual material from Workers & Resources: Soviet Republic and remains subject to the rights of its original rights holders; it is not relicensed by the GPL.

This project is not affiliated with 3DIVISION or Hooded Horse.

## Port note
Ported to WRSR 1.1.1.13 (four function addresses re-derived, vanilla prologue bytes verified; logic unchanged) with AI assistance (Claude). Original author: Ultimate-Universe, GPL-3.0. Statically checked only; not yet tested in game.

