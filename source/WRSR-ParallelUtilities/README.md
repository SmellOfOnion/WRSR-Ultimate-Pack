# Parallel Utilities

Parallel Utilities is a DLL plugin for **Workers & Resources: Soviet Republic**, loaded through [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader). It adds guided placement modes that let supported utilities follow a nearby road or an existing utility route while retaining the game's normal construction workflow.

## Features

* **Road Parallel** mode follows the horizontal shape of a nearby road.
* **Infrastructure Utilities** mode follows an existing pipe, cable or power line, including infrastructure of a different utility type.
* Guides the complete planned route, including intermediate construction nodes.
* Preserves native height transitions across generated construction nodes.
* Reduces cross-utility placement clearance while guided placement is active.
* Supports pipelines, water, sewage, heating, underground power cables and overhead power lines.
* Does not modify existing infrastructure.

Press **F4** to cycle:

`OFF → ROAD → INFRASTRUCTURE UTILITIES → OFF`

## Requirements

* Workers & Resources: Soviet Republic **1.1.1.13**
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749)
* 64-bit Windows

No WRSR DLC is required.

## Installation

1. Subscribe to [Parallel Utilities on the Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3778344530).
2. Install and run Republic Mod Loader.
3. Make sure `ParallelUtilities.dll` is enabled in RML's **Plugins** view.
4. Launch Workers & Resources: Soviet Republic through RML.

## Usage

1. Select a supported utility construction tool.
2. Press **F4** until the required guide mode is active.
3. Move the cursor close to the road or utility route you want to follow.
4. Begin placing the utility normally.
5. Move the cursor to the preferred side of the guide and complete the planned route.

The game's normal construction planner remains responsible for creating and committing the utility; Parallel Utilities guides the planned route while a guide mode is active.

## Compatibility and known limitations

Parallel Utilities targets **WRSR 1.1.1.13**.

Some curved roads can be interpreted inconsistently by the game's road-path logic. In Road Parallel mode, this can cause the construction preview to jump toward a distant part of the road or produce a long, folded or displaced route. Build to the last stable point, then complete the affected gap with Road Parallel mode turned off.

Early Start brick roads are not supported.

Back up important republics before using plugin mods.

## Troubleshooting

If the plugin does not appear or operate:

1. Confirm the Parallel Utilities Workshop item is subscribed and fully downloaded.
2. Confirm `ParallelUtilities.dll` is enabled in RML's **Plugins** view.
3. Confirm the game is being launched through Republic Mod Loader.
4. Reproduce the problem with RML's **Detailed Diagnostic Logging** enabled and include the resulting support archive or relevant logs when opening a GitHub issue.

## Source

The distributable plugin is stored under [`ModFiles/plugins`](ModFiles/plugins). Build materials are under [`Source`](Source); see [`Source/BUILDING.md`](Source/BUILDING.md) for the reproducible build process.

## Links

* [GitHub repository](https://github.com/Ultimate-Universe/WRSR-ParallelUtilities)
* [Steam Workshop item](https://steamcommunity.com/sharedfiles/filedetails/?id=3778344530)
* [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader)
* [Report an issue](https://github.com/Ultimate-Universe/WRSR-ParallelUtilities/issues)

## Licence

Parallel Utilities is distributed under the **GNU General Public License version 3**. See [`LICENSE`](LICENSE).

Workers & Resources: Soviet Republic, Steam and their respective names and assets belong to their owners. This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse or Valve.
