# Changes relative to the original releases (WRSR 1.1.1.9 -> 1.1.1.13)

Function addresses (RVAs) in SOVIET64.exe moved between builds; the plugins' hook addresses were re-derived against the
1.1.1.13 executable. Nothing was tested in game yet.

| Component | How it was ported |
|---|---|
| RML 1.1.0 | rebuilt; 1.1.1.13 only; version strings 1.1.0 |
| EnhancedStorageManagement, FactoryConnectionsEnhanced, RollingStockRoadTransport | source constants changed, rebuilt |
| ForceNodes, HelicopterDistributionOffice, DockDistributionOffice, PedestrianLampDirection | source constants changed, rebuilt |
| WorkerWorkwear, FreeHeliports | no change needed (verified), documentation only |
| **TemporaryRailTrack** (`temporary_track.dll`) | **binary-patched DLL** (rebuild toolchain unavailable); 196 byte comparisons checked |
| **ParallelUtilities** | **binary-patched DLL** (11 addresses + 1 helper) |
| **CablewayCustomsHouse** | **binary-patched DLL** (7 immediates); original kept in its repo under `source\baseline` |
| **RoadLampDirection** and **Overlay** | **binary-patched DLLs** (107 patch sites); originals in `Source\baseline_1.1.1.9` |

Lower-confidence addresses (no byte signature available in the original sources): HelicopterDistributionOffice (8),
DockDistributionOffice (several), EnhancedStorageManagement building highlight. Report logs from `rml\logs` if a plugin
fails to attach.

