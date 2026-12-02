# Release verification — v1.1.1

Release DLL SHA-256:

```text
3079face53a2e41e471386054797d3da0ef21151e83d544e9eb146d8971a2dbd
```

## Deterministic build

`python Source/build_release.py` rebuilt the DLL from the hash-locked audited
core and assembly proxy. `python Source/verify_release.py` accepted the output,
and the output was byte-identical to
`ModFiles/plugins/temporary_track.dll`.

The builder input SHA-256 is:

```text
931ce137f0fecb5113c8bd51581dbce56828d85251abead9753e49193aed540d
```

## Native release checks

- PE32+ x86-64 native Windows DLL.
- Exactly twelve conventional PE sections.
- TesmioLoader exports: `TsmPluginApiVersion`, `TsmPluginInit` and
  `TsmPluginStart`.
- `TsmPluginApiVersion` returns API 4.
- Conventional non-empty `KERNEL32.dll` import directory.
- Embedded Windows file and product version `1.1.1.0`.
- ASLR, high-entropy VA and NX/DEP enabled.
- Relocation directory present.
- Thirty-four sorted x64 runtime-function records, including exact unwind
  records for both new non-leaf adaptive routines.
- Nonzero PE checksum independently recalculated and matched.
- No writable-and-executable section.
- No CLR/.NET directory or payload.
- No debug directory, `RSDS` record, embedded PDB path, PDB file, object file,
  development log or crash dump.
- Runtime package contains only the DLL, INI, icon, textures, materials and
  sleeper meshes required by the mod.

## Compatibility checks

- All fourteen `HookCode` call sites route through the plugin-private adaptive
  API proxy.
- Native entries and supported `FF25`, `E9`, `EB`, `RAX`, `R10` and `R11`
  detours are covered; unknown layouts fail closed.
- Direct `ResourceGet` validation covers the same common callable entry forms.
- The speed hook reads its RIP displacements from the immutable 1.1.1.9
  signature copy.
- The GUI finalisation hook receives the immutable expected signature while
  the proxy independently selects a validated live detour chain.
- Large-registry patches are present: 65,536 live and 131,072 reserved entry
  limits, per-entry validation, no redundant whole-allocation read, and unique
  `rail_temporary` command identity.
- Fixed targets and calling conventions were checked against the supplied WRSR
  1.1.1.9 decompilation and Ghidra records.
- Base-game hook and asset dependencies were reviewed; no DLC dependency was
  found.

## Behavioural and ABI tests

The platform-independent model passed sixteen native, chain and refusal cases.
The native x86-64 harness passed nine Windows-x64 register/stack ABI cases,
including forward and backward relative jumps, RIP-slot chaining, absolute
chaining, host-install failure and unsafe-entry refusal.

The adaptive implementation used for this release was validated in game on
WRSR 1.1.1.9 / TesmioLoader API 4 with both an untouched hook entry and
`RoadLampDirection` loading first. The temporary railway tool appeared and was
buildable. The public rebuild retains the validated adaptive function RVAs and
unwind ranges; production changes are version metadata and diagnostic text.

The large-registry correction is present and structurally asserted by the
release verifier. Reproduction on every affected user's specific Workshop
catalog was outside this packaging environment.
