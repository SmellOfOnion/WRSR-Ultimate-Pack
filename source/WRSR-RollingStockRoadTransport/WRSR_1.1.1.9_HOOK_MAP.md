# WRSR 1.1.1.9 hook map

Authority: supplied Ghidra program for `SOVIET64.exe` SHA-256:

```text
296644a9f207d609031fc2ae73fed2dcb34619a1d55a35d1c7b51965ce6841b8
```

Every target below was identified from its function body, role, callers and callees, structure accesses, and exact WRSR 1.1.1.9 machine bytes.

| Role | WRSR 1.1.1.9 RVA | Release use |
| --- | ---: | --- |
| Carrier/cargo fit | `0x003E23F0` | Adaptive inline hook |
| Wagon carried-scale branch | `0x003E25E0` | Validated byte patch |
| Building compatibility | `0x003E2900` | Adaptive inline hook; route calls only |
| Vehicle-type selector | `0x003DE780` | Adaptive inline hook |
| Selector road/ship gate | `0x003DE90E` | Validated byte patch |
| Native rail total length | `0x003E5A00` | Validated native helper |
| Pointer-vector reserve | `0x000B1700` | Validated native helper |
| Road/rail depot route gate | `0x002B5876` | Validated byte patch |
| Native carried unload | `0x0068A110` | Validated native helper |
| Native actual load | `0x0068A420` | Adaptive inline hook |
| Actual-load wagon scale | `0x0068A78C` | Validated byte patch |
| Route advance | `0x0067DB00` | Adaptive inline hook |
| Pickup gate A | `0x00696AE6` | Validated byte patch |
| Pickup gate B | `0x006973EC` | Validated byte patch |

The route-assignment exception is additionally restricted to two byte-validated direct calls in `FUN_1402b2dd0`:

| Purpose | Return RVA |
| --- | ---: |
| Selected-vehicle route validation | `0x002B33D0` |
| Route-stop commit validation | `0x002B385D` |

## Adaptive inline-hook states

Each inline target has four explicit states:

1. Untouched 1.1.1.9 entry: validate the native function and install normally.
2. Recognised TesmioLoader entry: validate its external executable destination and the surviving 1.1.1.9 function body, then chain exactly 14 bytes.
3. Entry already targeting this plugin: reject duplicate startup.
4. Unknown or unsafe modification: leave the entry untouched and fail with a compatibility log.

The chain trampoline retains the previous 14-byte detour as the original-call path. The earlier plugin therefore keeps its own native continuation. The installer never runs the native-prologue decoder across an existing TesmioLoader jump.

## Route-only building compatibility

The building-compatibility function is shared by route assignment, purchase-list construction, depot/storage operations, unloading and vehicle simulation. The release override is therefore authorised only for the two route-assignment return addresses above.

Purchase-list, direct-storage and every other caller receives the unmodified native result. Native unloading validates the carried rail asset itself, which already matches a railway depot.

## Fail-closed behaviour

Before startup becomes active, the plugin validates:

- both route-assignment call/test/branch sequences;
- each native or chainable inline-hook target;
- each patched instruction window;
- the native rail-length and carried-unload helper regions;
- the pointer-vector helper address.

Any failed required check stops plugin activation before the affected mechanic is exposed.
