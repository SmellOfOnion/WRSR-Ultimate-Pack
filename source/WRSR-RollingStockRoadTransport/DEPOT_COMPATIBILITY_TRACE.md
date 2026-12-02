# Railway-depot compatibility trace

## Intended boundary

- A qualifying road vehicle carrier may select a railway depot as a delivery stop.
- Carried wagons and locomotives may be inserted into that depot.
- The road carrier itself may not be bought from, admitted to, or stored inside the railway depot.

## WRSR 1.1.1.9 call paths

`FUN_1403e2900` is the shared building/vehicle compatibility function. The supplied 1.1.1.9 executable contains thirteen direct calls to it.

Only two calls belong to `FUN_1402b2dd0`, the route-stop validation and commit path:

```text
0x002B33D0  selected-vehicle route validation
0x002B385D  route-stop commit validation
```

The plugin checks the native return address and permits its road-carrier-to-rail-depot exception only at those two sites. Both complete call/test/branch sequences are validated before hooks are installed.

## Purchase and storage

`FUN_1403dda40` builds the depot purchase list. Its call to `FUN_1403e2900` is not in the allowlist and uses the native result. Railway depots therefore retain their rail-only purchase menu.

Depot-management and direct-storage callers are also outside the allowlist and remain native. The road carrier is not inserted into railway-depot storage.

## Unloading

`FUN_14068a110` processes carried vehicles individually. It validates the carried wagon or locomotive rather than presenting the road carrier as depot stock. Native rail-depot compatibility is therefore already correct for the object being inserted.

Immediately before `FUN_14067db00` advances a completed railway-depot route stop, the plugin invokes the validated native carried-unload routine. The current indexed route stop must itself be a railway depot. Customs houses and later unrelated stops cannot trigger the transfer.

## Hook scope

No purchase-menu hook, depot inventory hook, building highlighter hook, polling loop, or global building-type mutation is installed. The shared compatibility hook exists because the route assignment and purchase paths share the same native function, but its behavioural override is restricted to the two audited route callers.
