# Architecture Direction

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine decision](./EngineDecision.md)

## Purpose
This document defines the selected technical direction for Chronicles of Civilization after the Phase 1 engine spike. It replaces the Phase 0 engine-agnostic baseline with the working assumptions that Phase 2 should build on.

## Selected Engine Direction
- Chosen engine: `Godot 4.6.1 stable`
- Primary scripting approach: `GDScript` for runtime iteration speed during solo development
- Content definition approach: external JSON/config data for buildings, resources, and future balance values
- UI approach: Godot `Control`-based HUD, overlays, and drill-down panels
- Save path approach: versioned data stored under `user://`
- Packaging approach: built-in Godot Windows Desktop export preset

## Current Phase 1 Spike Foundation
| Artifact | Role | Phase 2 Handling |
| --- | --- | --- |
| `project.godot` | root project configuration | keep and evolve as the primary project file |
| `Main.tscn` | minimal executable spike scene | replace with a production bootstrap scene when Phase 2 subsystem layout is ready |
| `Source/Core/SpikeController.gd` | all-in-one validation controller for camera, placement, tick, HUD, save/load | split into dedicated simulation, input, camera, UI, and persistence scripts in Phase 2 |
| `Config/spike_buildings.json` | proof that building definitions can load from external data | expand into a broader schema for buildings, resources, needs, eras, and unlocks |
| `export_presets.cfg` | Windows Desktop export proof | keep, refine filters, and reuse for future dev/QA/release presets |

## Phase 2 Production Targets
| Subsystem | Direction | Immediate Next Step |
| --- | --- | --- |
| Bootstrap | keep a thin root scene that wires subsystems together | replace the spike monolith with production scene and script ownership |
| Simulation loop | fixed cadence with explicit ordering for economy, needs, and world updates | implement `M2.2` time-step skeleton with pause and speed control |
| Input | rely on Godot `InputMap` actions instead of raw key reads | preserve the spike action pattern and expand it for simulation and UI controls |
| Camera and selection | keep god-view pan/zoom and logical grid selection | move camera and selection code into dedicated scripts during `M2.5` |
| Data model | keep gameplay values externalized and version-aware | define reusable config loaders for resources, buildings, needs, eras, and events in `M2.1` |
| Persistence | store a versioned root object and validate loads explicitly | turn spike JSON save/load into a versioned schema in `M2.4` |
| UI and debug | keep fast Control-based iteration and visible debug counters | build a reusable debug overlay and sandbox HUD foundation in `M2.5` |
| World representation | keep a logical grid/tile abstraction for placement and future resources | create the map/world stub and buildability rules in `M2.3` |

## Architectural Constraints
- Do not preserve cross-engine abstractions now that the engine is selected.
- Do not scale `SpikeController.gd` into production without decomposition.
- Keep save data, tuning values, and unlock logic editable without recompiling core gameplay logic.
- Preserve Windows-first packaging as the primary build path until a later platform decision changes scope.
- Favor simple, inspectable structures over prematurely generic frameworks.

## Remaining Open Decisions
- Final citizen representation model: aggregate, individual, or hybrid.
- Final save schema version number strategy and migration workflow.
- Exact world/resource data structure for terrain, occupancy, and path/resource queries.
- Whether some config should move from JSON into native Godot `Resource` assets after Phase 2 foundations are stable.
- Localization system timing for player-facing strings beyond the spike placeholder text.