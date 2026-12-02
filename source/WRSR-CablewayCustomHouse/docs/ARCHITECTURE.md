# Architecture

## Scope

The plugin redirects only the two calls to WRSR's central vehicle-transfer
routine made inside the cableway-cabin updater. Before modifying either call it
scans the complete executable text section and requires the exact 1.1.1.9
signature: ten callers in total, two inside the verified cableway routine.

All non-cableway callers remain native. Within the two redirected callbacks,
the engine accepts only a physical arrival whose `vehicle+0x528` and
`vehicle+0x4F8` station pointers are equal and whose building descriptor
matches this Workshop item.

## Identity and visit state

Workshop descriptor identities are discovered once and cached, including
negative results for ordinary cableway stations. Numeric workshop type IDs are
not used as stable identifiers.

A bounded role table associates each placed customs house with export or import
based on its first phase-1 arrival. A bounded visit table records the last
transfer phase and completion state for each cabin. Only a new phase-1 edge may
perform a transaction; repeated callbacks return the completed result.

## Export transaction

For every positive 16-byte `CargoAmount` record in the cabin:

1. Validate the live resource price and all accounting targets.
2. Zero the cabin amount first, making later callbacks idempotent.
3. Append WRSR's global export ledger.
4. Append the building export ledger.
5. Credit the selected currency balance.

No customs vehicle-action function is called. The cabin remains in service.

## Import selection and transaction

`Building+0xCE8` points to WRSR's native 0x198-byte cableway cargo-transfer
order. The first half is LOAD; its `+0x08..+0x10` vector contains the resources
selected in that building's UI.

The selector validates both the order vector and the cabin's own resource
records. It returns a resource only when exactly one distinct selected resource
is compatible with the cabin. There is no default commodity.

For the selected resource the engine:

1. Resolves cabin capacity from resource transport factors and vehicle type.
2. Caps quantity by free capacity and available currency.
3. Writes the cargo amount first.
4. Appends WRSR's global and per-building import ledgers.
5. Debits the live import cost once.

## Active WRSR 1.1.1.13 layout

| Native item | RVA/offset | Purpose |
| --- | ---: | --- |
| Economy ledger append | `0x2FDB00` | Import/export statistics |
| Central vehicle transfer | `0x68B330` | Verified call target |
| Cableway cabin updater | `0x6C07E0..0x6C1620` | Two redirected callers |
| Main game object | `0x9D4F10` | Economy vectors |
| Dollar balance | `0x9D5490` | Credit/debit |
| Ruble balance | `0x9D5498` | Credit/debit |
| Cabin cargo vector | `vehicle+0x3B8..+0x3C0` | 16-byte cargo records |
| Vehicle type pointer | `vehicle+0x1708` | Capacity metadata |
| Building cargo order | `building+0xCE8` | Native LOAD selection |
| Building currency | `building+0x9EC` | Display/statistics currency |

Every raw pointer and vector span used by a transaction is checked through the
TesmioLoader readable-pointer service; mutated regions are also checked for
writable page protection.
