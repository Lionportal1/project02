# Decision Log

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine decision](./EngineDecision.md)

## Purpose
This log records project-level decisions that change scope, workflow, architecture direction, or release expectations. Each entry should make the downstream consequence explicit.

## Entries

### DL-001 - Lock Early Access Scope
- Date: 2026-03-13
- Context: The roadmap required a realistic scope for a part-time solo project.
- Decision: Early Access will target a Windows-first release with Stone Age and Medieval fully playable.
- Rationale: This keeps the content arc large enough to sell the vision without committing to the full four-era progression too early.
- Consequences: Industrial and Modern remain deferred; all planning and implementation must be checked against this two-era ceiling.

### DL-002 - Sandbox-Only Onboarding for EA
- Date: 2026-03-13
- Context: The project needs to preserve limited content bandwidth for simulation depth and usability.
- Decision: EA will not ship with a scripted tutorial or scenario campaign.
- Rationale: UI clarity, overlays, and tooltips are more scalable for a solo project than authored onboarding content.
- Consequences: Phase 7 usability quality becomes a release-critical workstream.

### DL-003 - Engine Selection Deferred to Phase 1
- Date: 2026-03-13
- Context: The repo baseline was built before the engine choice was finalized.
- Decision: Phase 0 remained engine-agnostic and reserved Unity vs Godot for a Phase 1 spike and scorecard.
- Rationale: This avoided premature project lock-in while still allowing documentation and repo structure to proceed.
- Consequences: No engine-specific files, CI, or content pipeline rules were allowed into the repo during Phase 0.

### DL-004 - Trunk Alignment to `main`
- Date: 2026-03-13
- Context: The repository began on `master`, but the workflow docs target `main`.
- Decision: Local and remote trunk naming are aligned to `main`.
- Rationale: This keeps local workflow, remote state, and documentation consistent.
- Consequences: README, backlog, and release/admin notes all refer to `main`; pull requests should target `main`.

### DL-005 - Select Godot 4.6.1 Stable As The Project Engine
- Date: 2026-03-13
- Context: Phase 1 required a Godot-first spike, hard-gate validation, and a no-ambiguity engine decision before foundation work could begin.
- Decision: Godot 4.6.1 stable is the sole engine for Phase 2 and beyond unless a future critical blocker formally reopens the decision.
- Rationale: Godot passed all hard gates in the Phase 1 spike, supported the required camera/placement/tick/save/export workflow, and fit solo iteration speed without requiring a Unity fallback branch.
- Consequences: The repo now tracks `project.godot`, `Main.tscn`, GDScript-based runtime work, Godot `InputMap` actions, JSON-config loading, and the Windows Desktop export preset as the production baseline.