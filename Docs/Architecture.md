# Architecture Baseline

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md)

## Purpose
This document defines the engine-agnostic technical baseline for Chronicles of Civilization at Phase 0. It is intentionally structural rather than implementation-specific so that Phase 1 can evaluate Unity and Godot against a shared technical target.

## Current Technical Intent
- Support a city-builder simulation that can scale from a small Stone Age settlement into a stable Medieval city within EA scope.
- Preserve a clear separation between simulation, data, UI presentation, persistence, and content.
- Favor readable, debuggable systems over clever abstractions.
- Keep balance, unlocks, buildings, resources, and citizen need definitions data-driven.

## Planned Subsystems
| Subsystem | Responsibility | Phase Anchor |
| --- | --- | --- |
| Simulation loop | time stepping, game speed, paused state, deterministic-ish update cadence | Phase 2 |
| Citizen needs | need state, fulfillment checks, productivity/happiness pressure | Phases 2-4 |
| Economy | harvesting, production chains, pricing, trade, taxes, budgets | Phases 2, 3, 5 |
| World layer | terrain, resources, buildable areas, AI city-state placement | Phases 2, 5 |
| UX layer | HUD, overlays, reports, drill-down panels, accessibility | Phases 3, 7 |
| Persistence | save/load, versioning, migration notes, validation | Phases 2, 9 |
| Tooling and debug | logging, overlays, profiling hooks, data inspection | Phases 2, 9 |
| Release operations | build packaging, versioning, archival, storefront readiness | Phases 10-11 |

## Engine-Agnostic Constraints
- No engine-specific folder layout or scene/prefab conventions are locked yet.
- All core gameplay data should be serializable and editable outside of hardcoded logic.
- Save/load needs version awareness from the first implementation pass.
- Camera, zoom, and map representation must support both city overview and close inspection.
- The architecture should tolerate part-time solo development and incremental delivery.

## Integration Boundaries
- `Assets/` stores source-controlled art, audio, fonts, and UI materials.
- `Source/` is the future home for runtime logic once the engine is selected.
- `Config/` should hold game tuning and non-code definitions where practical.
- `Tests/` should eventually contain automated checks plus references for manual regression.
- `Tools/` should house scripts or helpers that support validation and content workflows.

## Open Technical Decisions for Phase 1
- Final engine selection: Unity vs Godot.
- Specific save format and persistence approach.
- Exact citizen representation model: aggregate, individual, or hybrid.
- Final map data structure and path/resource modeling strategy.
- Rendering and streaming approach needed for seamless zoom.
