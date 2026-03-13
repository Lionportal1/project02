# AGENTS.md — Game Development

This file defines the rules, conventions, and workflows that all AI agents must follow when working in this game development repository. These instructions are **mandatory** and take precedence over any default agent behavior.

---

## Core Principles

- Stability of the playable build is the top priority. A broken build blocks the entire team.
- Commit working, runnable code. Never leave the game in an unlaunchable state on `main`.
- Game development is iterative — prefer small, testable changes over large sweeping rewrites.
- Separate code, assets, and configuration clearly. They have different lifecycles and different owners.
- Performance is a feature. Don't ignore it until the end.
- Always think in terms of the player experience. Every technical decision has a gameplay consequence.

---

## Repository Structure

Keep the repository organized by concern. A recommended baseline structure:

```
/
├── Assets/                  # All game assets (textures, audio, models, animations)
│   ├── Art/
│   ├── Audio/
│   ├── Fonts/
│   └── UI/
├── Source/                  # All game source code
│   ├── Core/                # Engine wrappers, utilities, base systems
│   ├── Gameplay/            # Game logic, rules, mechanics
│   ├── UI/                  # UI controllers and logic
│   ├── AI/                  # NPC/enemy behavior
│   └── Systems/             # Input, save/load, audio manager, etc.
├── Config/                  # Game config files (balance data, settings, feature flags)
├── Builds/                  # Output directory for compiled builds (gitignored)
├── Docs/                    # Design documents, architecture notes, onboarding guides
├── Tests/                   # Automated tests (unit, integration, gameplay regression)
├── Tools/                   # Editor scripts, pipeline tooling, automation
├── CHANGELOG.md
├── AGENTS.md
└── README.md
```

> Adjust paths to match your engine's conventions (Unity, Unreal, Godot, custom, etc.).

---

## Git Hygiene

### General Rules

- **Always** run `git status` before starting work. Confirm you are on a clean branch.
- **Always** pull the latest `main` before creating a new branch: `git pull origin main`
- **Never** commit directly to `main`.
- **Never** force-push to `main` or any shared branch.
- **Never** commit build outputs, compiled binaries, or generated files that belong in `.gitignore`.
- Keep commits atomic — one logical change per commit.

### What Belongs in `.gitignore`

```
Builds/
*.exe
*.apk
*.ipa
*.app
*.log
*.tmp
*.DS_Store
Thumbs.db
.vs/
.idea/
*.user
node_modules/
__pycache__/
```

> If you use Unity, Unreal, or Godot, extend `.gitignore` with the engine-specific standard ignores.

### Large Assets and Git LFS

Binary assets (textures, audio, 3D models, video) **must** be tracked with **Git LFS**, not committed as raw blobs.

```bash
git lfs track "*.png"
git lfs track "*.jpg"
git lfs track "*.psd"
git lfs track "*.fbx"
git lfs track "*.wav"
git lfs track "*.ogg"
git lfs track "*.mp3"
git lfs track "*.mp4"
git lfs track "*.blend"
```

Always verify `.gitattributes` is committed when adding new LFS-tracked types. Never let large binary files enter git history without LFS — this is very difficult to undo.

---

## Commit Standards

Follow the **Conventional Commits** specification for all commit messages:

```
<type>(optional scope): <short summary>

[optional body]

[optional footer(s)]
```

### Game Development Commit Types

| Type       | When to use                                                        |
|------------|--------------------------------------------------------------------|
| `feat`     | New gameplay feature, mechanic, or system                          |
| `fix`      | Bug fix — gameplay, rendering, audio, physics, etc.                |
| `balance`  | Tuning numbers: damage, speed, spawn rates, economy values         |
| `asset`    | Adding or updating art, audio, animation, or UI assets             |
| `refactor` | Code restructuring with no behavior change                         |
| `perf`     | Performance improvements (frame rate, memory, load times)          |
| `test`     | Adding or updating automated tests                                 |
| `docs`     | Documentation, design docs, inline comments                        |
| `ci`       | Build pipeline, automation, deployment scripts                     |
| `chore`    | Dependency bumps, tooling config, non-game-logic housekeeping      |
| `revert`   | Reverting a previous commit                                        |

### Scopes (examples)

