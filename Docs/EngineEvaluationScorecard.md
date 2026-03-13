# Engine Evaluation Scorecard

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine decision](./EngineDecision.md)

## Purpose
This scorecard records the Phase 1 engine evaluation using the approved Godot-first decision rule. Godot was evaluated first, Unity was only eligible as a fallback if Godot failed the hard gates after the allowed recovery pass.

## Evaluation Rules
- Primary candidate: `Godot 4.6.1 stable`
- Fallback candidate: `Unity`, only if Godot failed one or more hard gates after recovery
- Spike scope: 3D god-view camera, logical grid placement/selection, data-driven content loading, visible simulation tick, lightweight HUD, save/load, and Windows export
- Outcome rule: if Godot passes all hard gates and reaches a viable score, do not run Unity

## Weighted Scorecard
| Criterion | Weight | Godot Score | Notes |
| --- | --- | --- | --- |
| Camera/zoom workflow | 20 | 18 | Implemented a playable god-view camera with pan, zoom clamping, and direct smoke-test validation. Remaining work is polish, not feasibility. |
| Simulation/data architecture ergonomics | 15 | 14 | A small GDScript scene was enough to load external JSON data and drive visible simulation ticks. Production decomposition still belongs to Phase 2. |
| Save/load and serialization practicality | 15 | 14 | JSON save data under `user://` was straightforward to inspect and restore. Phase 2 still needs explicit versioning and migration hooks. |
| UI/HUD/overlay workflow | 10 | 8 | Control-based HUD iteration was quick and readable for a solo spike. Deeper reporting and inspector workflows remain unproven. |
| Grid/tile/world representation and placement tooling | 10 | 8 | Logical grid placement and selection were simple to implement and easy to reason about. Advanced terrain and path/resource concerns remain future work. |
| Profiling and performance visibility | 10 | 7 | The spike exposes FPS and tick timing, and Godot includes built-in profiling tools. Large-scale sim profiling is still deferred. |
| Windows packaging and debug workflow | 10 | 8 | Windows export worked with official templates. The only friction was template folder normalization and restricted-environment user-data setup. |
| Solo productivity, docs, ecosystem, and community support | 10 | 9 | The project reached all required Phase 1 gates quickly with a small code footprint and clear built-in tooling. |
| Total | 100 | 86 | Godot cleared all hard gates and achieved a strong solo-friendly score. |

## Hard Gate Checklist
| Gate | Result | Evidence |
| --- | --- | --- |
| Project initializes cleanly and can be committed | Pass | `--editor --quit` import completed after script cleanup; repo now contains a stable Godot project root. |
| 3D camera supports playable city-builder pan/zoom | Pass | Spike camera pan and zoom helpers work in-scene and are exercised by smoke validation. |
| Primitive placement and selection works on a logical map surface | Pass | `Main.tscn` plus `SpikeController.gd` place and select buildings on a logical grid using hovered cells. |
| Data-driven content loads without hardcoded inline lists | Pass | `Config/spike_buildings.json` loads building definitions for placement and simulation values. |
| Visible simulation tick updates state on cadence | Pass | Spike HUD displays tick count, stock, and production; smoke test advanced to `tick=1` with expected stock result. |
| Save/load restores minimal spike session state | Pass | Smoke test saved then restored camera state, placements, selected building, resource stock, and tick count. |
| A Windows build/export can be produced and launched | Pass | `Windows Desktop` export produced `Builds/chronicles_phase1_godot.exe`, and the exported binary launched successfully. |
| Basic debug/profiling visibility exists for frame/tick inspection | Pass | HUD shows FPS and last tick milliseconds; the spike also supports command-line smoke logging. |

## Godot Spike Artifacts
- `project.godot`
- `Main.tscn`
- `Source/Core/SpikeController.gd`
- `Config/spike_buildings.json`
- `export_presets.cfg`

## Tool And Plugin Shortlist
- Selected baseline toolchain: Godot 4.6.1 stable editor plus official 4.6.1 export templates
- Required plugins for the spike: none
- Phase 2 recommendation: keep plugin count at zero until a clear production bottleneck justifies extra maintenance cost
- Deferred optional evaluations: localization helpers, CSV/JSON authoring helpers, or terrain/debug tooling only if native workflows become painful

## Packaging And Environment Notes
- The spike used a workspace-local Godot tool cache under `Builds/_toolcache/godot-4.6.1` so the evaluation stayed self-contained.
- In restricted sandbox runs, `APPDATA` and `LOCALAPPDATA` were redirected into `Builds/` to make `user://` save/log paths writable.
- The export template archive required flattening the nested `templates/` folder so Godot could find `windows_debug_x86_64.exe` and `windows_release_x86_64.exe` at the expected path.
- The export preset now excludes `Builds/*` from packaging to avoid bundling local tool caches or save artifacts.

## Comparative Summary
| Candidate | Status | Hard Gates | Score | Summary |
| --- | --- | --- | --- | --- |
| Godot 4.6.1 stable | Evaluated | 8 of 8 passed | 86 of 100 | Chosen engine. Passed the full spike and export path without requiring fallback. |
| Unity | Not run | Not applicable | Not scored | Fallback branch was intentionally not created because Godot passed the decision gate first. |

## Recommendation
Promote the Godot spike branch as the Phase 1 merge candidate, treat Unity as rejected for the current roadmap, and start Phase 2 directly on the Godot foundation. Do not reopen the engine debate unless a critical blocker appears before Phase 2 exit and is documented formally.