# Playtest Checklist

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md)

## Purpose
This checklist provides a repeatable manual review path for milestone validation. It starts with Phase 0 baseline checks and includes the structure for future gameplay smoke tests.

## Phase 0 Baseline Checks
Verified on 2026-03-13.
- [x] Root repo files exist: `README.md`, `CHANGELOG.md`, `.gitignore`, `.gitattributes`.
- [x] Neutral scaffold folders exist for `Assets`, `Source`, `Config`, `Tests`, `Tools`, and `Builds`.
- [x] The milestone doc remains the roadmap source of truth.
- [x] All Phase 0 operating docs exist and cross-link correctly.
- [x] Branch naming guidance refers to `main` as trunk.
- [x] Backlog tasks are mapped to `M0.1` through `M0.4`.
- [x] Git LFS baseline patterns cover large art, audio, model, and video assets.

## Future Gameplay Smoke Test Template

### Launch and Session Flow
- [ ] Game launches without crash.
- [ ] Main menu is functional.
- [ ] A new settlement can be started.
- [ ] A save can be created, loaded, and resumed.

### Core Loop
- [ ] Player can assess city state.
- [ ] Player can place or manage structures.
- [ ] Simulation responses are visible and understandable.
- [ ] Speed controls and pause management work correctly.

### UI Readability
- [ ] Top-level HUD shows critical state.
- [ ] Drill-down panels answer immediate player questions.
- [ ] Overlays are readable and correctly labeled.
- [ ] Tooltip detail settings work as expected.

### Regression Review
- [ ] No blocker regression from the last completed phase.
- [ ] Known issues are rechecked before milestone sign-off.
- [ ] Build notes are updated after test completion.