```
feat(player): add double-jump mechanic
fix(enemy-ai): enemies no longer path through walls
balance(weapons): reduce shotgun spread by 15%
asset(ui): add new health bar sprite sheet
perf(renderer): reduce overdraw on particle systems
fix(save-system): prevent data corruption on mid-save quit
```

- Summary: imperative mood, lowercase, no trailing period.
- Body: explain **why** the change was made, not just what.
- Reference design tickets or bug IDs in footer: `Refs #88`, `Closes #43`

---

## Branching Strategy (Trunk-Based Development)

This project uses **Trunk-Based Development** with short-lived feature branches.

### Branch Naming

```
<type>/<short-description>
```

**Examples:**

```
feat/double-jump
feat/inventory-system
fix/camera-clipping-boss-room
balance/enemy-spawn-rates
asset/main-menu-music
perf/reduce-draw-calls-level2
hotfix/crash-on-save
release/v0.4.0
```

### Workflow

```
main (trunk) — always launchable, always tested
 ├── feat/your-feature          ← short-lived, merge back fast
 ├── fix/your-bugfix            ← short-lived, merge back fast
 ├── balance/tweak-something    ← short-lived, merge back fast
 └── hotfix/critical-crash      ← emergency fix, merge immediately
```

1. **Branch off `main`** — always from the latest stable trunk.
2. **Keep branches short-lived** — ideally merged within 1–2 days of work.
3. **Sync frequently** — rebase onto `main` often to avoid large merge conflicts.
4. **Open a Pull Request** — every change to `main` goes through a PR.
5. **Delete the branch** after it is merged.

### Syncing Your Branch

```bash
git fetch origin
git rebase origin/main
```

Rebase is preferred over merge to keep history linear and readable.

---

## Pull Requests

- Every change to `main` must go through a **Pull Request**. No exceptions.
- PRs should be **small and focused** — one feature, fix, or concern per PR.
- PR title must follow the Conventional Commits format.
- PR description must include:
  - What changed and why.
  - How to test or verify the change in-game.
  - Any known side effects or areas of concern.
  - Screenshots or short screen recordings for visual/gameplay changes where possible.
- All CI/build checks must pass before merging.
- PRs that break the build or crash the game on launch must not be merged.

---

## Build Pipeline

- The game must **always build successfully** on `main`. A broken build on `main` is a critical incident — fix it immediately.
- CI should automatically build the game on every PR and on every merge to `main`.
- Build artifacts should be stored and accessible for QA and playtesting.
- Clearly label builds:
  - `Development` — debug enabled, logging verbose, dev tools accessible.
  - `QA` — debug off, production-like settings, suitable for playtesting.
  - `Release` — fully optimized, no debug tooling, store-ready.

### Build Versioning

Every build must be tagged with a human-readable version and a build number:

```
v1.3.0 (build 204)
```

The build number must auto-increment on every CI build. The version follows SemVer (see below).

---

## Versioning & Releases

This project follows **Semantic Versioning (SemVer)**:

```
MAJOR.MINOR.PATCH
```

| Increment | When                                                                 |
|-----------|----------------------------------------------------------------------|
| `MAJOR`   | Milestone releases, major content additions, or breaking save changes|
| `MINOR`   | New features, levels, mechanics, or significant content drops        |
| `PATCH`   | Bug fixes, balance tweaks, and minor polish                          |

> **Save file compatibility**: if a change breaks existing save files, it requires a `MAJOR` version bump and a migration plan.

### Release Process

1. Confirm `main` is stable — all CI passing, game launches without crash.
2. Create a release branch: `release/vX.Y.Z`
3. Bump the version in the appropriate config file (`version.json`, `ProjectSettings/`, etc.).
4. Update `CHANGELOG.md` with all changes since the last release.
5. QA sign-off on a build from this branch.
6. Merge the release branch into `main` via PR.
7. Tag the release:
   ```bash
   git tag -a v1.3.0 -m "Release v1.3.0"
   git push origin v1.3.0
   ```
8. Publish to the appropriate distribution platform (Steam, itch.io, app store, etc.).
9. Archive the final release build.

### Hotfixes

For crashes or game-breaking bugs in a shipped build:

