# Helicopter Distribution Office

A hybrid Distribution Office for **Workers & Resources: Soviet Republic** that manages road cargo vehicles and cargo helicopters from one building.

**Current version:** 1.2.0
**Supported game version:** Workers & Resources: Soviet Republic 1.1.1.13
**Steam Workshop item:** [3778940406](https://steamcommunity.com/sharedfiles/filedetails/?id=3778940406)

The Workshop item provides the building, parking and helipads. The included plugin provides the mixed road-and-helicopter Distribution Office behaviour.

## Features

* 12 road-vehicle parking bays.
* 2 built-in helicopter pads.
* Support for additional attached heliports through WRSR's native heliport-area system.
* A combined office capacity of 20 vehicles.
* One normal Distribution Office order list shared by road vehicles and cargo helicopters.
* Road cargo vehicles receive compatible road-reachable jobs.
* Cargo helicopters receive fully air-reachable jobs involving the HDO, compatible cargo heliports or the HDO's overseas endpoints.
* Completed cargo heliports can be selected as HDO sources or destinations without a road connection.
* Cargo helicopters can be purchased for the HDO or reassigned to it through the vehicle window.
* Soviet and Western buttons add overseas air endpoints for helicopter import and export jobs.
* Helicopters can take another eligible HDO job after unloading instead of always returning to the office first.

## Requirements

* 64-bit Windows.
* Workers & Resources: Soviet Republic 1.1.1.13.
* [Helicopter Distribution Office](https://steamcommunity.com/sharedfiles/filedetails/?id=3778940406).
* [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).

No DLC is required.

## Installation

1. Subscribe to the Helicopter Distribution Office on Steam Workshop.
2. Install and run [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader).
3. In Republic Mod Loader, enable `helicopter_distribution_office.dll` in the **Plugins** view.
4. Launch Workers & Resources: Soviet Republic through Republic Mod Loader.

Republic Mod Loader loads the plugin directly from the subscribed Workshop item.

## Using the HDO

Build a **Helicopter Distribution Office** from the normal Distribution Office construction menu.

Add suitable road cargo vehicles and cargo helicopters, then configure sources, destinations, cargo types and percentage thresholds through the normal Distribution Office panel.

Road vehicles and helicopters share the same assignment list, but each vehicle receives only jobs it can service:

| Vehicle            | Jobs it can receive                                                                                    |
| ------------------ | ------------------------------------------------------------------------------------------------------ |
| Road cargo vehicle | Road-reachable jobs that do not require a dedicated cargo heliport or HDO overseas endpoint            |
| Cargo helicopter   | Fully air-reachable jobs involving the HDO, compatible cargo heliports or a selected overseas endpoint |

Cargo heliports do not need a road connection to be selected by the HDO. This applies only to the Helicopter Distribution Office; it does not make roadless heliports valid for ordinary road Distribution Offices.

Use the **Soviet** or **Western** button on the HDO panel to add the corresponding overseas endpoint as a Distribution Office target for helicopter import or export work.

## Recommended use

The HDO is intended for fast, long-range or difficult-to-access deliveries such as remote settlements, isolated industries and mountain facilities.

Helicopters are expensive and are not a high-volume replacement for rail or ship logistics. Destination pad capacity is not used as a fleet limit, so assigning many helicopters to a single-pad cargo heliport can create an aerial queue.

## Compatibility and limits

* Helicopters can use the HDO, compatible cargo heliports and the HDO's overseas endpoints.
* Helicopters cannot use arbitrary road-only buildings as landing points.
* Assignments use WRSR's normal cargo compatibility, percentage thresholds, reservations, loading, unloading and route creation.
* Passenger helicopters are not substitutes for cargo helicopters.
* The plugin is built for WRSR 1.1.1.13 and validates the required game functions before enabling its hooks.
* Other plugins that modify the same Distribution Office or helicopter routines may conflict.

Back up important republics before using plugin mods.

## Troubleshooting

If the HDO building appears but its scripted behaviour does not work:

1. Confirm the Helicopter Distribution Office Workshop item is subscribed and fully downloaded.
2. Confirm `helicopter_distribution_office.dll` is enabled in Republic Mod Loader.
3. Confirm the game version is WRSR 1.1.1.13.
4. Use Republic Mod Loader's **Detailed Diagnostic Logging** and reproduce the problem.
5. If another plugin modifies the same Distribution Office or helicopter routines, test with that plugin disabled or adjust the plugin load order.

When reporting a problem, include the Republic Mod Loader support archive or relevant runtime/session logs, the enabled plugin list, and a short description of the HDO assignments and resident vehicles involved.

## Project links

* [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3778940406)
* [GitHub repository](https://github.com/Ultimate-Universe/WRSR-HelicopterDistributionOffice)
* [Issue tracker](https://github.com/Ultimate-Universe/WRSR-HelicopterDistributionOffice/issues)
* [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader)

The plugin source is in `source/`, and the Workshop/runtime files are in `mod/`.

## Licence and attribution

The plugin source code is distributed under the **GNU General Public License version 3**. See `LICENSE`.

The building model and other game-derived asset files remain subject to the rights of their respective rights holders and are not relicensed by the GPL.

This project is not affiliated with 3DIVISION or Hooded Horse.
::: 
