# Changelog

All notable public changes are documented here.

## [1.0.0] - 2026-08-15

### Added

- Small **Cableway Customs House** Workshop building.
- Separate **Large Cableway Customs House** building.
- Contents-only cableway export with live-price ruble/dollar credit and native
  global/per-building export statistics.
- Cableway import with live-price ruble/dollar debit and native
  global/per-building import statistics.
- Per-building import resource selection from the native cableway LOAD order.
- Compatibility checks between the selected resource and arriving cabin.
- Stable per-building import/export roles and one-transaction-per-visit
  suppression.
- Reproducible LLVM-MinGW source build and static PE verification tools.

### Safety and compatibility

- Cabins are preserved in both directions; no vehicle sale/removal action is
  queued.
- Missing, ambiguous or incompatible import selections fail closed with no
  commodity fallback and no charge.
- Hook installation is limited to the two verified cableway transfer calls and
  requires the complete WRSR 1.1.1.9 call signature.
- Runtime diagnostics default off; no periodic selector logging remains.

### Buildings

- Both sizes are border-only and purchased instantly for their
  native-equivalent currency cost.
- Both sizes are fireproof, lifespan-free and earthquake hardened.
- Pedestrian and factory connections are removed from both buildings.
- Vehicle parking/station points are removed from the large building; it keeps
  two road connections and one cableway connection.

[1.0.0]: https://github.com/Ultimate-Universe/WRSR-TesmioLoader-CablewayCustomHouse/releases/tag/v1.0.0

## 1.0.0-wrsr-1.1.1.13 (port)

- Ported to WRSR 1.1.1.13 by binary-patching the released DLL (no mingw toolchain was available to rebuild): four exe RVAs changed (vehicle transfer 0x68B330->0x68B3D0, economy ledger 0x2FDB00->0x2FDA80, cableway updater 0x6C07E0->0x6C0980, updater end 0x6C1620->0x6C17C0). The source in source/src carries the new values; the original 1.1.1.9 DLL is kept in source/baseline/.
- The plugin's own checks hold in the new exe: 10 calls to the transfer function, 2 of them inside the cableway updater. Log strings in the DLL still say "1.1.1.9". Statically checked only; not yet tested in game.
- Done with AI assistance (Claude). Original author: Ultimate-Universe, GPL-3.0.
