# Engine Decision

See also: [Engine evaluation scorecard](./EngineEvaluationScorecard.md), [Architecture direction](./Architecture.md)

## Decision
- Decision date: `2026-03-13`
- Phase gate: `M1.4 - Engine decision gate passed`
- Selected engine: `Godot 4.6.1 stable`
- Decision owner: Solo developer
- Branch outcome: `codex/spike-phase1-godot` is the winning Phase 1 merge candidate

## Why Godot Won
- Godot passed all eight Phase 1 hard gates on the primary spike path.
- The spike proved the required city-builder camera, logical placement, data-driven loading, visible simulation tick, save/load flow, and Windows export path in one branch.
- The runtime code stayed small and readable enough for part-time solo iteration.
- Built-in UI, scripting, and export tooling were sufficient without adding plugins or external engine dependencies.

## Rejected Engine Summary
- Unity was not executed as a fallback spike because the approved Phase 1 rule only permits the fallback after Godot fails the hard gates.
- Godot did not fail the gate, so creating a Unity branch would have violated the decision rule and diluted focus.
- Unity is therefore rejected for the current project phase by process and outcome, not because a Unity spike was proven impossible.

## No-Migration Rule
- Phase 2 and later work target Godot only.
- Do not maintain cross-engine abstractions or duplicate Unity artifacts on trunk.
- Do not reopen engine comparison because of preference alone.
- Reconsider the engine only if a documented critical blocker prevents Phase 2 exit and no practical Godot mitigation exists.

## Direct Phase 2 Consequences
- Build the production runtime around Godot scenes, GDScript, `InputMap`, `Control` UI, JSON/config loading, and `user://` persistence.
- Replace the spike monolith with dedicated subsystem ownership before adding more gameplay depth.
- Keep Godot pinned to `4.6.1 stable` until a deliberate upgrade plan is documented.
- Preserve the Windows Desktop export preset as the primary packaging path.

## Evidence Snapshot
- Editor import passed with `--editor --quit`.
- Headless smoke test passed with `SMOKE_TEST: PASS` and restored placements, camera, tick, and stock state.
- Windows export produced `Builds/chronicles_phase1_godot.exe`.
- The exported build launched and wrote the expected spike save payload.

## Implementation Note
`Source/Core/SpikeController.gd` is a validation artifact that proved the engine fit. It should inform Phase 2 decomposition, but it should not become the final production architecture unchanged.