## UltimatePack wrapper (single DLL)
New file `UltimatePack.dll` (source in `source\WRSR-UltimatePack\`): hosts the 15 ported plugin DLLs inside one TesmioLoader API 4 plugin. Embedded plugins are unchanged apart from the 1.1.1.13 port described above.

## Rail Manual Laying (added 2026-11-11)
The pack publisher's own plugin (build tracks without a track-laying machine; office workers build sections) is embedded in UltimatePack.dll and ported to 1.1.1.13: PE timestamp 0x6A8D4087, two shifted RVAs (UI limit 0x6FBB8B/0x6FBB96, AssignOffice 0x161CB0); other signatures verified unchanged. Not yet tested in game. Options: [RailManualLaying] in UltimatePack.ini. Source: source/WRSR-RailManualLaying.

## Plugin Options tab (launcher, 2026-11-11)
New left-sidebar page below Diagnostics: edits plugin .ini files with switches and sliders, with plugin search. Types/ranges are inferred from the ini (0/1 -> switch; "Range a..b", "@range a b [step]" or "N = meaning" comments -> slider). Saves only the changed value, keeps comments. Source: launcher/plugin_options_windows.go.

## Pack 1.0.1 (2026-11-12)

EnhancedStorageManagement replaced by Ultimate-Universe's TestBuild (v1.0.2-rebase-test11, fixes lag; binary only, built for 1.1.1.9). Because no source was published, the DLL was binary-patched to 1.1.1.13: six RVA immediates changed (0x2F0F10->0x2F0E90, 0x17AF70->0x17AF90, 0x706C00->0x706DA0, 0x422C30->0x422BC0, 0x420350->0x420290, 0x40BD60->0x40BCA0), the same mapping used for the 1.0.1 port. Pack version bumped to 1.0.1 so the embedded DLLs are re-extracted to `_ultimate_pack.0.1\`. NOT TESTED IN GAME.

## Pack 1.0.2 (2026-11-12)

- Dock Distribution Office enabled by default (`[DockDistributionOffice] enabled = 1`).
- temporary_track: removed the request for an IAT hook on `C3D_LANGUAGE::GetStringLength` (SOVIET64.exe 1.1.1.13 no longer imports it), which made the pack report DEGRADED. Binary patch: `call [rax+0x48]` (file offset 0xEE4 area) replaced by `mov al,1; nop`; the `GetString` hook is unchanged. Pack version bumped so the embedded DLLs are re-extracted to `_ultimate_pack\1.0.2\`. NOT TESTED IN GAME.


## Pack 1.0.3 (2026-11-12)

- Rebuilt UltimatePack.dll with pack version 1.0.3 (embedded DLLs re-extracted to `_ultimate_pack\1.0.3\`). EnhancedStorageManagement is the Ultimate-Universe TestBuild (v1.0.2-rebase-test11, FPS fix) binary-patched to 1.1.1.13; verified identical to the earlier patch (sha256 2ccd94ca...). NOT TESTED IN GAME.
- Synced EnhancedStorageManagement `.ini` comments and the manifest description with the TestBuild files; removed stale 1.0.1 build outputs (`Source/out`); added a note to its README that the `.cpp` is 1.0.1, not the TestBuild source.

### Test results, pack 1.0.3 (2026-11-12, 1.1.1.13)

- Two sessions (3-4 min each): UltimatePack 1.0.3 `TESMIO ACTIVE`; 16 of 16 plugins initialised, 14 started, 0 failed; no ERROR/DEGRADED lines; 0 hook requests, 0 unmanaged/late executable-change windows, 0 final hook-chain audit issues; normal exit.
- Enhanced Storage Management (TestBuild) with ~50-60 factories linked to two storage types, all close together: 52 groups / 208 lanes / 104 stores; ESM dispatch about 0.6 ms mean (about 1 ms in the last minute), max 2.1 ms; scheduled discovery check 0.97 ms mean, max 3.1 ms. Reported FPS in the same save: old ESM 60 -> 47, TestBuild 60 -> 56.
- Other plugins: loaded without errors, not individually tested in play.


## Pack 1.1.0 (2026-11-29, port to WRSR 1.2.0.9)

Game build 1.2.0.9 (SOVIET64.exe sha256 `3eb4649c...6d28`, C3DDLL64.dll sha256 `3cda80ab...fa26`). Older builds are not supported.

- Function, code-site and data addresses were re-derived from the 1.1.1.9 sources by matching both executables function by function (scripts in `source/port1209`).
- Structure offsets changed in 1.2.0.9 (world object, building type, vehicle and vehicle type); all plugins were updated.
- Rebuilt from source: Factory Connections Enhanced, Rolling Stock Road Transport, ForceNodes, Free Heliports, Helicopter and Dock Distribution Office, Pedestrian Lamp Direction, Rail Manual Laying, and Cableway Customs House (now built with MSVC instead of being patched).
- Binary-patched DLLs: Enhanced Storage Management (TestBuild), Temporary Rail Track (the 1.0.2 fix is kept), Parallel Utilities, Road Lamp Direction and its overlay. Worker Workwear is unchanged.
- Rolling Stock Road Transport: the vehicle actual-load patch and the depot gate were rewritten because the compiler changed the code there.
- RML 1.2.0: 1.2.0.9 only.
- The launcher source file `bundled_buildings_windows.go` was missing from earlier source bundles and is now included.
- NOT TESTED IN GAME on 1.2.0.9.

## Pack 1.1.1 (2026-11-29)

Found in the first 1.2.0.9 session (15 of 16 plugins started): Rolling Stock Road Transport refused to start because a validation literal still held the old vehicle offset (0x1708, now 0x1748); fixed. Pedestrian Lamp Direction did not find its toolbar tools: tool-list limit raised from 4096 and diagnostics added (cause not confirmed). NOT TESTED IN GAME.

## Pack 1.1.2 (2026-11-29)

The tool descriptor in 1.2.0.9 has a new byte at +0xB4, so the icon path moved to +0xB5. Temporary Rail Track, Road Lamp Direction and Pedestrian Lamp Direction wrote the first letter of the icon path into the new field; fixed. Temporary Rail Track: the final GUI step no longer gives up with more than 4096 tools. Pack 1.1.2 was tested in game by the pack publisher on 1.2.0.9, works as expected (14 plugins started, 0 failed).
