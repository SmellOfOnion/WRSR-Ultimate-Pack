# v1.0.1 Crash / RML Launch-Abort Diagnosis

## Observed failure

RML did not record a WRSR access violation. The loader's fail-closed bootstrap aborted the trial game process because Factory Connections Enhanced failed to start after Pedestrian Lamp Direction had already installed a hook on the same pedestrian-action entry.

Relevant sequence from the supplied logs:

1. Pedestrian Lamp Direction v1.0.0 starts first and installs `PedestrianLampDirection suppress carrier action` at `SOVIET64.exe+0x3D68B0`.
2. Factory Connections Enhanced v1.0.0 starts later. Its first three hooks install successfully.
3. FCE requests its pedestrian-action scope hook at `SOVIET64.exe+0x3D68B0`.
4. Current bytes are now RML's `FF 25` absolute-jump publication to Pedestrian Lamp Direction, while FCE supplies the original vanilla bytes as its expected sequence.
5. RML reports `[HOOK TARGET CHANGED] ... refusing to chain`.
6. FCE logs `pedestrian action scope hook failed` and returns `1`.
7. Because FCE already installed hooks earlier in its start phase, RML reports `[PLUGIN INITIALIZATION FAILED]` and aborts the trial process rather than continue with a partial hook transaction.

The session summary consequently reports Factory Connections Enhanced start failure and one final hook-chain audit issue.

## Why v1.0.0 was load-order sensitive

v1.0.0 inherited the command name `pedestrianway_cancel` from its toolbar donor. WRSR's construction-frame dispatch recognizes that literal command and routes it to the pedestrian action function, so Pedestrian Lamp Direction had to intercept `FUN_1403d68b0` to suppress native deletion.

This was safe only when a compatible owner such as FCE was already installed and Pedestrian Lamp Direction chained on top. In the reverse order, FCE v1.0.0 did not accept the already-published entry bytes.

## v1.0.1 fix

v1.0.1 changes the custom descriptor command name to `pedestrian_lamp_direction_tool`. The WRSR 1.1.1.9 construction frame does not recognize that command and therefore does not dispatch it into pedestrian delete/construction logic.

Pedestrian Lamp Direction can consequently remove its `0x3D68B0` hook entirely. Its direct single-click behavior remains on the construction-frame hook, where it queries the nearest pedestrian segment and reverses supported lit paths.

This removes the shared hook collision rather than trying to force FCE to accept Pedestrian Lamp Direction's detour.
