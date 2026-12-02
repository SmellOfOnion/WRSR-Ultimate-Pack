# Rolling Stock Road Transport

**Version 1.1.0**
A Republic Mod Loader plugin for **Workers & Resources: Soviet Republic 1.1.1.9**.

Rolling Stock Road Transport lets suitable road vehicle carriers transport railway wagons and locomotives. Its main use is bootstrapping an isolated railway in realistic mode: buy rolling stock at customs, carry it by road, and deliver it into a Train Depot.

* **Steam Workshop:** https://steamcommunity.com/sharedfiles/filedetails/?id=3778366463

## Features

* Allows normal road vehicle carriers with usable vehicle decks to carry compatible railway wagons and locomotives.
* Shows compatible rolling stock in the carrier's **Vehicle type selection** menu.
* Uses the same weight-and-length compatibility rule for the selection menu and actual loading.
* Preserves normal vehicle availability dates.
* Allows qualifying road carriers to use Train Depots as delivery stops.
* Transfers delivered rolling stock into the depot through the game's native railway-depot storage path.
* Supports compatible Workshop rolling stock and vehicle carriers that use normal game vehicle definitions.

## Requirements

* Workers & Resources: Soviet Republic **1.1.1.9** on 64-bit Windows.
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).

The plugin uses base-game vehicle, customs and depot systems and has no DLC asset dependency.

## Installation

1. Subscribe to [Rolling Stock Road Transport](https://steamcommunity.com/sharedfiles/filedetails/?id=3778366463).
2. Install and run [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
3. Enable **Rolling Stock Road Transport** in the RML Plugins list.
4. Launch Workers & Resources: Soviet Republic through RML.

RML discovers the plugin directly from the subscribed Workshop item.

## How to use

1. Buy or assign a road vehicle that the game defines as a vehicle carrier.
2. Open the carrier's **Vehicle type selection** menu.
3. Select a compatible railway wagon or locomotive.
4. Add the customs house or other source building as the loading stop.
5. Add a **Train Depot** as the delivery stop.
6. When the depot stop completes, the carried rolling stock is transferred into the depot through the game's native railway storage system.

If the depot cannot accept the vehicle because its native storage is full or otherwise unsuitable, the normal depot limitation still applies.

Road vehicles are not added to Train Depot purchase menus and cannot be stored there directly. Train Depot compatibility applies only to the qualifying carrier's delivery route.

## Compatibility rule

A railway vehicle is compatible when both conditions pass:

```text
total empty mass <= carrier payload limit
carried rail length <= usable longitudinal vehicle-deck length
```

Rolling-stock length uses the game's native total rail length, including linked trainset parts, at the game's carried-vehicle scale of `0.66`.

Width and height do not override a successful weight-and-length result.

The carrier's authored vehicle-deck region determines its usable deck length. A visually large or heavy transporter can therefore support fewer rail vehicles than a smaller carrier with a longer defined vehicle deck.

Only rolling stock available in the current in-game year is shown.

The included [compatibility matrix](./Rolling%20Stock%20Road%20Transport%20-%20Compatibility%20Matrix%20v1.0.0.xlsx) provides a reference for base-game combinations. The in-game **Vehicle type selection** list is authoritative for the selected carrier and current year.

## Configuration

`RollingStockRoadTransport.ini` is supplied with the plugin.

| Setting                                 | Purpose                                                                                       |
| --------------------------------------- | --------------------------------------------------------------------------------------------- |
| `enabled`                               | Master plugin switch.                                                                         |
| `allow_wagons`                          | Allow railway wagons.                                                                         |
| `allow_locomotives`                     | Allow railway locomotives.                                                                    |
| `allow_train_depot_dropoff`             | Allow qualifying road carriers to use Train Depots as route destinations.                     |
| `enable_loading_path_patches`           | Allow qualifying rolling stock through the vehicle-loading pipeline.                          |
| `enable_actual_load_wagon_scale`        | Apply the native carried-vehicle scale when attaching wagons.                                 |
| `rail_fit_length_weight_only`           | Use payload and longitudinal deck length as the rolling-stock compatibility rule.             |
| `picker_show_all_fitting_rolling_stock` | Populate the Vehicle type selection menu using the same compatibility rule as actual loading. |
| `enable_triggered_train_depot_unload`   | Transfer carried rolling stock when a Train Depot stop completes.                             |
| `debug_logging`                         | Enable bounded diagnostic logging.                                                            |
| `debug_trace_limit`                     | Set the maximum number of optional debug messages.                                            |

The supplied defaults provide the intended normal behaviour.

## Compatibility and safety

Rolling Stock Road Transport is designed for **WRSR 1.1.1.9**.

Required game targets and patch locations are validated before they are modified. If a required target does not match the expected game code, the plugin refuses activation rather than applying an unverified patch.

Other plugins that modify the same game functions may require compatibility work even when both plugins work correctly on their own.

Back up important republics before using plugin mods.

## Troubleshooting

If the plugin does not load:

* Confirm that **Rolling Stock Road Transport** is enabled in Republic Mod Loader.
* Confirm that the game build is **1.1.1.9**.
* Use RML's **Detailed Diagnostic Logging**, reproduce the problem, and generate a support archive if necessary.

If a wagon or locomotive does not appear in a carrier's **Vehicle type selection** menu, check that:

* the rolling stock is available in the current year;
* its empty mass is within the carrier's payload capacity;
* its carried length fits the carrier's usable vehicle deck.

Report problems through the [GitHub issue tracker](https://github.com/Ultimate-Universe/WRSR-RollingStockRoadTransport/issues).

Include:

* the road carrier involved;
* the wagon or locomotive involved;
* whether it appears in the Vehicle type selection menu;
* the source and destination buildings;
* exact reproduction steps;
* the RML support archive or relevant diagnostic logs;
* screenshots where useful.

## Licence

Rolling Stock Road Transport is distributed under the **GNU General Public License v3.0**. See [LICENSE](LICENSE).

Workers & Resources: Soviet Republic, Steam, and their respective names and assets belong to their owners. This project is not affiliated with or endorsed by 3DIVISION or Hooded Horse.
