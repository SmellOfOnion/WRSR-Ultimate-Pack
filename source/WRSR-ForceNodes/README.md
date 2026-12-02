# ForceNodes

ForceNodes is a plugin mod for **Workers & Resources: Soviet Republic**. It exposes the genuine road and pedestrian-path nodes used by the game, lets you create new connection points where they are needed, align candidate positions to the construction grid, and safely remove eligible simple nodes without demolishing the surrounding infrastructure.

* **Steam Workshop:** https://steamcommunity.com/sharedfiles/filedetails/?id=3776818669
* **Republic Mod Loader:** https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749

## Features

* Shows existing genuine nodes and valid placement candidates around the cursor.
* Creates or promotes a genuine road or pedestrian-path node.
* Supports free force placement and square-grid-aligned placement.
* Removes safe simple nodes by merging their two adjoining path sections.
* Protects building connectors, crosswalk/shared-node clusters, junctions, and unsafe endpoints.
* Keeps the overlay and force-placement modes independent.
* Displays a compact in-game status panel while ForceNodes modes are active.
* Supports configurable keyboard and mouse bindings.

Marker colours:

* **Purple** — genuine existing node.
* **Green** — native or generated placement candidate.
* **Yellow** — selected add-node target.
* **Orange** — selected node that is safe to remove.

## Requirements

* **Workers & Resources: Soviet Republic 1.1.1.9** on 64-bit Windows.
* **Republic Mod Loader (RML)**.
* Steam running when using subscribed Workshop content.

ForceNodes does not require any DLC.

## Installation

1. Subscribe to [ForceNodes on the Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3776818669).
2. Subscribe to [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
3. Run `RepublicModLoader.exe`.
4. Make sure ForceNodes is enabled in RML's **Plugins** view.
5. Launch **Workers & Resources: Soviet Republic** through RML.

RML discovers ForceNodes directly from the Workshop item's `plugins` folder. No manual copying of the DLLs is required.

## Using ForceNodes

The default controls are:

| Control           | Action                               |
| ----------------- | ------------------------------------ |
| `Ctrl + Numpad 8` | Toggle node overlay                  |
| `Ctrl + Numpad 9` | Toggle force placement               |
| `Ctrl + Numpad 0` | Toggle square grid mode              |
| `Mouse Button 4`  | Add or promote the selected node     |
| `Mouse Button 5`  | Remove the selected safe simple node |
| `Escape`          | Turn off all ForceNodes modes        |

**Node Overlay** displays genuine road and pathway nodes together with valid candidate positions around the cursor.

**Force Placement** lets you create a genuine node at the selected valid position instead of being limited to connection points exposed by the normal construction tools.

**Grid Mode** aligns generated candidates with the game's native square construction grid.

Node removal is limited to eligible simple nodes. Building connectors, crosswalk/shared-node clusters, junctions, and unsafe endpoints are protected from removal.

When any ForceNodes mode is active, a compact status panel appears on the right side of the screen and shows the current Overlay, Force and Grid states.

## Configuration

ForceNodes is configured through:

```text
<Steam library>\steamapps\workshop\content\784150\3776818669\plugins\ForceNodes.ini
```

Each action can be rebound independently. The INI documents the accepted keyboard keys, mouse buttons and modifiers; set an individual binding to `NONE` to disable it. `Escape` remains the fixed key for turning off all ForceNodes modes.

The ordinary settings also control square-grid calibration, selection and overlay radii, marker sizes and limits, HUD position, optional path categories, and action logging.

`wire_grid_step_cm = 0` automatically calibrates square-grid spacing from the loaded terrain. A value of `50` or greater sets a manual grid spacing in centimetres.

Leave the `advanced_*` compatibility values at their supplied defaults unless a compatibility update specifically instructs otherwise.

Restart the game after changing `ForceNodes.ini`.

## Compatibility and safety

ForceNodes v1.8.0 is verified for **Workers & Resources: Soviet Republic 1.1.1.9**.

ForceNodes validates the native game targets it requires before activating. If the required targets cannot be validated, the plugin stays inactive rather than using unverified addresses. Game updates can change these targets and may require a compatible ForceNodes build.

Back up important republics before using plugin mods.

## Troubleshooting

If ForceNodes does not respond to its controls:

* Confirm that the game was launched through Republic Mod Loader and that ForceNodes is enabled in the **Plugins** view.
* Make sure Num Lock is enabled and that you are using the numeric keypad rather than the number row above the keyboard.
* If your keyboard does not have a numpad, rebind the controls in `ForceNodes.ini`.
* Confirm that `enabled = 1` is set in `ForceNodes.ini`.
* After a WRSR update, confirm that ForceNodes supports the installed game version.

For errors that persist, enable **Detailed Diagnostic Logging** in RML, reproduce the problem, and create a support archive. Report the issue through the [GitHub issue tracker](https://github.com/Ultimate-Universe/WRSR-ForceNodes/issues) with a concise description, reproduction steps, the active ForceNodes modes/bindings, and the RML diagnostic files.

## Licence

ForceNodes is distributed under the **GNU General Public License version 3**. See [LICENSE](LICENSE).

**Workers & Resources: Soviet Republic**, Steam, and their respective names and assets belong to their respective owners. This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse, or Valve.
::: 
