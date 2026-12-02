# Steam Workshop update — v1.1.1

Use the following as the Workshop change note:

```text
v1.1.1 — Compatibility update

- Fixed a rare issue where Temporary Railway Track was appended but did not appear in the railway construction menu on installations with very large Workshop/mod catalogs.
- Improved compatibility when another TesmioLoader plugin hooks the same WRSR function first, including RoadLampDirection.
- All fixed code hooks now resolve and safely chain recognised pre-existing detours instead of relying on untouched entry bytes.
- Unknown or unsafe hook layouts still fail closed and are named in tesmioloader.log.
- Retained subtype-3 costs, 20 km/h default speed, dedicated visuals and native railway upgrade support.
- No balance values or Workshop assets changed.

Important: after the Workshop update, copy the new plugins/temporary_track.dll and temporary_track.ini into SovietRepublic/tesmioloader/build/plugins. Steam does not replace the DLL already copied there.

Requires WRSR 1.1.1.9 and TesmioLoader API 4.
```
