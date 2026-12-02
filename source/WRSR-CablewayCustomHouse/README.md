# Cableway Customs Houses

Small and large border customs houses for cableway cargo in Workers & Resources: Soviet Republic. Loaded cableway cabins can export their contents; empty cabins can import the resource selected in that individual building's native LOAD list.

**Version:** 1.0.0
**Supported game version:** WRSR 1.1.1.13
**Steam Workshop:** [3780813529](https://steamcommunity.com/sharedfiles/filedetails/?id=3780813529)
**Required loader:** [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749)

The Workshop item contains both customs-house buildings, `CablewayCustomsHouse.dll`, and its configuration file.

## Features

* Cableway Customs House, based on the compact cableway station.
* Large Cableway Customs House, based on the large cableway station.
* Loaded cabins export all positive cargo records at the live market price and remain on the cableway.
* Empty compatible cabins import the single resource selected in that building's native LOAD list.
* Import and export transactions update WRSR's native trade statistics and selected currency balance.
* Ruble or dollar settlement through `border_currency`.
* Border placement uses instant currency purchase with no construction site, delivered materials, workers, or mechanisms.
* Both variants use road and cableway connections. The large variant has no pedestrian, factory, or vehicle-parking connections.
* No DLC is required.

## Operating model

Use separate placed customs houses for imports and exports.

The first cabin to reach a customs house establishes that building's role until WRSR is restarted:

| First arriving cabin | Building role |
| -------------------- | ------------- |
| Contains cargo       | Export        |
| Empty                | Import        |

For an import house, select exactly one resource in that building's native LOAD list. The selected resource must be compatible with the arriving cabin. A cleared, ambiguous, or incompatible order leaves the cabin empty and does not charge the player.

For an export house, every positive cargo record is sold once at the live market price and removed from the cabin. The cabin itself remains on the cableway.

## Requirements

* Workers & Resources: Soviet Republic v1.1.1.13 on 64-bit Windows.
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749) to load the included DLL.
* Steam running so subscribed Workshop content is available.

Back up your republics before using plugin mods.

The plugin validates the expected WRSR 1.1.1.13 executable layout and refuses to activate on an unsupported build.

## Installation

1. Subscribe to [Cableway Customs Houses](https://steamcommunity.com/sharedfiles/filedetails/?id=3780813529).
2. Subscribe to [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
3. Run `RepublicModLoader.exe` from the Republic Mod Loader Workshop item.
4. In Republic Mod Loader, keep Workshop item `3780813529` enabled and enable `CablewayCustomsHouse.dll`.
5. Launch WRSR through Republic Mod Loader.

## Usage

### Export

1. Place a customs house on the border.
2. Connect its cableway to a loading station or storage inside the republic.
3. Let a loaded cabin be the first cabin to reach it.
4. The cabin leaves empty and the live export value is credited once.

### Import

1. Place a separate customs house on the border.
2. Connect it to a compatible unloading station or storage.
3. Select exactly one commodity in the customs house's native LOAD list.
4. Let an empty compatible cabin be the first cabin to reach it.
5. The cabin leaves loaded and the live import cost is charged once.

## Configuration

The Workshop item includes `plugins/CablewayCustomsHouse.ini`. The main settings are:

| Setting                | Default | Purpose                                                 |
| ---------------------- | ------- | ------------------------------------------------------- |
| `enabled`              | `1`     | Enables the plugin.                                     |
| `deterministic_export` | `1`     | Enables cableway export handling.                       |
| `deterministic_import` | `1`     | Enables cableway import handling.                       |
| `border_currency`      | `4`     | Settlement currency: `4` for rubles or `3` for dollars. |
| `diagnostics`          | `0`     | Enables additional diagnostic logging when set to `1`.  |

Restart WRSR after changing the configuration.

## Troubleshooting

If the buildings appear but cargo does not trade:

1. Confirm WRSR was launched through Republic Mod Loader and `CablewayCustomsHouse.dll` is enabled.
2. Confirm WRSR is exactly v1.1.1.13.
3. For imports, use an empty compatible cabin and select exactly one resource in the building's LOAD list.
4. Use separate customs houses for imports and exports and ensure the first arriving cabin establishes the intended role.
5. Temporarily set `diagnostics=1`, reproduce one visit, then restore it to `0`.
6. Use Republic Mod Loader's Detailed Diagnostic Logging if additional logs are required.

Bug reports can be submitted through [GitHub Issues](https://github.com/Ultimate-Universe/WRSR-CablewayCustomHouse/issues). Include the selected LOAD resource, cabin type, building size, currency, cargo before and after the visit, money before and after the visit, and the relevant Republic Mod Loader logs or support archive.

## Licence and attribution

The plugin source code and project documentation are distributed under the GNU General Public License version 3. See [LICENSE](LICENSE).

The building models, materials, and other game-derived assets are not relicensed under the GPL and remain subject to the rights of their original rights holders. This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse, or Valve.
