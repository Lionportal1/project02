# Decision Log

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md)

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
- Context: The repo baseline is being built before the engine choice is finalized.
- Decision: Phase 0 remains engine-agnostic; Unity vs Godot is resolved in Phase 1 through a spike and scorecard.
- Rationale: Avoids premature project lock-in while still allowing documentation and repo structure to proceed.
- Consequences: No engine-specific files, CI, or content pipeline rules are allowed into the repo during Phase 0.

### DL-004 - Trunk Alignment to `main`
- Date: 2026-03-13
- Context: The repository began on `master`, but the workflow docs target `main`.
- Decision: Local trunk naming is aligned to `main` during Phase 0; remote default branch alignment is deferred until a remote exists.
- Rationale: Keeps local workflow consistent with documentation without inventing remote state that does not yet exist.
- Consequences: README, backlog, and release/admin notes must all refer to `main`; a future repo-admin task remains open for remote alignment.
