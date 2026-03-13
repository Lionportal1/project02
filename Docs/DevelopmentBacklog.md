# Development Backlog

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md)

## Purpose
This backlog turns the milestone roadmap into directly executable work. Phase 0 tasks are mapped to `M0.1` through `M0.4` and use explicit acceptance criteria so the baseline can be signed off cleanly.

## Status Legend
- `Done`: implemented and verified in the repo
- `Planned`: approved but not yet started
- `Blocked`: cannot proceed until a dependency is resolved

## Phase 0 Backlog
| ID | Milestone | Workstream | Task | Depends On | Acceptance Criteria | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P0-001 | M0.1 | design | Decompose the GDD into production pillars and confirm every major section has a roadmap home. | milestone doc present | Phase 0 roadmap section maps all major GDD areas or defers them explicitly. | Done |
| P0-002 | M0.1 | documentation | Preserve the milestone doc as the project planning source of truth. | P0-001 | `Docs/Chronicles_of_Civilization_EA_Milestone_Document.md` remains present and referenced by the README and operating docs. | Done |
| P0-003 | M0.2 | production planning | Write the repo baseline summary, locked assumptions, and EA scope framing into root project docs. | P0-001 | `README.md` and `CHANGELOG.md` summarize scope, phase, and repo purpose without contradicting the roadmap. | Done |
| P0-004 | M0.2 | repo governance | Add engine-agnostic `.gitignore` and `.gitattributes` rules for repo hygiene and LFS. | P0-003 | Build outputs are ignored, Git LFS patterns exist for large binary assets, and rules do not assume a specific engine. | Done |
| P0-005 | M0.2 | repo setup | Create a neutral tracked scaffold for assets, source, config, tests, tools, and builds. | P0-004 | Required directories exist, empty tracked placeholders exist where needed, and `Builds/` remains ignored. | Done |
| P0-006 | M0.3 | documentation | Create the operating doc pack for architecture, balance, performance, playtesting, risks, decisions, and release readiness. | P0-003 | Each required document exists, has a narrow purpose, and links back to the milestone doc where relevant. | Done |
| P0-007 | M0.3 | workflow | Align local trunk naming to `main` and document the future remote-alignment follow-up. | P0-003 | Local trunk naming is updated, docs refer to `main`, and a backlog/admin note remains for remote default-branch alignment. | Done |
| P0-008 | M0.4 | production planning | Build a concrete backlog for Phase 0 closeout and Phase 1 handoff. | P0-006, P0-007 | Backlog tasks map to `M0.1`-`M0.4`, include acceptance criteria, and point to immediate next work. | Done |
| P0-009 | M0.4 | review | Run a Phase 0 baseline verification pass across repo structure and documents. | P0-004, P0-005, P0-006, P0-008 | Repo state and docs are checked against the Phase 0 test plan and any gaps are recorded. | Done |
| P0-010 | M0.4 | repo admin | Align the remote default branch to `main` once a remote is created or attached. | remote exists | Remote host, default branch, and local docs all agree on `main` as trunk. | Blocked |

## Next Up: Phase 1 Preparation
- Prepare the Phase 1 engine evaluation scorecard structure.
- Define the minimum Unity/Godot spike feature list.
- Confirm Windows packaging, save/load feasibility, zoom, and data-driven content loading are in the spike acceptance criteria.
- Revisit the risk register after the engine decision is made.

