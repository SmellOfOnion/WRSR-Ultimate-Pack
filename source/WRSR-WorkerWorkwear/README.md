# Worker Workwear

Version 1.1.0

Worker Workwear is a DLL plugin for **Workers & Resources: Soviet Republic** that restricts the game's dedicated manual-work male worker appearance pool to the two existing overall-clad material variants.

When the manual-work renderer requests the two shirt-and-trouser variants, Worker Workwear redirects them to the corresponding overall-clad materials:

* `workers2/working2/muz3.mtl` → `workers2/working2/muz1.mtl`
* `workers2/working2/muz4.mtl` → `workers2/working2/muz2.mtl`

The effect is visual only. It does not alter gameplay systems or ordinary citizen clothing, and it adds no external worker assets.

## Requirements

* **Workers & Resources: Soviet Republic v1.1.1.13 (binary unchanged: the plugin hooks the C3D_MATERIAL::Load import by name, which 1.1.1.13 still has; the log line still says 1.1.1.9)**
* **64-bit Windows**
* **Republic Mod Loader**

  * Steam Workshop: https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749

No DLC is required.

## Installation

1. Subscribe to **Worker Workwear** on the Steam Workshop:
   https://steamcommunity.com/sharedfiles/filedetails/?id=3779416874
2. Install and run **Republic Mod Loader**.
3. Make sure `worker_workwear.dll` is enabled in the **Plugins** view.
4. Launch Workers & Resources: Soviet Republic through Republic Mod Loader.

Republic Mod Loader discovers the plugin directly from the subscribed Workshop item's `plugins` folder.

Back up your republics before using plugin mods.

## Usage

Worker Workwear operates automatically whenever the game uses its dedicated manual-work worker renderer.

There are no settings or hotkeys. Enable or disable `worker_workwear.dll` through Republic Mod Loader.

## Compatibility

Worker Workwear v1.1.0 is validated for **Workers & Resources: Soviet Republic v1.1.1.13 (same binary as for 1.1.1.9, not rebuilt)**.

Only the dedicated manual-work male material paths listed above are redirected. Other material loads pass through normally.

## Troubleshooting

If Worker Workwear does not take effect:

* confirm that the Worker Workwear Workshop item is subscribed and fully downloaded;
* confirm that `worker_workwear.dll` is enabled in Republic Mod Loader;
* launch the game through Republic Mod Loader.

If the problem persists, enable **Detailed Diagnostic Logging** in Republic Mod Loader, reproduce the issue, and include the resulting support archive when reporting the problem through the GitHub issue tracker:

https://github.com/Ultimate-Universe/WRSR-WorkerWorkwear/issues

## Project Links

* **Worker Workwear Steam Workshop:** https://steamcommunity.com/sharedfiles/filedetails/?id=3779416874
* **Worker Workwear GitHub:** https://github.com/Ultimate-Universe/WRSR-WorkerWorkwear
* **Republic Mod Loader:** https://github.com/Ultimate-Universe/WRSR-RepublicModLoader

## Licence

Worker Workwear is distributed under the **GNU General Public License version 3**. See `LICENSE.txt`.

Workers & Resources: Soviet Republic, Steam, and their respective names and assets belong to their owners. This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse, or Valve.
::: 
