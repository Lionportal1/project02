# Chronicles of Civilization

Chronicles of Civilization is a mid-core PC city-builder where players guide a settlement from the Stone Age to the Modern era through citizen needs, living economies, trade, and long-term world pressure. The current production target is a Windows-first Early Access release focused on the Stone Age and Medieval eras.

## Current Focus
- Current roadmap phase: `Phase 0 - Project Framing and Milestone Baseline`
- Current implementation state: engine-agnostic repo baseline and documentation pack
- Current trunk branch target: `main`
- Current EA promise: Stone Age + Medieval sandbox play, no scripted tutorial, mixed placeholder/final art, full release operations through launch

## Early Access Scope Snapshot
- Fully playable Stone Age start and Medieval progression
- Core loop: assess -> plan/build -> observe/adapt
- Citizen needs, economy, trade, AI city-states, and readable pressure systems
- Windows-first release target
- No Industrial or Modern playable eras in EA
- No warfare, multiplayer, advanced diplomacy, campaign mode, or mobile release in EA

## Repository Layout
| Path | Purpose |
| --- | --- |
| `Assets/` | Source-controlled art, audio, font, and UI assets |
| `Source/` | Engine-agnostic code organization targets for core, gameplay, UI, AI, and systems |
| `Config/` | Tunable gameplay and project configuration data |
| `Docs/` | Roadmap, operating docs, checklists, and production references |
| `Tests/` | Automated and manual test assets/checklists |
| `Tools/` | Scripts, helpers, and workflow tooling |
| `Builds/` | Ignored output directory for local or CI builds |

## Workflow Expectations
- Treat `main` as the intended trunk branch.
- Use short-lived working branches for changes; in this workspace, agent-created branches should use the `codex/` prefix.
- Follow Conventional Commits for commit messages.
- Track large binary assets with Git LFS using the rules in [`.gitattributes`](.gitattributes).
- Keep gameplay balance values in data/config, not hardcoded source.
- Do not add engine-specific project files until Phase 1 selects the engine.

## Phase 0 Operating Docs
- [EA milestone document](Docs/Chronicles_of_Civilization_EA_Milestone_Document.md)
- [Architecture baseline](Docs/Architecture.md)
- [Balance notes](Docs/BalanceNotes.md)
- [Performance budgets](Docs/PerformanceBudgets.md)
- [Playtest checklist](Docs/PlaytestChecklist.md)
- [Risk register](Docs/RiskRegister.md)
- [Decision log](Docs/DecisionLog.md)
- [Release checklist](Docs/ReleaseChecklist.md)
- [Development backlog](Docs/DevelopmentBacklog.md)

## Branch Alignment Note
- The repository originally started on `master`.
- Phase 0 aligns the local trunk name to `main`.
- A follow-up task remains to align any future remote default branch to `main` once a remote exists.