1. Branch off `main`: `hotfix/short-description`
2. Apply the minimal targeted fix — do not bundle other changes.
3. PR → `main`, merge after review and smoke test.
4. Tag an immediate patch release: `vX.Y.Z+1`
5. Ship the hotfix build.

---

## Changelog

- A `CHANGELOG.md` must exist at the root of the repository.
- Follow the **Keep a Changelog** format: [keepachangelog.com](https://keepachangelog.com)
- Update the changelog as part of every release PR.
- Use game-friendly section labels:

```markdown
## [1.3.0] - 2025-06-01

### Added
- New boss encounter: The Hollow King
- Inventory system with drag-and-drop support

### Changed
- Rebalanced late-game enemy damage scaling

### Fixed
- Camera clipping through walls in the crypt level
- Crash on save when inventory is full

### Removed
- Deprecated legacy input system
```

---

## Game-Specific Standards

### Balance & Configuration

- **Never hardcode balance values** in source code. Use data files (`JSON`, `CSV`, `ScriptableObjects`, `DataTables`, etc.).
- Balance changes must be committed as `balance(scope):` commits for easy tracking and reversion.
- Keep a history of significant balance changes in `Docs/BalanceNotes.md`.

### Save System

- Treat the save system as critical infrastructure. Changes must be carefully tested.
- Any change that alters serialized save data requires:
  - A migration path for existing saves.
  - A `MAJOR` version bump if migration is not possible.
  - Explicit documentation in the PR.
- Never corrupt a save file silently. Fail loudly and safely.

### Performance Targets

- Define and document performance budgets per platform in `Docs/PerformanceBudgets.md`.
- Example targets (adjust to your project):
  - Desktop: 60 FPS minimum, <4 GB RAM, <2s level load time.
  - Mobile: 30 FPS minimum, <1.5 GB RAM, <4s level load time.
- Any PR that measurably degrades performance must include profiling data and a mitigation plan.

### Input & Controls

- All input must be abstracted through an input system. Never read raw device input in gameplay logic.
- Controls must be remappable unless explicitly scoped out of the design.
- Test with keyboard/mouse, gamepad, and touch (as applicable to your target platforms).

### Audio

- Audio assets must be committed via Git LFS.
- Implement an audio bus/mixer architecture — do not play sounds at hardcoded volume levels in code.
- Test for audio clipping, overlapping sounds, and missing audio events before merging.

### Localization

- If the game targets multiple languages, all player-facing strings must go through the localization system from day one.
- Never hardcode display strings directly in UI code.
- New strings must be added to the localization source file as part of the same PR that introduces them.

---

## Testing

- Write regression tests for critical systems: save/load, input handling, game state transitions.
- For every bug fixed, add a test that would have caught it.
- Maintain a **playtest checklist** in `Docs/PlaytestChecklist.md` for manual QA before any release.
- Smoke test checklist minimum:
  - [ ] Game launches without crash.
  - [ ] Main menu is functional.
  - [ ] A full game loop can be completed (new game → play → save → quit → load → continue).
  - [ ] Settings menu functions correctly.
  - [ ] No obvious audio, visual, or physics errors in at least one full level.

---

## Documentation

- Keep `README.md` updated with engine version, build instructions, and platform targets.
- Maintain `Docs/Architecture.md` with a high-level overview of major systems.
- Document any non-obvious design decisions inline in code with comments.
- If you add a new system, config key, or gameplay variable — document it the same day.
- Keep `AGENTS.md` current. If a workflow or convention changes, update this file immediately.

---

## What Agents Must Do at the Start of Every Session

1. `git status` — confirm working tree is clean.
2. `git pull origin main` — get the latest changes.
3. Confirm you are on the correct branch, or create one following naming conventions.
4. Review recent commits and open PRs on `main` for context.
5. Verify the game still builds and launches before making any changes.

## What Agents Must Do Before Ending Every Session

1. Commit all intended changes with a proper Conventional Commit message.
2. Push the branch: `git push origin <branch-name>`
3. Confirm the game still launches after your changes.
4. Confirm CI is passing (if applicable).
5. Open a PR or update an existing one with a clear description of what was done.
6. Do **not** leave the working tree in a broken, unlaunchable, or partially-implemented state on any shared branch.