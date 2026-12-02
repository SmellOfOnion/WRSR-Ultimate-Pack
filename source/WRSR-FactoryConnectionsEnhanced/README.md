# Factory Connections Enhanced

Factory Connections Enhanced expands factory-connection construction in **Workers & Resources: Soviet Republic**. It allows factory connections to be routed in multiple stages over long distances and across roads or pedestrian paths while keeping completed routes as direct factory connections.

## Features

- Draw factory connections in stages instead of requiring the complete route in one placement.
- Continue from unfinished factory-connection endpoints to create long or curved routes.
- Automatically collapse intermediate staging endpoints after a route is continued.
- Cross roads and pedestrian paths with factory connections regardless of which infrastructure was built first.
- Keep crossings independent: roads and pedestrian paths do not connect to the factory network at the crossing point.
- Uses the game's native factory-connection infrastructure and does not add custom save data or require DLC.

## Requirements

- Workers & Resources: Soviet Republic **1.1.1.9**.
- [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749) **1.0.1**.
- 64-bit Windows.

Version 1.0.0 is built and verified for WRSR 1.1.1.9. Game updates may require a compatibility update before the mod can load safely.

## Installation

### Steam Workshop

1. Subscribe to [Republic Mod Loader](https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749).
2. Subscribe to [Factory Connections Enhanced](https://steamcommunity.com/sharedfiles/filedetails/?id=3793100314).
3. Launch the game through Republic Mod Loader.

RML discovers the plugin directly from the Workshop item. No manual DLL copying is required for the Workshop installation.

### Manual installation

Copy the contents of `ModFiles/plugins/` into Republic Mod Loader's `rml/plugins/` directory, then enable **Factory Connections Enhanced** in RML.

## Use

Use the normal factory-connection construction tool.

Place a section from a building connection to the desired intermediate point, then start the next section from that free endpoint. Continue as many times as needed to route around obstacles or cover longer distances. When a staged route is continued successfully, its temporary intermediate endpoint is collapsed automatically.

Roads and pedestrian paths may cross factory connections. A crossing is geometric only; it does not create a road, pedestrian, or forklift junction.

There is no user configuration.

## Troubleshooting

If the mod does not appear in RML, confirm Workshop item **3793100314** is subscribed and enabled, then rescan the Workshop/plugin list.

If factory connections stop placing correctly after a WRSR update, disable the mod until a compatible release is available. Version 1.0.0 targets WRSR 1.1.1.9.

For reproducible problems, open an issue on GitHub and include the WRSR version, RML version, reproduction steps, and the relevant RML runtime/session logs.

## Links

- [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3793100314)
- [GitHub](https://github.com/Ultimate-Universe/WRSR-FactoryConnectionsEnhanced)
- [Issue tracker](https://github.com/Ultimate-Universe/WRSR-FactoryConnectionsEnhanced/issues)

## Licence

Factory Connections Enhanced is distributed under the GNU General Public License version 3. See `LICENSE`.

Workers & Resources: Soviet Republic and its associated names and assets belong to their respective owners. This project is not affiliated with or endorsed by 3DIVISION, Hooded Horse, or Valve.
