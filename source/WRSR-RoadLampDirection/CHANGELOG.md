# Changelog

## 1.1.0-wrsr-1.1.1.13 (port)

- Ported to WRSR 1.1.1.13 by relocating the released DLLs (no source for the native core): core targets 0x296110->0x296090, 0x4FA070->0x4FA000, 0x51F9C0->0x51F950, 0x5205A0->0x520530, 0x548B80->0x548B10, 0x564E20->0x564DB0; overlay queue target 0x5858F0->0x585880. All embedded entry-signature bytes were checked against the 1.1.1.13 SOVIET64.exe and match. The 1.1.1.9 DLLs are kept in Source/baseline_1.1.1.9/. uild_release.py still describes the 1.1.1.9 build from the v1.0.0 inputs (not present here).
- Globals 0x997140..0x997178 and RVAs 0x3AAA0 / 0xB0E90 were assumed unchanged. Statically checked only; not yet tested in game.
- Done with AI assistance (Claude). Original author: Ultimate-Universe, GPL-3.0.
## 1.1.0 — 2026-08-13

- Updated both native plugins for WRSR v1.1.1.9.
- Updated the TesmioLoader entry points and initialization checks for API 4.
- Relocated all checked core game targets to their v1.1.1.9 addresses.
- Relocated the live frame-queue preview hook while retaining the existing queue globals.
- Restored toolbar registration and the Road Lamp Direction button on the current game build.
- Preserved the existing lamp-side commit behaviour and arrow-free green preview.
- Rebuilt the release metadata and PE checksums as version 1.1.0.
- No new gameplay functionality or save-data changes.
