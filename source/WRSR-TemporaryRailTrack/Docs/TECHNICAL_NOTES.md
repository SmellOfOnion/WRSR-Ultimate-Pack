# Technical notes — v1.1.1

## Runtime model

The mod adds an independent `rail_temporary` construction command. It clones
the native wooden-rail descriptor for entry into the railway pipeline, then
assigns the completed path the dedicated railway subtype `3`. Subtype-specific
hooks provide costs, speed, UI metadata, preview and operational rendering.
Wooden railway remains subtype `0`.

The upgrade detour preserves the game's native result first. It extends only a
failed native check where the manager is the railway manager and the existing
path is subtype `3`. All other managers, paths and subtypes pass through
unchanged.

## Adaptive hook interoperability

All fourteen fixed code-hook installations use a private copy of the
TesmioLoader API-4 table. Only this plugin's private `HookCode` member is
replaced, so no other plugin inherits its resolver policy.

For each installation, the resolver first accepts the exact WRSR 1.1.1.9
signature. If the entry was already changed, it recognises a bounded set of
common x64 detours and validates their source, destination and stolen-byte
relationship before chaining them. Relative and external RIP-slot forms are
bound directly to the prior callback so the plugin never executes an
incorrectly relocated relative trampoline. Unknown instruction layouts,
self-chains, unreadable destinations and jumps into the stolen region are
refused before the entry is modified.

This policy applies to all fixed code hooks rather than a special case for one
mod or one RVA. The direct `ResourceGet` dependency has equivalent callable
entry validation. Import-table hooks use TesmioLoader's normal current-target
chain.

See `ADAPTIVE_HOOK_COMPATIBILITY.md` for the accepted forms and complete target
inventory.

## Large descriptor registries

WRSR's global tool registry grows with the loaded building catalog. Earlier
plugin-side bounds rejected valid registries above 4,096 live entries or 8,192
reserved entries, even though the native vector has no equivalent limit. That
produced the rare sequence where `rail_temporary` was appended but could not be
found for submenu insertion.

The v1.1.1 resolver permits up to 65,536 live and 131,072 reserved descriptors.
It retains pointer ordering, `0x2d0` stride alignment, non-empty registry,
manager readability and per-entry readability checks. It removes only the
redundant multi-megabyte whole-allocation read and identifies the descriptor by
its unique `rail_temporary` command rather than mutable icon metadata.

## WRSR 1.1.1.9 and API 4

The fixed targets, signatures and calling conventions were compared with the
provided WRSR 1.1.1.9 executable decompilation and Ghidra records. The speed
gateway's build-specific RIP-relative operands are read from its immutable
signature copy, so an earlier compatible detour cannot corrupt generated speed
preservation code.

`TsmPluginApiVersion` returns `4`; initialization and startup require host API
4. The separate tool is not exposed unless mandatory speed, cost, planner,
path-identity and render support is installed.

## Native placement, assets and DLC

WRSR 1.1.1.9 permits railway paths to be placed across existing railway paths.
Temporary track follows the same native behaviour and does not add a crossing
restriction.

No Workshop asset or balance value changed in v1.1.1. The required hooks use
the base-game railway system, and the asset root is supplied by Workshop item
`3778730862`. No DLC object, entitlement, research definition or asset path is
required.
