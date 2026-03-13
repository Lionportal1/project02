# Chronicles of Civilization

Chronicles of Civilization is a mid-core PC city-builder where players guide a settlement from the Stone Age to the Modern era through citizen needs, living economies, trade, and long-term world pressure. The current production target is a Windows-first Early Access release focused on the Stone Age and Medieval eras.

## Current Focus
- Current roadmap phase: `Phase 2 - Core Simulation Foundation`
- Current implementation state: `Phase 1` Godot spike complete and ready for promotion into foundation work
- Selected engine: `Godot 4.6.1 stable`
- Current trunk branch target: `main`
- Current EA promise: Stone Age + Medieval sandbox play, no scripted tutorial, mixed placeholder/final art, full release operations through launch

## Early Access Scope Snapshot
- Fully playable Stone Age start and Medieval progression
- Core loop: assess -> plan/build -> observe/adapt
- Citizen needs, economy, trade, AI city-states, and readable pressure systems
- Windows-first release target
- No Industrial or Modern playable eras in EA
- No warfare, multiplayer, advanced diplomacy, campaign mode, or mobile release in EA

## Engine And Local Run
- Engine version: `Godot 4.6.1 stable`
- Primary project entry: `project.godot`
- Current spike entry scene: `Main.tscn`
- Current data-driven spike config: `Config/spike_buildings.json`
- Local smoke-test and export commands:

```powershell
$env:APPDATA = (Resolve-Path '.\Builds\appdata')
$env:LOCALAPPDATA = (Resolve-Path '.\Builds\localappdata')
& '.\Builds\_toolcache\godot-4.6.1\Godot_v4.6.1-stable_win64_console.exe' --headless --log-file 'Builds/godot-smoketest.log' --path . -- --smoke-test
& '.\Builds\_toolcache\godot-4.6.1\Godot_v4.6.1-stable_win64_console.exe' --headless --log-file 'Builds/godot-export.log' --path . --export-release 'Windows Desktop' 'Builds/chronicles_phase1_godot.exe'
```

- The `APPDATA` and `LOCALAPPDATA` overrides are only needed for restricted or sandboxed environments. A normal local install can use the default OS user-data path.

## Repository Layout
| Path | Purpose |
| --- | --- |
| `Assets/` | Source-controlled art, audio, font, and UI assets |
| `Source/` | Godot scripts organized by core, gameplay, UI, AI, and systems responsibilities |
| `Config/` | Tunable gameplay and project configuration data |
| `Docs/` | Roadmap, decision records, operating docs, and production references |
| `Tests/` | Automated and manual test assets/checklists |
| `Tools/` | Scripts, helpers, and workflow tooling |
| `Builds/` | Ignored output directory for local or CI builds |

## Workflow Expectations
- Treat `main` as the intended trunk branch.
- Use short-lived working branches for changes; in this workspace, agent-created branches should use the `codex/` prefix.
- Follow Conventional Commits for commit messages.
- Track large binary assets with Git LFS using the rules in [`.gitattributes`](.gitattributes).
- Keep gameplay balance values in data/config, not hardcoded source.
- Track Godot project files such as `project.godot`, scenes, scripts, and `.uid` files; ignore generated cache in `.godot/` and output in `Builds/`.
- Treat `Source/Core/SpikeController.gd` as a Phase 1 validation artifact, not the long-term production architecture.

## Key Docs
- [EA milestone document](Docs/Chronicles_of_Civilization_EA_Milestone_Document.md)
- [Engine evaluation scorecard](Docs/EngineEvaluationScorecard.md)
- [Engine decision](Docs/EngineDecision.md)
- [Architecture direction](Docs/Architecture.md)
- [Balance notes](Docs/BalanceNotes.md)
- [Performance budgets](Docs/PerformanceBudgets.md)
- [Playtest checklist](Docs/PlaytestChecklist.md)
- [Risk register](Docs/RiskRegister.md)
- [Decision log](Docs/DecisionLog.md)
- [Release checklist](Docs/ReleaseChecklist.md)
- [Development backlog](Docs/DevelopmentBacklog.md)

## Branch Alignment Note
- The repository originally started on `master`.
- Local and remote trunk naming are now aligned to `main`.
- Pull requests should target `main`.