# Road Lamp Direction

Road Lamp Direction is a plugin mod for **Workers & Resources: Soviet Republic** that changes which side of a supported existing lit road carries its street lamps without changing traffic direction.

Current version: **1.1.0**
Steam Workshop ID: **3780739284**

* [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3780739284)
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749)

## Features

* Adds a dedicated **Road Lamp Direction** tool beside the native one-way controls.
* Changes lamp orientation on supported existing road sections that already have street lamps.
* Leaves traffic direction unchanged.
* Uses the normal green road preview without displaying one-way arrows for this tool.
* Requires no DLC.

## Requirements

* **Workers & Resources: Soviet Republic v1.1.1.13** on 64-bit Windows.
* **Republic Mod Loader**.

## Installation

1. Subscribe to **Road Lamp Direction** on the Steam Workshop.
2. Install and run **Republic Mod Loader**.
3. Ensure `RoadLampDirection.dll` and `RoadLampDirectionOverlay.dll` are enabled in RML, then launch WRSR through RML.

## Usage

Open the road construction tools and select **Road Lamp Direction** beside the one-way controls. Hover a supported existing road section with street lamps and click to apply the lamp orientation. Apply the tool from the opposite direction to move the lamps to the other side.

The selected road is highlighted green. One-way arrows are filtered from this preview because the tool does not alter traffic flow. Roads without street lamps are ignored.

## Compatibility and safety

Road Lamp Direction v1.1.0 targets WRSR v1.1.1.13. Both included plugin DLLs are required and should be enabled together.

The plugin validates the required executable targets before activating. If the expected game layout is not recognised, the tool refuses to activate. A future WRSR executable update may require a compatibility update.

Back up important republics before using plugin mods.

## Troubleshooting

If the tool is missing or its preview still contains one-way arrows:

1. Confirm the Road Lamp Direction Workshop item is subscribed and fully downloaded.
2. Confirm both `RoadLampDirection.dll` and `RoadLampDirectionOverlay.dll` are enabled in Republic Mod Loader.
3. Fully restart RML and WRSR, then launch the game through RML again.
4. If the problem remains, enable **Detailed Diagnostic Logging** in RML, reproduce the issue, create a support archive, and attach it to a [GitHub issue](https://github.com/Ultimate-Universe/WRSR-RoadLampDirection/issues).

## Source and building

The reproducible release builder, verifier, readable overlay implementation, and technical notes are in `Source/`.

See:

* [`Source/BUILD.md`](Source/BUILD.md)
* [`Source/TECHNICAL_NOTES.md`](Source/TECHNICAL_NOTES.md)

## License

The plugin source code is distributed under the GNU General Public License version 3. See [`LICENSE`](LICENSE).

The toolbar image contains game-derived visual material and remains subject to the rights of its original rights holders; it is not relicensed by the GPL.

This project is not affiliated with 3DIVISION or Hooded Horse.
