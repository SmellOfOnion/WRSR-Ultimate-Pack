# Building Parallel Utilities v1.1.0

## Requirements

- Python 3.10 or newer
- GNU `gcc`
- GNU `ld`
- GNU `objcopy`
- GNU `objdump` for the optional independent inspection commands

Linux, WSL and compatible MSYS2 environments are supported.

## Build

From the repository root, run:

```bash
python3 Source/build_release.py
```

The builder:

1. Verifies the preserved functional core by SHA-256.
2. Rebuilds and verifies the lifecycle helper from the included assembly source.
3. Applies current v1.1.0 release metadata.
4. Moves mutable patch state into `.data`.
5. Makes the patch section read/execute only.
6. Adds x64 unwind metadata for the patch routines.
7. Replaces the obsolete resource payload with Windows version metadata.
8. Recalculates the PE checksum.

Output:

```text
build/ParallelUtilities.dll
```

## Verify

Run:

```bash
python3 Source/verify_release.py build/ParallelUtilities.dll
```

The verifier checks:

- Native x64 PE32+ DLL architecture.
- TesmioLoader API 4 exports and host validation.
- The complete WRSR 1.1.1.13 preferred target map.
- Expected imports and no unexpected exports.
- ASLR, high-entropy VA and NX flags.
- No writable/executable section.
- Valid patch-state relocation.
- Ordered x64 exception/unwind entries.
- Nonzero, correct PE checksum.
- No CLR payload, debug directory or embedded PDB path.
- Embedded version 1.1.0.0 metadata.
- Absence of the obsolete application manifest and test/old version markers.

## Reproducibility

The builder is deterministic. A clean build must match the SHA-256 recorded in `Source/SHA256SUMS.txt` and the DLL under `ModFiles/plugins` byte-for-byte.

## Source provenance

The original high-level source for the historic plugin core was not present in the supplied repository. `Source/baseline/ParallelUtilities-functional-core.dll` therefore remains a transparent, hash-verified build input for that core. The current lifecycle helper, release builder, PE cleanup, compatibility validation and release verifier are all included as source.

This limitation is stated explicitly so the repository does not misrepresent a compiled legacy core as newly recovered high-level source.
