# Dock Distribution Office

Dock Distribution Office v1.1.0 is a plugin mod and Workshop building set for **Workers & Resources: Soviet Republic**. It provides small and medium ship docks that use the game's Distribution Office task interface to automate cargo shipping between domestic cargo harbours and to import cargo from Soviet and Western/NATO overseas connections.

* **Supported game version:** WRSR v1.1.1.13
* **Steam Workshop item:** [3776862813](https://steamcommunity.com/sharedfiles/filedetails/?id=3776862813)
* **Mod loader:** [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749)
* **Licence:** GNU GPL v3 or later

## Features

* Small and medium Dock Distribution Office buildings.
* Native Distribution Office task editor for ship logistics.
* Domestic cargo harbour sources and destinations.
* Soviet and Western/NATO overseas import sources.
* Destination percentages used as dispatch triggers.
* Domestic source percentages used as protected stock reserves.
* Ships load to 99.9% of compatible cargo capacity by default.
* Ships remain at destinations until their assigned cargo is completely unloaded.
* One active ship reservation per destination task.
* Direct task selection after unloading without an unnecessary return to the office.
* Runtime state reconstruction from native assignments and ship routes after loading a save.

## Requirements

* 64-bit Windows.
* Workers & Resources: Soviet Republic v1.1.1.13.
* [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader).

The scripted Distribution Office behaviour requires the game to be launched through Republic Mod Loader.

## Installation

1. Subscribe to [Dock Distribution Office](https://steamcommunity.com/sharedfiles/filedetails/?id=3776862813) on the Steam Workshop.
2. Install and run [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
3. Make sure `DockDistributionOffice.dll` is enabled in Republic Mod Loader.
4. Launch Workers & Resources: Soviet Republic through Republic Mod Loader.

The Workshop subscription supplies both the building assets and the plugin files.

## Basic operation

1. Build either Dock Distribution Office variant.
2. Purchase or transfer compatible cargo ships into it.
3. Press **F8** to switch between the ordinary Fleet panel and the Distribution Office task panel.
4. Add at least one source and one destination.
5. Select the required cargo on the source row.
6. Enable unloading on the destination row and set its dispatch trigger.
7. Close the building panel to apply the task configuration.

New dispatch evaluation pauses while the task interface is being edited and briefly after it closes. Active voyages continue normally.

## Logistics rules

### Destination percentage

The destination percentage controls when a delivery starts. When compatible storage falls below the configured percentage, the task becomes eligible for dispatch. The percentage is not a partial-refill target.

### Ship loading

Ships aim to reach 99.9% of compatible cargo capacity before departure. The small margin avoids exact-full floating-point edge cases while behaving as a full load during normal play.

### Domestic source percentage

The source percentage is a protected domestic reserve. The recommended default is **0%**.

With a non-zero reserve, loading pauses when the source reaches its protected stock floor. The ship remains berthed and resumes loading when stock becomes available above the reserve. Overseas sources ignore this reserve because their cargo is purchased.

### Complete unloading

A ship remains at its destination until its assigned cargo is empty. If the destination cannot accept the remaining cargo, the ship stays at the berth and resumes unloading when space becomes available.

### Next task before returning home

After unloading, the controller evaluates the office's current unreserved tasks before allowing the ship to return home.

* If the same destination still needs cargo, the ship can travel directly back to its source.
* If another valid task is waiting, the ship can be retasked directly to that job.
* The ship returns to its Dock Distribution Office when no valid task is available.

### Reservations

Each destination task is reserved to one active ship at a time. Different destinations can be served simultaneously when compatible ships are available.

## Overseas connections

The task panel includes **Soviet** and **Western/NATO** connection buttons. Selecting one adds the corresponding overseas connection as a cargo source. Overseas endpoints are added explicitly rather than automatically.

## Save and load

Dock Distribution Office does not require a separate save file. WRSR stores the standing assignments and native ship routes, and the plugin reconstructs its runtime office, voyage, policy and reservation state after the world has loaded.

## Configuration

Runtime settings are supplied in `DockDistributionOffice.ini`. The release defaults are recommended for normal use.

The main player-facing options are:

* `default_panel` — choose whether the Distribution Office or ordinary Fleet panel opens first.
* `enable_panel_hotkey` — enable or disable panel switching by hotkey.
* `panel_toggle_vk` — Windows virtual-key code used for panel switching; the default is **119 (F8)**.
* `minimum_departure_load_permille` — minimum departure load; the default `999` means 99.9%.
* `wait_until_fully_unloaded` — keep ships at the destination until assigned cargo is empty.
* `direct_repeat_if_below_trigger` — allow a ship to continue directly to another eligible task before returning home.

Other INI values control diagnostics, UI placement and controller timing and should normally be left at their supplied defaults.

## Compatibility and safety

Dock Distribution Office v1.1.0 is built for WRSR v1.1.1.13 and runs through Republic Mod Loader.

Back up your republics before using plugin mods.

## Troubleshooting

### Buildings appear but ships do not dispatch

* Confirm WRSR was launched through Republic Mod Loader.
* Confirm `DockDistributionOffice.dll` is enabled.
* Close the task panel after editing.
* Confirm the destination is below its configured trigger.
* Confirm a compatible ship is physically present in the office.
* Confirm the source and destination support the selected resource.

### A ship waits at its source

The ship has not reached its departure load and the domestic source is at its protected reserve. Lower the reserve, replenish the source, or use a smaller ship.

### A ship waits at its destination

The ship still carries assigned cargo and the destination cannot currently accept it. It resumes unloading when space becomes available.

## Bug reports

Open an issue on the [GitHub issue tracker](https://github.com/Ultimate-Universe/WRSR-DockDistributionOffice/issues) with:

* what happened;
* the steps required to reproduce it;
* the Republic Mod Loader support archive or relevant diagnostic logs;
* screenshots where useful.

## Project links

* [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3776862813)
* [GitHub repository](https://github.com/Ultimate-Universe/WRSR-DockDistributionOffice)
* [Republic Mod Loader](https://github.com/Ultimate-Universe/WRSR-RepublicModLoader)

## Licence

Dock Distribution Office is distributed under the **GNU General Public License version 3 or later**. See [LICENSE.txt](LICENSE.txt).

This project is not affiliated with, endorsed by, or supported by 3DIVISION or Hooded Horse.
::: 

## Port note
Ported to WRSR 1.1.1.13 (function addresses re-derived; logic unchanged) with AI assistance (Claude). Original author: Ultimate-Universe, GPL-3.0. Statically checked only; not yet tested in game.

