# Risk Register

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md), [Engine decision](./EngineDecision.md)

## Purpose
This register tracks the highest-impact delivery risks for the project. It should be updated whenever a risk changes materially in likelihood, impact, mitigation strategy, or trigger state.

## Active Risks
| ID | Risk | Likelihood | Impact | Owner | Mitigation | Trigger | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R-001 | Early Access scope expands beyond Stone Age + Medieval. | High | High | Solo developer | Keep later eras and advanced features explicitly deferred in roadmap and release messaging. | New tasks or promises reference Industrial, Modern, or out-of-scope features. | Open |
| R-002 | Engine selection drags beyond Phase 1 and blocks foundation work. | Low | High | Solo developer | Phase 1 selected Godot 4.6.1 stable and closed the engine debate; only reopen with a documented critical blocker. | Any proposal attempts to restart engine evaluation during Phase 2 without a blocker record. | Closed |
| R-003 | Part-time solo capacity causes milestone slip. | High | High | Solo developer | Favor scope discipline, short feedback loops, and visible backlog priorities. | Tasks remain open across multiple milestone reviews without reduction in scope. | Open |
| R-004 | Save/load design is delayed and becomes fragile later. | Medium | High | Solo developer | Enforce persistence work in Phase 2 and keep migration notes from first implementation. | Save work is deferred past core simulation foundation. | Open |
| R-005 | Performance ceiling is lower than expected at meaningful city sizes. | Medium | High | Solo developer | Set provisional budgets early and validate city-size ceilings before release prep. | Prototype frame time or load time exceeds documented budget. | Open |
| R-006 | Sandbox-only onboarding fails because the UI is not readable enough. | High | High | Solo developer | Invest in overlays, reports, tooltips, and usability checks before content polish. | New-player testing shows repeated confusion about core systems. | Open |
| R-007 | Economy and trade rules become too complex to tune solo. | Medium | Medium | Solo developer | Keep formulas readable, expose them in debug/reporting tools, and simplify early. | Frequent balancing changes do not improve clarity or stability. | Open |
| R-008 | Art and audio throughput becomes the bottleneck for EA marketability. | Medium | Medium | Solo developer | Reserve late-phase budget for bounded outsourcing if needed. | Placeholder content remains dominant near Phase 8 exit. | Open |
| R-009 | Repo governance drifts away from trunk-based workflow. | Low | Medium | Solo developer | Keep `main` as trunk, require short-lived branches, and avoid direct trunk commits. | Remote defaults, branch policy, or doc guidance drift apart again. | Monitoring |
| R-010 | Godot editor and export template versions drift and break repeatable Windows exports. | Medium | Medium | Solo developer | Pin `Godot 4.6.1 stable`, keep export templates in sync with the editor version, and re-run export smoke tests after upgrades. | Export begins failing after an editor upgrade or template mismatch. | Monitoring |
| R-011 | The Phase 1 spike controller becomes accidental production architecture. | Medium | Medium | Solo developer | Treat `Source/Core/SpikeController.gd` as a reference artifact and split it during `M2.1` through `M2.5`. | New Phase 2 systems are added directly to the spike monolith instead of subsystem scripts. | Open |
| R-012 | Restricted environments handle Godot `user://` paths differently than standard local installs. | Medium | Low | Solo developer | Keep default OS user paths for normal development and document sandbox-local `APPDATA` overrides for restricted runs. | Save/load or log paths fail in sandboxed automation or CI-style environments. | Monitoring |