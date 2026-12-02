# Adaptive hook compatibility

## Scope

Temporary Railway Track and its embedded upgrade module install fourteen fixed
code hooks in WRSR 1.1.1.9. Version 1.1.1 routes all of them through one
plugin-private adaptive resolver. This removes the assumption that every entry
must still contain native bytes when this plugin starts, while keeping strict
validation and fail-closed behaviour.

The proxy copies TesmioLoader's API-4 table and replaces only the private
`HookCode` slot. TesmioLoader's shared table is never modified.

## Accepted entry forms

The exact native signature is always preferred. If it differs, these existing
x64 entry-detour forms are recognised:

```text
FF 25 disp32                         RIP-indirect absolute jump
E9 rel32 / EB rel8                   relative jump
48 B8 imm64 FF E0                    mov rax,target; jmp rax
48 B8 imm64 50 C3                    mov rax,target; push rax; ret
49 BA imm64 41 FF E2                 mov r10,target; jmp r10
49 BB imm64 41 FF E3                 mov r11,target; jmp r11
```

The target bytes and resolved prior destination must be readable canonical
user-mode addresses. A destination cannot be this plugin's callback or point
inside the bytes about to be stolen.

Position-independent absolute forms can remain in TesmioLoader's copied
trampoline. Relative and external RIP-slot forms are installed by the loader,
but the plugin's saved-original pointer is prebound to the validated previous
callback and the loader receives a private throwaway output slot. This avoids
calling a trampoline that contains a relocated relative entry jump.

Unknown patches, malformed pointers, self-chains, unreadable destinations and
jumps into the stolen region are refused before installation. A refusal names
the exact hook in the log and leaves the target untouched.

## Coverage

The policy covers every `HookCode` request made by the main plugin and the
upgrade module. It includes railway submenu insertion, generic vector push,
GUI texture finalisation, command mapping, speed, cost, descriptor setup,
render filtering, resources, mesh/material path, planner preview, operational
path and native upgrade compatibility.

`ResourceGet` is called directly rather than hooked, so its live entry receives
the same native-or-recognised-detour validation. Command-alias and localisation
hooks operate through import slots and naturally chain the current IAT target.
The render identity seam is a return-address comparison and overwrites no code
entry.

The exact RVAs and stolen-byte lengths are listed in
`../Source/HOOKS_WRSR_1_1_1_9.md`.

## Diagnostics

The resolver announces itself once:

```text
temporary_track  v1.1.1 adaptive HookCode proxy active: exact native signatures plus recognised pre-existing detour chaining
```

A supported collision records the prior chain:

```text
temporary_track  adaptive hook chained: <hook name> via <detour kind> -> <prior callback>
```

An unsafe collision is explicit:

```text
temporary_track  adaptive hook refused: <hook name> target=<address> has an unknown or unsafe entry layout
```

## Safety boundary

The accepted list is intentionally bounded. Arbitrary modified machine code
cannot be relocated safely without instruction decoding and an ownership
protocol. A future plugin using a different entry form will therefore cause a
named, non-destructive refusal instead of a guessed chain or crash.
