# Release Checklist

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine evaluation scorecard](./EngineEvaluationScorecard.md)

## Purpose
This checklist tracks milestone sign-off and release-readiness requirements. It begins with Phase 0 exit tasks and now includes the Phase 1 engine decision exit checks.

## Phase 0 Exit Checklist
Validated on 2026-03-13.
- [x] `README.md` reflects the current EA scope and current phase.
- [x] `CHANGELOG.md` is initialized with an `Unreleased` section.
- [x] `.gitignore` and `.gitattributes` are present and reviewed.
- [x] Neutral scaffold directories exist and are tracked where appropriate.
- [x] Operating docs exist for architecture, balance, performance, playtesting, risks, decisions, release, and backlog.
- [x] Backlog tasks are mapped to `M0.1` through `M0.4`.
- [x] Branch guidance refers to `main` and includes remote follow-up for default branch alignment.
- [x] Phase 1 preparation tasks are identified.

## Phase 1 Exit Checklist
Validated on 2026-03-13.
- [x] `Docs/EngineEvaluationScorecard.md` exists and records weighted criteria plus hard-gate outcomes.
- [x] `Docs/EngineDecision.md` records the chosen engine, rejected-engine summary, and no-migration rule.
- [x] The Godot project imports cleanly from the repo root.
- [x] Camera pan/zoom, logical placement/selection, externalized data loading, simulation tick, and save/load are validated by spike smoke test.
- [x] A Windows Desktop build exports successfully from the selected engine.
- [x] The exported Windows build launches and leaves the expected spike save-state footprint.
- [x] README, architecture, backlog, risk register, and decision log all reflect Godot as the chosen engine.
- [x] Unity fallback is explicitly recorded as not required because the primary Godot spike passed the gate.

## Future Milestone Review Template
- [ ] Exit criteria for the phase are explicitly reviewed.
- [ ] Open risks are updated.
- [ ] Decision log reflects any scope or workflow changes.
- [ ] Backlog is reprioritized for the next phase.
- [ ] Changelog is updated if player-visible or workflow-significant changes occurred.

## Early Access Placeholder Sections
### Feature Lock
- [ ] Placeholder for Phase 10 review items.

### Release Candidate
- [ ] Placeholder for RC validation items.

### Launch Day
- [ ] Placeholder for launch execution and hotfix readiness.