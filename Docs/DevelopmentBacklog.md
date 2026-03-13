# Development Backlog

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine evaluation scorecard](./EngineEvaluationScorecard.md)

## Purpose
This backlog turns the milestone roadmap into directly executable work. Phase 0 tasks remain recorded for traceability, Phase 1 tasks capture the completed engine spike, and the next planned tasks point directly into Phase 2 foundation work.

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
| P0-010 | M0.4 | repo admin | Align the remote default branch to `main` once a remote is created or attached. | remote exists | Remote host, default branch, and local docs all agree on `main` as trunk. | Done |

## Phase 1 Backlog
| ID | Milestone | Workstream | Task | Depends On | Acceptance Criteria | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P1-001 | M1.1 | documentation | Build the weighted engine scorecard and hard-gate checklist for Godot-first evaluation. | Phase 0 baseline complete | Criteria cover camera, simulation, save/load, UI, grid/world, profiling, Windows packaging, and solo productivity. | Done |
| P1-002 | M1.2 | engineering | Initialize the Godot project and create a minimal 3D spike scene in the repo root. | P1-001 | `project.godot` boots, `Main.tscn` loads, and the project can be committed as the selected-engine baseline. | Done |
| P1-003 | M1.2 | gameplay engineering | Implement camera pan/zoom, logical grid placement/selection, externalized building definitions, HUD, and simulation tick behavior. | P1-002 | The spike proves zoom, placement, data-driven content loading, and visible tick updates. | Done |
| P1-004 | M1.3 | systems | Add save/load, input actions, debug visibility, and a command-line smoke-test path for the spike. | P1-003 | Spike state saves and reloads, HUD exposes debug counters, and command-line validation exits cleanly. | Done |
| P1-005 | M1.3 | release ops | Verify Windows export templates, produce a Windows Desktop build, and launch the exported binary. | P1-004 | A Windows build is exported successfully and the executable launches with the spike smoke-test path. | Done |
| P1-006 | M1.4 | documentation | Record the Godot decision, update architecture/risk/release docs, and explicitly close the Unity fallback branch path. | P1-001, P1-005 | Engine decision docs exist, no active repo docs treat the engine as unresolved, and Phase 2 can begin without further engine debate. | Done |

## Phase 2 Handoff Backlog
| ID | Milestone | Workstream | Task | Depends On | Acceptance Criteria | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P2-001 | M2.1 | engineering | Replace the spike monolith with a production bootstrap scene and subsystem ownership boundaries. | P1-006 | `Main.tscn` no longer owns all runtime logic and subsystem responsibilities are explicit. | Planned |
| P2-002 | M2.1 | data | Expand the spike config into reusable data definitions for resources, buildings, needs, eras, and unlocks. | P1-006 | Config loaders can ingest Phase 2 data without hardcoded gameplay tables. | Planned |
| P2-003 | M2.2 | systems | Implement a time-step simulation skeleton with pause, game speed, and ordered update phases. | P2-001 | One sandbox session can tick predictably with debug-visible cadence. | Planned |
| P2-004 | M2.3 | world | Build the world/map stub, buildability rules, and resource-node placeholder placement. | P2-001, P2-002 | One sandbox map can host foundation placement and resource simulation inputs. | Planned |
| P2-005 | M2.4 | persistence | Replace the spike save format with a versioned save root, validation, and migration hooks. | P2-002, P2-003 | Save/load failures are explicit and future schema changes have a migration path. | Planned |
| P2-006 | M2.5 | tooling | Build a reusable debug overlay for tick timing, selected cell data, resource state, and save/load diagnostics. | P2-003, P2-004, P2-005 | Debug information is available without editing gameplay scripts for each inspection pass. | Planned |

## Next Up: Phase 2 Foundation
- Promote the Godot spike as the merge candidate and keep Unity out of trunk.
- Break `Source/Core/SpikeController.gd` into production subsystems before new gameplay depth is added.
- Convert the spike save/config patterns into versioned reusable loaders.
- Preserve the smoke-test command path so future Phase 2 regressions can reuse it.