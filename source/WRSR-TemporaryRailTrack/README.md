# Temporary Railway Track

Temporary Railway Track adds a separate low-cost, low-speed railway type to *Workers & Resources: Soviet Republic*. It is intended for temporary links, construction access, bootstrap connections and lightly used sidings without changing the normal wooden railway.

## Release

* Mod version: **1.1.1**
* Supported game build: **WRSR 1.1.1.9**
* Required loader: [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader)
* Steam Workshop item: [3778730862](https://steamcommunity.com/sharedfiles/filedetails/?id=3778730862)

## Features

* Separate fifth railway construction option.
* Maximum speed of **20 km/h** by default.
* Packed-dirt roadbed instead of full gravel ballast.
* Construction requirements relative to vanilla wooden railway:

  * Workdays: **15%**
  * Gravel: **10%**
  * Boards: **100%**
  * Steel: **50%**
* Normal upgrade support to wooden, electrified wooden, concrete and electrified concrete railway.
* Dedicated railway subtype `3`; vanilla wooden railway remains subtype `0`.
* Dedicated textures, materials, sleeper meshes, icon and planner rendering.
* No DLC requirement.

## Requirements

* 64-bit Windows.
* *Workers & Resources: Soviet Republic* **1.1.1.9** installed through Steam.
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).

Republic Mod Loader provides the compatibility host used by the plugin's API 4 interface. A separate TesmioLoader installation is not required.

## Installation

1. Subscribe to [Temporary Railway Track](https://steamcommunity.com/sharedfiles/filedetails/?id=3778730862).
2. Install and run [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
3. Confirm `temporary_track.dll` is enabled in RML's **Plugins** view.
4. Launch *Workers & Resources: Soviet Republic* through RML.

The Workshop subscription provides both the DLL/configuration files and the railway assets. No manual DLL copying is required.

## Usage

Open the normal railway construction menu and select **Build temporary railway track**.

Temporary railway behaves like normal railway for placement and operation, but uses its own construction cost and speed settings. It can be upgraded through the normal railway upgrade tools to wooden, electrified wooden, concrete or electrified concrete railway.

## Configuration

`temporary_track.ini` contains the supported balance settings:

```ini
[temporary_track]
enabled=1
display_name=Build temporary railway track
speed_kmh=20
workdays_percent=15
gravel_percent=10
boards_percent=100
steel_percent=50
```

Construction percentages are calculated from the vanilla wooden railway recipe. Configuration values are read when the plugin starts, so restart the game after changing them.

## Compatibility and safety

Temporary Railway Track targets **WRSR 1.1.1.9**. The plugin validates the required game-code targets before activating; if a required target cannot be validated, the custom railway tool is not exposed.

Temporary track follows WRSR's native railway placement rules, including the game's ability to draw railway paths across existing railway paths.

The custom railway relies on the plugin for its UI, rendering and runtime behaviour. Upgrade or remove temporary railway before disabling or unsubscribing the mod from an established save.

Back up important republics before using plugin mods.

## Troubleshooting

If the temporary railway option is missing:

* Confirm Workshop item `3778730862` is subscribed and fully downloaded.
* Confirm `temporary_track.dll` is enabled in Republic Mod Loader.
* Confirm the game build is **1.1.1.9**.
* Run RML with **Detailed Diagnostic Logging** and reproduce the issue.

A target or signature validation failure normally indicates that the installed game build is not compatible with this release.

Report problems through the [GitHub issue tracker](https://github.com/Ultimate-Universe/WRSR-TemporaryRailTrack/issues). Include the RML support archive or relevant runtime/session logs with the report.

## Source and verification

`Source/` contains the reproducible build inputs and verification tools for the published DLL. `Docs/` contains compatibility and release-verification records.

## Licence

The plugin code is distributed under the GNU General Public License version 3. See [`LICENSE`](LICENSE).

Bundled textures, materials and mesh assets derived from *Workers & Resources: Soviet Republic* remain subject to the rights of their original owner.
