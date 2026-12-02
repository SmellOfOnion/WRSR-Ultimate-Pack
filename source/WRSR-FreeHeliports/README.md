# Free Heliports

Free Heliports is a Workshop building pack for **Workers & Resources: Soviet Republic** with a DLL plugin loaded through [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader). It adds compact grass-and-dirt helicopter parking and cargo heliports that cost nothing and are placed instantly.

**Current release:** 1.1.0
**Supported game version:** WRSR 1.1.1.13 (64-bit Windows)
**Steam Workshop:** [3779842468](https://steamcommunity.com/sharedfiles/filedetails/?id=3779842468)

## Included buildings

### Free Heliport Parking

* Stores one light or heavy helicopter.
* Costs nothing and completes immediately when the plugin is active.
* Requires no labour, construction materials, electricity, heating, water or sewage.

### Free Cargo Heliport

* Handles the standard cargo-heliport cargo categories.
* Includes fuel storage, road access and three factory/storehouse connections.
* Costs nothing and is placed instantly.
* Loads and unloads at 10% of the normal cargo-heliport speed.

The cargo heliport is deliberately slow, making it suitable for emergency, remote or lightly used logistics rather than replacing a fully equipped cargo terminal.

## Why the plugin is required

WRSR requires helicopter parking that accepts helicopters weighing 10 tonnes or more to retain valid construction-stage metadata. `FreeHeliportParking` therefore keeps a zero-cost construction stage, and `free_heliports.dll` completes that stage immediately through the game's normal construction-completion path.

This provides free, instant placement while retaining compatibility with heavy helicopters.

## Requirements

* Workers & Resources: Soviet Republic 1.1.1.13 on 64-bit Windows.
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
* The [Free Heliports Steam Workshop item](https://steamcommunity.com/sharedfiles/filedetails/?id=3779842468).

No DLC is required. Helicopter Distribution Office is not required.

## Installation

1. Subscribe to the Free Heliports Workshop item.
2. Run Republic Mod Loader.
3. Make sure the Free Heliports Workshop item and `free_heliports.dll` are enabled in the active RML playlist.
4. Launch WRSR through Republic Mod Loader.

Republic Mod Loader discovers the plugin DLL from the subscribed Workshop item automatically.

## Usage

Place **Free Heliport Parking** when you need a simple one-helicopter parking pad.

Place **Free Heliport Cargo** when you need a compact cargo landing point with fuel storage, road access and factory/storehouse connections. Its cargo handling operates at 10% of normal cargo-heliport speed.

There are no user configuration files or in-game controls for the plugin.

## Compatibility and troubleshooting

Free Heliports is built for WRSR 1.1.1.13. The plugin validates the game code it depends on before installing its hook and refuses activation if the expected target does not match.

If **Free Heliport Parking** remains in an unfinished zero-cost construction state, confirm that `free_heliports.dll` is enabled in Republic Mod Loader and that WRSR was launched through RML.

For bug reports, include reproduction steps, the WRSR and Republic Mod Loader versions, the enabled plugin list, and the relevant RML diagnostic logs or support archive.

Back up important republics before using plugin mods.

## Repository layout

* `ModFiles/` contains the complete Workshop/runtime payload.
* `Source/` contains the plugin source, build instructions and technical notes.

## License

The plugin source code is distributed under the GNU General Public License version 3; see [`LICENSE`](LICENSE).

The building models, textures and other game-derived assets remain subject to the rights of their original rights holders and are not relicensed by the GPL.

This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse or Valve.
::: 

## Port note

WRSR 1.1.1.13: the hook target RVA 0x159070 and its 16-byte prologue are unchanged (checked against the 1.1.1.13 SOVIET64.exe); the DLL is unmodified. Log strings in the DLL still mention 1.1.1.9. Verified statically with AI assistance (Claude); original author Ultimate-Universe, GPL-3.0.
