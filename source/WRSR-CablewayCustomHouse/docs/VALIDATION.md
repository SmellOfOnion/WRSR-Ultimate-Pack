# Release validation

Version 1.0.0 was validated in WRSR 1.1.1.9 with TesmioLoader API 4.

Observed in-game results:

- Export cabins unloaded all cargo, credited the matching live sale value and
  remained on the cableway.
- Import cabins loaded the resource selected separately on each placed customs
  house, including non-iron aggregate resources.
- Missing or incompatible import selections did not load cargo.
- Import purchases debited currency once and updated trade statistics.
- Separate import and export houses operated with separate aggregate storage.
- The large station exposed no vehicle parking points.
- Performance remained acceptable after visit suppression and diagnostic
  throttling; the public binary removes the remaining bounded selector trace.

Static release checks confirm:

- PE32+ x86-64 DLL with the three required TesmioLoader exports.
- ASLR, high-entropy VA and NX compatibility enabled.
- Relocation and x64 unwind data present.
- Nonzero PE checksum and no writable/executable section.
- No development version labels, fixed-resource fallback label or selector
  diagnostic format in the public binary.
- Both Workshop building definitions contain only road/cableway connection
  families and no pedestrian, factory or vehicle-station blocks.
