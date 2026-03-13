# Chronicles of Civilization Early Access Milestone Document

## 1. Document Intent

### Purpose
This document translates `Chronicles_of_Civilization_GDD.pdf` into a full internal production roadmap from project start through Early Access release. It is intended to be decision-ready for solo execution and specific enough to use as the operating plan for production, review, and release preparation.

### Source of Truth
- Primary source: `Chronicles_of_Civilization_GDD.pdf`, version `0.1 Draft`
- Scope target: project start through Early Access release
- Audience: internal production
- Format: single master milestone document
- Scheduling model: effort-based phases, no fixed calendar launch promise

### Locked Assumptions
- Staffing model: pure solo developer
- Capacity model: part-time solo development
- Engine: not yet selected; Phase 1 ends with a hard engine decision
- Recommended engine tie-breaker: choose Unity if the Phase 1 spike produces no clear winner, because the GDD currently favors Unity for seamless zoom, LOD, and streaming support
- EA target: Windows-first build
- EA content scope: fully playable Stone Age and Medieval eras
- EA gameplay scope: full core loop, sandbox-only onboarding, mixed placeholder/final art, full release operations through launch
- Storefront assumption: Steam is the primary EA storefront unless a different PC storefront is chosen later
- Post-EA targets already implied but not committed in this plan: Mac release, Industrial and Modern playable eras, advanced diplomacy, military, multiplayer, mod support, campaign/scenario content

### Production Principles
- Protect the playable build at every milestone.
- Validate system depth before expanding content breadth.
- Keep all balance data configurable and externalized.
- Treat save/load and performance as first-class features from the start.
- Do not allow the project to drift beyond Stone Age + Medieval for EA.
- Use go/no-go gates at every phase boundary; if a gate fails, resolve the blocker before opening the next phase.

### Effort Model
- Phase estimates below assume part-time solo work at roughly `15-20` focused hours per week.
- Estimates are planning ranges, not commitments.
- Rough total effort to reach EA under this model: `63-93 weeks` of part-time work, depending on rework, engine choice, playtest findings, and content polish needs.

## 2. EA Product Definition

### What Early Access Must Contain
- A stable Windows build distributed on a PC storefront.
- A full sandbox loop covering settlement founding, growth, economy management, citizen need fulfillment, reactive crisis handling, and Stone Age to Medieval progression.
- Functional citizen needs, economy, trade, AI city-state interaction, and simulation-driven pressure systems.
- A usable HUD, drill-down panels, overlays, reports, and enough usability support to replace a formal tutorial.
- Save/load, settings, core accessibility options, basic telemetry or analytics hooks, release notes, and known-issues handling.
- Marketable visual presentation with a deliberate mix of placeholder and final assets.

### What Early Access Does Not Promise
- Industrial or Modern playable progression.
- Full climate meter as described for Industrial and Modern eras.
- Advanced diplomacy, warfare, multiplayer, mod support, mobile, or scripted campaign content.
- Mac launch support.
- Fully final art across every asset.
- A long-form onboarding scenario or heavily scripted tutorial flow.

### EA Quality Bar
- The build launches reliably on target Windows hardware.
- The player can complete a full session from new settlement to stable Medieval state without blocker bugs.
- Save files survive repeated reloads and version iteration within EA-compatible builds.
- The game communicates simulation state clearly enough for a first-time player to self-teach via UI and tooltips.
- System failures create manageable pressure, not unreadable chaos.
- Performance remains acceptable at the target EA population ceiling defined in Phase 9.

## 3. Top-Level Milestone Overview

| Phase | Focus | Rough Effort | Primary Outputs | Phase Gate |
| --- | --- | --- | --- | --- |
| 0 | Project framing and milestone baseline | 1-2 weeks | roadmap pillars, scope rules, dependency map, production baseline | roadmap approved and every GDD section mapped or deferred |
| 1 | Engine spike and technical foundation decision | 3-5 weeks | Unity vs Godot evaluation, prototype spike, technical scorecard, engine decision | engine selected and migration risk closed |
| 2 | Core simulation foundation | 6-10 weeks | simulation loop, data model, save skeleton, world stub, debug tooling, camera/input baseline | stable sandbox can run one era foundation without rewrite |
| 3 | Medieval-first vertical slice | 8-12 weeks | housing, food chain, markets, jobs, needs loop, HUD baseline, reports | assess -> build -> observe/adapt loop proven |
| 4 | Stone Age backfill and two-era progression | 6-10 weeks | Stone Age content, unlock flow, era transition logic, progression balancing | player can start in Stone Age and progress into Medieval |
| 5 | Economy depth and AI trade layer | 8-12 weeks | broader resource chains, trade routes, AI city-state economy, pricing, taxes, budgets | import/export loops and market pressure are readable and useful |
| 6 | Dynamic pressure systems | 5-8 weeks | disasters, crises, early climate-pressure logic, mitigation systems | pressure events feel systemic, readable, and recoverable |
| 7 | UX, readability, and sandbox usability | 5-7 weeks | expanded HUD, overlays, drill-downs, reports, accessibility, guidance | first-session usability works without scripted tutorial |
| 8 | Content, art, and audio pass for EA | 6-10 weeks | Stone/Medieval asset coverage, environment pass, UI polish, audio baseline | build is visually marketable for EA |
| 9 | Stability, saves, balancing, and performance | 6-10 weeks | regression suite, balancing pass, save compatibility checks, profiling targets | build is stable, balanced enough, and performant enough for EA |
| 10 | EA feature lock and release preparation | 4-6 weeks | release branch rules, store assets, marketing plan, bug triage, support docs | ship/no-ship review passes |
| 11 | Early Access launch | 1-3 weeks | RC validation, storefront release, day-1 support, hotfix readiness | EA build live and support loop active |

## 4. Milestone Dependency Map

### Critical Path
- Phase 0 unlocks the roadmap, constraints, and acceptance model used by every later phase.
- Phase 1 must end before Phase 2 begins; no production foundation should be built against an undecided engine.
- Phase 2 must establish data architecture, ticking, save model, and debug tooling before meaningful vertical slice work.
- Phase 3 proves the core management fantasy in a single era before Phase 4 broadens progression.
- Phase 4 completes the Stone Age -> Medieval playable arc that defines EA scope.
- Phase 5 deepens economy and AI trade after the base player loop is already stable.
- Phase 6 adds systemic pressure only after the core economy and citizen management loops are readable.
- Phase 7 improves usability after the required systems exist and can be surfaced coherently.
- Phase 8 raises presentation quality after feature foundations are stable enough to avoid excessive asset churn.
- Phase 9 hardens all systems before release lock.
- Phase 10 freezes scope and prepares the market-facing release.
- Phase 11 is launch execution and post-release triage only.

### Controlled Parallel Work
- Art reference gathering can start in Phase 1 and continue through Phase 8, but final production should wait until Phase 3 confirms the camera, scale, and readability needs.
- UI wireframes can begin in Phase 2 while the vertical slice is under construction, but implementation should remain aligned to Phase 3 and Phase 7 gates.
- Release ops groundwork such as naming, branding direction, community channel setup, and storefront research can begin during Phases 7-8, but no public date should be promised before Phase 10.

### Hard No-Go Rules
- Do not enter a new era beyond Medieval for EA.
- Do not start polished content production before the core simulation and camera scale are validated.
- Do not lock save format without running repeated migration drills in Phase 9.
- Do not announce an EA launch window until Phase 10 passes feature lock review.
- Do not push into release prep if performance, save reliability, or first-session readability remain below threshold.

## 5. Cross-Phase Standards

### Data and Balance Standards
- All balance values live in data files or engine-native configurable assets.
- Every building, resource, citizen need, and unlock condition must be driven by editable data.
- Changes to tax rules, pricing logic, citizen thresholds, and unlock conditions must be documented in balancing notes.

### Save/Load Standards
- Save schema versioning begins in Phase 2.
- Any change to serialized data requires a migration note, even before EA.
- Broken saves are release blockers from Phase 4 onward.

### Testing Standards
- Each phase includes smoke tests for launch, basic session flow, and regression against the last completed phase.
- Every fixed blocker bug should add either a test, a reproducible checklist item, or both.
- Save/load, need fulfillment, resource flow, and progression gates receive recurring manual regression coverage from Phase 3 onward.

### Documentation Standards
- Update this milestone document only if the approved roadmap changes.
- Maintain at minimum the following living documents once production begins: architecture notes, balance notes, performance budgets, playtest checklist, release checklist.
- Record all scope deferrals explicitly rather than letting them disappear into backlog ambiguity.

### Release Management Standards
- Maintain a launchable branch state at the end of every phase.
- Use milestone reviews to decide whether to continue, cut, or defer work.
- Preserve build archives for every major milestone from Phase 3 onward.

## 6. Budget and Tooling Checkpoints

| Phase Range | Expected Spend Focus | Lightweight Budget Guidance |
| --- | --- | --- |
| 0-1 | evaluation tools, test assets, plugins, reference material | keep under a small validation budget; avoid buying production asset packs before engine choice |
| 2-3 | debug utilities, placeholder asset packs, UI icons, profiling aids | spend only on assets and tools that reduce prototype iteration time |
| 4-6 | supplemental environment kits, audio libraries, simulation tooling | prioritize reusable packs over bespoke outsourced content |
| 7-8 | polish assets, trailer capture support, key art support, music or mastering if needed | this is the most likely outsourcing window if solo throughput becomes the main bottleneck |
| 9-11 | QA coverage, storefront asset prep, trailer finishing, community tooling | reserve budget for testing, promotion basics, and day-1 support rather than feature creep |

### Budget Rules
- Keep the plan finance-light: use checkpoint ranges and categories, not a full budget spreadsheet.
- Any external spend should answer one of three questions: does it reduce risk, increase shipping probability, or materially improve marketability?
- If outsourcing is introduced later, use it only for bounded outputs such as key art, logo polish, trailer editing, music pass, or focused QA.

## 7. Detailed Phase Plans

## Phase 0: Project Framing and Milestone Baseline

### Rough Effort
`1-2 weeks`

### Phase Purpose
Convert the GDD from a design statement into an executable production baseline. Lock the scope boundary, planning assumptions, milestone language, and go/no-go framework before technical work begins.

### Primary Workstreams
- Design
- Production planning
- Technical planning
- Documentation
- Release strategy setup

### Phase Milestones
- `M0.1 - GDD decomposition complete`
  - Break the GDD into production pillars: gameplay, progression, needs, economy, world/AI, events, UX, art, tech, release.
  - Accepted when every GDD section has a future implementation phase or an explicit defer tag.
- `M0.2 - EA boundary locked`
  - Define the exact EA promise: Windows-first, Stone Age + Medieval, sandbox-only, no hard launch date.
  - Accepted when all non-EA features are named and excluded.
- `M0.3 - Production control rules defined`
  - Lock go/no-go gate language, artifact expectations, documentation cadence, and branch/build expectations.
  - Accepted when later phases can use a consistent schema without additional interpretation.
- `M0.4 - Roadmap baseline published`
  - Finalize the milestone overview, dependency map, and review cadence.
  - Accepted when the roadmap is usable as the production source of truth.

### Detailed Deliverables
- Mission statement for the roadmap and its use in production decisions.
- Explicit list of locked assumptions and open assumptions.
- EA scope definition and exclusion list.
- Phase definitions, acceptance criteria style, and review cadence.
- Initial risk register seeded from the GDD and solo/part-time constraints.
- Initial budget/tooling checkpoint plan.
- Initial document list to maintain during production.
- Storefront assumption and release channel assumption.

### Dependencies
- Approved GDD source document.

### Entry Criteria
- The GDD is stable enough to plan against.
- The developer accepts a two-era EA target and part-time solo constraints.

### Exit / Go-No-Go Criteria
- Every GDD section is mapped or deferred.
- Every future phase has a purpose, rough effort, and gate.
- The team understands what EA includes and excludes.
- No unresolved scope contradiction remains between the GDD and the roadmap.

### Risks and Mitigation
- Risk: vague EA scope leads to later feature creep.
  - Mitigation: hard-lock Stone Age + Medieval and keep later eras explicitly deferred.
- Risk: production plan is too generic to guide daily work.
  - Mitigation: require milestone-level deliverables and gate criteria in every phase.
- Risk: release needs get ignored in favor of feature work.
  - Mitigation: include release ops as a workstream from the baseline onward.

### Budget / Tooling Note
- Spend should be near-zero in this phase.
- If any purchase is made, it should be reference-only or evaluation-only.

### GDD Traceability
- Primary: Sections 1, 10, 11, 12
- Supporting: all sections via initial mapping

## Phase 1: Engine Spike and Technical Foundation Decision

### Rough Effort
`3-5 weeks`

### Phase Purpose
Choose the engine once, based on prototype evidence rather than preference. The goal is not to build features; it is to remove foundation uncertainty and lock the technical stack.

### Primary Workstreams
- Engineering
- Technical design
- Tooling
- UI feasibility
- Performance investigation

### Phase Milestones
- `M1.1 - Evaluation criteria approved`
  - Define comparison criteria for Unity and Godot: camera/zoom, simulation scale, UI tools, tile/resource workflows, save/load practicality, profiling, packaging, community support, and solo productivity.
  - Accepted when the criteria can score both engines consistently.
- `M1.2 - Prototype spike scope built`
  - Implement the same small test in both candidates or simulate the missing candidate through a documented feasibility pass if one engine is quickly ruled out.
  - Accepted when the spike includes zoom, grid/resource representation, data-driven content loading, and a simple tick loop.
- `M1.3 - Toolchain and build path reviewed`
  - Verify packaging to Windows, asset pipeline practicality, source control friendliness, and debugging workflow.
  - Accepted when there is a clear answer for daily development flow and release flow.
- `M1.4 - Engine decision gate passed`
  - Score the candidates, document the winner, list rejected risks, and state the no-migration recommendation after Phase 1.
  - Accepted when Phase 2 can begin without unresolved engine debate.

### Detailed Deliverables
- Engine evaluation scorecard.
- Spike prototype checklist for both candidates.
- Technical note on camera scale and seamless zoom approach.
- Preliminary save/load approach in the chosen engine.
- UI implementation feasibility note for HUD, overlays, and drill-down panels.
- Pathfinding/resource-map feasibility note.
- Plugin/tool shortlist for the selected engine.
- Engine decision memo including tie-break logic and reasons for rejection.

### Dependencies
- Phase 0 roadmap baseline.

### Entry Criteria
- Scope is stable enough to evaluate against.
- Candidate engines are installable and usable on the developer machine.

### Exit / Go-No-Go Criteria
- One engine is selected.
- The chosen engine can credibly support seamless zoom, data-driven simulation, save/load, and Windows packaging.
- A no-migration rule is documented unless a catastrophic blocker is found later.

### Risks and Mitigation
- Risk: overbuilding the spike turns evaluation into accidental production.
  - Mitigation: keep the spike intentionally disposable and feature-thin.
- Risk: decision gets delayed by perfectionism.
  - Mitigation: use a weighted scorecard and the Unity tie-break rule.
- Risk: hidden release pipeline issues surface too late.
  - Mitigation: require a Windows packaging test before closing the phase.

### Budget / Tooling Note
- Allow small spend for plugins, placeholder packs, or test assets only if they materially improve evaluation speed.
- Do not buy large production packs before the engine is chosen.

### GDD Traceability
- Primary: Section 10.1, Section 10.2, Section 10.3, Section 12.2
- Supporting: Section 8 and Section 9 due to UI/camera implications

## Phase 2: Core Simulation Foundation

### Rough Effort
`6-10 weeks`

### Phase Purpose
Build the minimum reusable foundation for the simulation, data, saves, world representation, camera/input baseline, and debug visibility. This phase exists to prevent later feature work from standing on throwaway code.

### Primary Workstreams
- Engineering
- Technical design
- Tooling
- UI/UX scaffolding
- QA foundation

### Phase Milestones
- `M2.1 - Data model and content config foundation`
  - Define configurable data for resources, buildings, needs, eras, unlocks, and events.
  - Accepted when balance changes can be made without code edits.
- `M2.2 - Time-step simulation skeleton`
  - Implement game time, day ticks, production cadence, needs cadence, and debug visibility around the tick model.
  - Accepted when the simulation can step deterministically enough for repeated test cases.
- `M2.3 - World and placement foundation`
  - Create map generation stub, terrain classes, resource node placement, and buildable area rules.
  - Accepted when a placeholder map can host later gameplay systems.
- `M2.4 - Save/load skeleton`
  - Stand up save schema versioning, persistence boundaries, and load validation.
  - Accepted when a sandbox session can save, quit, reload, and resume basic state.
- `M2.5 - Camera/input/debug baseline`
  - Implement basic movement, zoom, selection, paused simulation controls, and debug overlays/logging.
  - Accepted when designers can inspect system state without code changes.

### Detailed Deliverables
- Data schema for resources, citizen states, jobs, buildings, production chains, unlock thresholds, and AI partner definitions.
- Config authoring workflow documentation.
- Time model and simulation tick cadence.
- Base citizen container and aggregate/individual representation decision.
- Building placement rules and terrain/resource tagging.
- Save slot structure, versioning flag, and corruption-handling strategy.
- Input map, camera controls, speed controls, and pause behavior baseline.
- Debug overlays for needs, jobs, resource flow, and building status.
- Logging standards for production, warnings, and save/load issues.
- Minimal automated or semi-automated smoke checks for boot, load, and tick stability.

### Dependencies
- Phase 1 engine decision.

### Entry Criteria
- The engine is locked.
- Core technical risks from the engine spike are documented.

### Exit / Go-No-Go Criteria
- One sandbox map can boot, run, save, and reload.
- Data is editable without recompiling core gameplay logic.
- Simulation ticks, resource state, and basic citizen/building state are inspectable.
- No core architecture decision remains open that would force a rewrite of Phase 3 work.

### Risks and Mitigation
- Risk: simulation architecture becomes overengineered for a solo project.
  - Mitigation: favor boring, inspectable systems over ambitious abstractions.
- Risk: save/load is postponed until late and becomes fragile.
  - Mitigation: require persistence in the foundation phase.
- Risk: visibility into system state is too weak to debug later loops.
  - Mitigation: build debug overlays and logging now, not after the vertical slice.

### Budget / Tooling Note
- Valid spend includes profiling tools, debugging aids, and small placeholder packs that unblock iteration.
- Avoid premium content purchases that depend on final art style decisions.

### GDD Traceability
- Primary: Sections 2, 4, 5, 6.1, 8.4, 10.2
- Supporting: Section 12.1 questions about population scale and citizen granularity

## Phase 3: Vertical Slice Prototype, Medieval-First

### Rough Effort
`8-12 weeks`

### Phase Purpose
Prove the core game loop in a single era before broadening the scope. Medieval is the best validation slice because it contains food production, housing, market activity, basic trade thinking, and enough civic complexity to represent the long-term game.

### Primary Workstreams
- Design
- Engineering
- UI/UX
- Placeholder art/content
- QA

### Phase Milestones
- `M3.1 - Medieval settlement playable`
  - Add the minimum set of Medieval housing, food, and civic structures required for a functioning town.
  - Accepted when a new settlement can survive past the opening phase.
- `M3.2 - Needs loop closed`
  - Connect food, housing, health pressure, employment, and happiness/productivity consequences.
  - Accepted when citizen outcomes respond clearly to player choices.
- `M3.3 - Production chain loop validated`
  - Implement at least one full Medieval production chain end-to-end, such as wheat -> flour -> bread -> market -> citizens.
  - Accepted when bottlenecks produce visible downstream consequences.
- `M3.4 - Core UI loop validated`
  - Add the minimum HUD, building panel, overlays, and reports needed to read the settlement.
  - Accepted when the player can assess, build, and adapt without guessing.
- `M3.5 - Vertical slice review`
  - Run repeated play sessions, gather notes, and decide whether the core fantasy is fun enough to continue.
  - Accepted when the player loop is compelling and technically sustainable.

### Detailed Deliverables
- Medieval building list for the slice.
- Housing placement and occupancy behavior.
- Food production chain with work assignment and output display.
- Market or distribution logic sufficient to satisfy citizen food need.
- Employment matching for available workplaces.
- Basic health/safety pressure hooks, even if not fully expanded yet.
- Citizen happiness and productivity modifiers driven by need fulfillment.
- HUD showing treasury placeholder, population, happiness, speed, and current era.
- Building detail panel showing workforce, status, supply input, output, and upgrade placeholder.
- Initial city-wide summary report for population, jobs, and food.
- Playtest checklist for first-time sessions.
- Slice review report listing what to keep, cut, simplify, or defer.

### Dependencies
- Phase 2 foundation systems.

### Entry Criteria
- Sandbox foundation is stable and saveable.
- Core data authoring is usable for buildings and resources.

### Exit / Go-No-Go Criteria
- The assess -> plan/build -> observe/adapt loop works in practice.
- The Medieval slice survives repeated play sessions.
- The player can understand why shortages or crowding occur.
- The slice is fun enough to justify broader scope investment.
- Critical UX blind spots are identified and logged for Phase 7.

### Risks and Mitigation
- Risk: the simulation is functional but not fun.
  - Mitigation: treat this as the main fun check and cut complexity if the loop is muddy.
- Risk: too many systems enter the slice at once.
  - Mitigation: keep the slice narrow and focus on housing, food, labor, markets, and needs.
- Risk: placeholder art obscures readability.
  - Mitigation: prioritize silhouettes, color coding, and overlay clarity over fidelity.

### Budget / Tooling Note
- Small art/icon packs are justified if they improve readability and speed.
- Do not outsource final art yet; the visual scale is still stabilizing.

### GDD Traceability
- Primary: Sections 2, 4, 5.1, 5.2, 8.1, 8.2, 8.3, 10.3, 12.2
- Supporting: Section 1.3 core fantasy validation

## Phase 4: Stone Age Backfill and Two-Era Progression

### Rough Effort
`6-10 weeks`

### Phase Purpose
Expand the vertical slice into the actual EA progression arc by adding the Stone Age start, survival-oriented opening content, unlock logic, and the transition into Medieval play.

### Primary Workstreams
- Design
- Engineering
- Content production
- UI/UX
- QA

### Phase Milestones
- `M4.1 - Stone Age opening loop complete`
  - Add starting citizens, early shelter, food gathering, fire, water, and basic storage.
  - Accepted when the settlement can survive the first stage of play.
- `M4.2 - Unlock and progression logic complete`
  - Add milestone thresholds and the systems that promote the city into Medieval play.
  - Accepted when the player can clearly see what is needed to advance.
- `M4.3 - Era transition flow stable`
  - Define how buildings, needs, resources, and UI update when Medieval systems unlock.
  - Accepted when the transition is understandable and does not destabilize the simulation.
- `M4.4 - Two-era balancing pass`
  - Tune early survival pacing, labor demand, and first economic complexity.
  - Accepted when the early game teaches the systems instead of overwhelming the player.

### Detailed Deliverables
- Stone Age resource set: wood, stone, berries, game, water baseline, firewood or equivalent fuel representation.
- Stone Age building set: basic shelter, fire source, granary/storage, foraging/hunting structures, well or primitive water access, early gathering points.
- Stone Age need profile and lower expectation values.
- Era unlock thresholds for population, infrastructure, and civic progress.
- Transition messaging and UI progress indicators.
- Data rules for which needs expand or intensify in Medieval.
- Medieval unlock list tied to progression milestones.
- Save/load validation across pre-transition and post-transition states.
- Balance notes for the opening `30-90` minutes of play.
- Regression checklist for Stone Age -> Medieval advancement.

### Dependencies
- Phase 3 vertical slice validated.

### Entry Criteria
- Medieval slice is already stable and documented.
- Core need and production systems support lower-tech variants.

### Exit / Go-No-Go Criteria
- A player can start in Stone Age and reach a stable Medieval settlement.
- Progression requirements are visible, testable, and not opaque.
- The transition does not corrupt saves or break the economy.
- The early game teaches the core loop naturally through survival pressure and unlock rewards.

### Risks and Mitigation
- Risk: backfilling Stone Age introduces rework into systems built around Medieval assumptions.
  - Mitigation: adjust data and progression rules before expanding later systems.
- Risk: the opening pace is either too empty or too punishing.
  - Mitigation: use repeated early-game playtests and tune expectation curves aggressively.
- Risk: era transition feels arbitrary.
  - Mitigation: expose progress requirements directly in the UI and through unlock previews.

### Budget / Tooling Note
- Continue using placeholder-friendly content.
- Any asset purchases should support both Stone and Medieval readability, not just one era.

### GDD Traceability
- Primary: Section 3, Section 4.1, Section 4.2, Section 12.2
- Supporting: Section 2.3 win conditions and milestone logic

## Phase 5: Economy Depth and AI Trade Layer

### Rough Effort
`8-12 weeks`

### Phase Purpose
Move from a local settlement economy to a broader simulation with meaningful production depth, trade, pricing pressure, taxes, and simplified external partners.

### Primary Workstreams
- Engineering
- Design
- Data/balance
- UI/UX
- QA

### Phase Milestones
- `M5.1 - Resource and chain expansion`
  - Expand Stone and Medieval production networks beyond the vertical slice path.
  - Accepted when multiple interdependent chains can operate simultaneously.
- `M5.2 - Trade route system implemented`
  - Add route creation, route maintenance requirements, and basic import/export flow.
  - Accepted when the player can offset shortages and monetize surpluses.
- `M5.3 - AI city-state economy layer implemented`
  - Add simplified external city profiles, supply preferences, and relation-sensitive trade behavior.
  - Accepted when AI cities behave like legible trade partners rather than static buy/sell menus.
- `M5.4 - Pricing, treasury, and tax systems implemented`
  - Add simplified supply/demand effects, tariff/tax intake, and budget drains from maintenance and services.
  - Accepted when macroeconomic decisions matter to player planning.
- `M5.5 - Economy review gate`
  - Stress-test shortages, surpluses, route loss, and price volatility.
  - Accepted when economic complexity is meaningful but readable.

### Detailed Deliverables
- Expanded resource matrices for Stone and Medieval eras.
- Additional production buildings and chain endpoints.
- Route creation UI and route status feedback.
- AI city-state terrain/economy templates.
- Basic diplomacy-lite actions: open route, close route, concession/gift placeholder if retained.
- Global and local price modifier model.
- Treasury ledger for tax income, tariffs, maintenance, and public service spending.
- District/global tax rules if district taxation survives prototype review; otherwise global-only with district reporting.
- Economy summary report, trade ledger, and partner status report.
- Failure-state messaging for route collapse, missing imports, or budget deficit.
- Balance pass for supply bottlenecks and wage-related citizen pressure.

### Dependencies
- Phase 4 two-era playable arc.

### Entry Criteria
- A stable Stone -> Medieval flow exists.
- The production and need systems are already understandable locally.

### Exit / Go-No-Go Criteria
- The player can create and benefit from trade routes.
- AI city-states have distinct trade value and resource profiles.
- Pricing responds to scarcity and abundance in a way the player can read.
- Taxes and upkeep create strategic pressure without turning into opaque accounting.
- The economy remains debuggable through reports and overlays.

### Risks and Mitigation
- Risk: the economy becomes too complex for solo tuning.
  - Mitigation: keep formulas simple and expose them in reports and debug tools.
- Risk: trade becomes a mandatory crutch rather than a strategic option.
  - Mitigation: ensure local development remains viable but less efficient in some cases.
- Risk: diplomacy-lite starts drifting toward 4X scope.
  - Mitigation: restrict interactions to trade standing, concessions, and price effects only.

### Budget / Tooling Note
- Most spend should remain tool-oriented or limited to content packs that visualize trade/world elements cleanly.
- Avoid bespoke outsourced economy UI until Phase 7 clarifies the final interface.

### GDD Traceability
- Primary: Section 5.1, Section 5.2, Section 5.3, Section 5.4, Section 5.5, Section 6.2, Section 6.3
- Supporting: Section 12.1 pricing granularity and territory/economy open questions

## Phase 6: Dynamic Events and Pressure Systems

### Rough Effort
`5-8 weeks`

### Phase Purpose
Add the systemic pressure layer that turns city management from optimization into resilience planning. These events must emerge from simulation state and remain readable and recoverable.

### Primary Workstreams
- Engineering
- Design
- UI/feedback
- QA
- Balance

### Phase Milestones
- `M6.1 - Natural disaster framework`
  - Implement the logic, visuals, and mitigation hooks for floods, fires, and drought-type effects appropriate to EA scope.
  - Accepted when these events can be triggered, observed, and mitigated.
- `M6.2 - Economic crisis framework`
  - Add crisis conditions tied to deficits, shortages, route failures, or price shocks.
  - Accepted when the economy can enter and recover from pressure states.
- `M6.3 - Climate-pressure precursor`
  - Implement the early climate-pressure layer appropriate for Stone/Medieval EA scope, such as environmental trend indicators and disaster frequency modulation.
  - Accepted when climate-related pressure exists without promising the full Industrial/Modern climate meter.
- `M6.4 - Response readability pass`
  - Make sure the player can identify cause, consequence, and mitigation for each pressure event.
  - Accepted when pressure feels systemic rather than arbitrary.

### Detailed Deliverables
- Event trigger rules tied to terrain, city layout, resource pressure, and economic state.
- Mitigation structures or policies relevant to the two-era EA scope.
- Event notification language, icons, and overlays.
- Recovery-state handling for damaged production, displaced citizens, or import shocks.
- Crisis dashboard or event log.
- Balance tuning for frequency, severity, and stacking behavior.
- Debug tools to force or simulate event classes.
- Documentation stating which climate systems are represented in EA and which are deferred.

### Dependencies
- Phase 5 economy and AI trade layer.

### Entry Criteria
- The economy, housing, and need systems are stable enough for pressure testing.

### Exit / Go-No-Go Criteria
- Pressure events are caused by simulation conditions or legible rules.
- The player has at least one meaningful response path to each major event type.
- Event feedback explains what happened and why.
- Recovering from a crisis is hard but possible.
- The build remains stable under repeated forced-event tests.

### Risks and Mitigation
- Risk: events feel like random punishment.
  - Mitigation: tie triggers to terrain, planning, or economic conditions and expose the link in the UI.
- Risk: stacking crises create unwinnable collapse spirals.
  - Mitigation: limit compounding rules and add short recovery buffers where needed.
- Risk: climate scope drifts toward Industrial/Modern commitments.
  - Mitigation: explicitly frame EA climate work as precursor pressure only.

### Budget / Tooling Note
- Minimal spend expected.
- Audio cues and VFX packs may be justified if they materially improve readability.

### GDD Traceability
- Primary: Section 7.1, Section 7.2, Section 7.3
- Partial / constrained: Section 7.4 via precursor climate pressure only

## Phase 7: UX, Readability, and Sandbox Usability

### Rough Effort
`5-7 weeks`

### Phase Purpose
Turn a functional sim into a usable game. Because EA will not ship with a scripted tutorial, UI clarity, report quality, overlays, tooltips, and contextual guidance must do the onboarding work.

### Primary Workstreams
- UI/UX
- Engineering
- Accessibility
- QA/playtest
- Documentation

### Phase Milestones
- `M7.1 - HUD expansion complete`
  - Add the persistent information required for treasury, population, happiness, era progress, and simulation controls.
  - Accepted when players can monitor city state without drilling down constantly.
- `M7.2 - Drill-down ecosystem complete`
  - Expand building, citizen, and city-wide information panels.
  - Accepted when the UI answers core player questions about cause and effect.
- `M7.3 - Overlay and report pass complete`
  - Add toggles for roads, zones, water, pollution placeholder, happiness, employment, and other key overlays retained for EA.
  - Accepted when spatial problems are readable on the map.
- `M7.4 - Accessibility and guidance pass complete`
  - Add font scaling, colorblind-safe overlays, tooltip verbosity, pause-anytime management, and contextual hints.
  - Accepted when first-session friction drops significantly.
- `M7.5 - Usability gate passed`
  - Run new-player observation sessions without tutorial scripting.
  - Accepted when players can form, stabilize, and grow a settlement using the UI alone.

### Detailed Deliverables
- Finalized top bar, bottom bar, and default HUD layout.
- Era progress presentation and milestone messaging.
- Drill-down panels for buildings, citizens or citizen groups, economy, trade, environment, and population.
- Tooltip system with brief/standard/detailed modes.
- Overlay legend and toggle state memory.
- Event and warning presentation rules.
- Error prevention and confirmation flows for destructive or expensive actions.
- Pause-mode interaction support for building and management actions.
- Settings menu entries for font size, color modes, audio sliders, and tooltip density.
- UX issue backlog and resolution log from fresh-player testing.

### Dependencies
- Phase 6 pressure systems, plus all core systems from earlier phases.

### Entry Criteria
- The necessary systems already exist and can be surfaced.
- Playtest notes from earlier phases identify major readability gaps.

### Exit / Go-No-Go Criteria
- New players can understand the settlement state without external explanation.
- Key economic, need, and crisis data is visible within a few clicks.
- UI scales to the target range of session complexity without overwhelming the player.
- Accessibility basics are present and tested.

### Risks and Mitigation
- Risk: the UI becomes dense and intimidating.
  - Mitigation: keep the default HUD sparse and move depth into drill-down panels.
- Risk: sandbox-only onboarding fails because the interface is not explanatory enough.
  - Mitigation: invest in tooltips, reports, overlay clarity, and milestone hinting.
- Risk: too many overlays compete for attention.
  - Mitigation: standardize overlay colors, labels, and on/off behavior.

### Budget / Tooling Note
- This is the best point to buy or refine UI icon sets and typography assets if needed.
- Avoid fully bespoke UI outsourcing unless the interface becomes a clear ship blocker.

### GDD Traceability
- Primary: Section 8.1, Section 8.2, Section 8.3, Section 8.4, Section 8.5
- Supporting: Section 2.1 because the UI must support the core loop

## Phase 8: Content, Art, and Audio Pass for EA Scope

### Rough Effort
`6-10 weeks`

### Phase Purpose
Raise the presentation to a marketable EA level while respecting solo throughput. The output should look intentional and cohesive, even if some assets remain placeholder or kitbashed.

### Primary Workstreams
- Art/content
- Audio
- UI polish
- Engineering support
- Release ops support

### Phase Milestones
- `M8.1 - Stone Age visual pass`
  - Establish readable building silhouettes, materials, props, and environment treatment for the Stone Age.
  - Accepted when the opening era feels distinct and legible.
- `M8.2 - Medieval visual pass`
  - Establish a more developed civic and market identity for Medieval play.
  - Accepted when progression from Stone to Medieval is visually rewarding.
- `M8.3 - Audio foundation pass`
  - Add ambient sound, feedback cues, and core music direction sufficient for EA.
  - Accepted when the city feels alive and state changes are audible.
- `M8.4 - Marketability pass`
  - Capture screenshots, verify UI readability in trailer-safe views, and assess whether the build is visually presentable on a store page.
  - Accepted when the game can support store assets and public-facing promotion.

### Detailed Deliverables
- Asset coverage list for Stone Age and Medieval buildings.
- Terrain and biome pass aligned to the GDD world description.
- Environmental set dressing for forests, rivers, coastline, plains, and mountains as needed for EA maps.
- Citizen visual treatment appropriate to the chosen simulation representation.
- VFX coverage for fire, production activity, weather, and disasters.
- UI visual polish pass consistent with readability needs.
- Audio bus structure and core sound categories.
- Core ambience loops and event cues.
- Screenshot and trailer capture guidelines.
- Asset audit showing final, placeholder, and must-replace-before-launch content.
- Final note on what art polish remains intentionally deferred to post-EA.

### Dependencies
- Phase 7 usability foundation and stable system feature set.

### Entry Criteria
- Camera scale and building readability requirements are stable.
- The project knows which systems and structures are definitely in EA.

### Exit / Go-No-Go Criteria
- Stone and Medieval look distinct from each other.
- The build is marketable enough for storefront imagery and trailer capture.
- Audio improves feedback and atmosphere without overwhelming play.
- Placeholder use is controlled, documented, and acceptable for EA.

### Risks and Mitigation
- Risk: art polish consumes time needed for stability.
  - Mitigation: freeze feature additions and prioritize the most visible assets first.
- Risk: visual style becomes inconsistent because of mixed asset sources.
  - Mitigation: use a style guide for materials, color palette, scale, and lighting.
- Risk: audio is under-scoped and the game feels lifeless.
  - Mitigation: prioritize ambience, UI feedback, and event cues before extra music variety.

### Budget / Tooling Note
- This is the primary phase where small outsourcing is most defensible if needed for key art, logo treatment, music polishing, or trailer assistance.
- Keep spend bounded to outputs that improve store conversion or first impressions.

### GDD Traceability
- Primary: Section 9.1, Section 9.2, Section 9.3
- Supporting: Section 6.1 world presentation and Section 8 UI presentation

## Phase 9: Stability, Saves, Balancing, and Performance

### Rough Effort
`6-10 weeks`

### Phase Purpose
Convert a feature-complete EA build into a shippable one. This is the phase for hardening saves, finding scale limits, balancing loops, resolving stability issues, and defining the performance envelope honestly.

### Primary Workstreams
- QA
- Engineering
- Balance
- Performance profiling
- Documentation

### Phase Milestones
- `M9.1 - Save/load reliability pass`
  - Stress-test saves across era transitions, event recovery, route changes, and repeated reloads.
  - Accepted when save corruption is no longer a known risk in normal play.
- `M9.2 - Balance and progression pass`
  - Tune resource rates, need curves, unlock pacing, trade value, taxes, and crisis severity.
  - Accepted when the Stone -> Medieval arc feels fair, understandable, and replayable.
- `M9.3 - Performance profile defined`
  - Set and validate the practical EA population ceiling and target hardware expectations.
  - Accepted when performance targets are documented and reproducible.
- `M9.4 - Regression suite stabilized`
  - Build a recurring test cadence for launch, save/load, economy flow, crisis handling, and progression.
  - Accepted when release candidates can be evaluated consistently.

### Detailed Deliverables
- Save compatibility checklist and migration log.
- Full smoke test checklist for every build candidate.
- Population-scale test cases, including the GDD-recommended validation points around `500`, `1,000`, and `5,000` population or the nearest equivalent if the design evolves.
- Balance notes for early survival, mid-arc settlement growth, taxes, pricing, and disaster recovery.
- Performance budgets for simulation tick time, load time, and memory use.
- Known bottleneck list with severity ranking.
- Crash, blocker, and exploit triage list.
- Final EA hardware support note for Windows.
- Content bug sweep for broken buildings, missing strings, missing audio, and broken UI states.

### Dependencies
- Phase 8 marketable content pass.

### Entry Criteria
- All intended EA features are in the build.
- Remaining work is predominantly quality, stability, performance, and tuning.

### Exit / Go-No-Go Criteria
- Save/load is reliable under normal play conditions.
- Target performance is documented and acceptable on intended Windows hardware.
- The Stone Age -> Medieval loop is reasonably balanced and not self-defeating.
- Blocker and critical bugs are below the agreed release threshold.
- The team knows the actual scope and performance ceiling of the EA build.

### Risks and Mitigation
- Risk: performance fails at intended city sizes.
  - Mitigation: document the real ceiling, optimize hotspots, and reduce visual or simulation detail where needed.
- Risk: balance work expands endlessly.
  - Mitigation: focus on fairness, readability, and catastrophic failure prevention rather than perfection.
- Risk: save bugs surface too late.
  - Mitigation: run repetitive save/load drills throughout the phase and on RC candidates.

### Budget / Tooling Note
- External QA or compatibility testing can be justified here if affordable.
- Do not spend budget on new features; spend it on shipping confidence.

### GDD Traceability
- Primary: Section 4, Section 5, Section 7, Section 10.2, Section 12.1
- Supporting: all gameplay sections via stability and balancing

## Phase 10: EA Feature Lock and Release Preparation

### Rough Effort
`4-6 weeks`

### Phase Purpose
Stop expanding the game and prepare to ship it. This phase aligns the build, store presence, messaging, support materials, and release process into a single launch package.

### Primary Workstreams
- Release ops
- QA
- Engineering
- Marketing/community
- Documentation

### Phase Milestones
- `M10.1 - Feature lock declared`
  - Freeze scope except for bug fixes, performance work, and release blockers.
  - Accepted when no discretionary feature work remains in flight.
- `M10.2 - Storefront and marketing package complete`
  - Finish page copy, screenshots, capsule art, trailer, feature list, and community messaging plan.
  - Accepted when the store page can launch without placeholder messaging.
- `M10.3 - Release process rehearsed`
  - Practice build creation, versioning, changelog updates, backup/archival, and RC sign-off.
  - Accepted when the release process is repeatable and documented.
- `M10.4 - Ship/no-ship review`
  - Review scope completeness, blocker counts, performance data, known issues, support readiness, and messaging.
  - Accepted when the project is ready to transition into launch execution.

### Detailed Deliverables
- Release branch policy and tagging/versioning rules.
- Finalized EA feature list.
- Known-issues list and player-facing caveats.
- Store page assets: short description, long description, feature bullets, screenshots, trailer, branding visuals.
- Community plan: announcement beats, FAQ, bug reporting channels, patch communication rules.
- Support documentation: controls, settings, troubleshooting basics, save location info, backup guidance.
- Legal/compliance basics: third-party attribution, credits, asset license verification, privacy wording if analytics or crash reporting is present.
- Build archival workflow and rollback plan.
- Pricing/support assumption note if pricing is finalized here.
- Final launch checklist for RC build approval.

### Dependencies
- Phase 9 stability and performance gate.

### Entry Criteria
- The build is feature-complete for EA.
- Major performance and save blockers are already resolved or tightly bounded.

### Exit / Go-No-Go Criteria
- Scope is frozen.
- The storefront package is presentable and accurate.
- Release steps have been rehearsed end to end.
- Support channels and issue intake paths are ready.
- The project passes a formal ship/no-ship review.

### Risks and Mitigation
- Risk: release prep exposes missing product clarity.
  - Mitigation: write store copy from the real feature set, not the aspirational one.
- Risk: feature lock is broken by late ambition.
  - Mitigation: treat any new feature as a post-EA candidate unless it resolves a release blocker.
- Risk: public expectations exceed actual EA scope.
  - Mitigation: message clearly that EA currently covers Stone Age and Medieval sandbox play.

### Budget / Tooling Note
- Budget is most justified here for trailer finishing, key art polish, storefront graphic support, or focused QA.
- Any spend should directly improve launch readiness or storefront conversion.

### GDD Traceability
- Primary: Section 1, Section 8, Section 9, Section 10, Section 12.2
- Supporting: all sections through market-facing packaging

## Phase 11: Early Access Launch

### Rough Effort
`1-3 weeks`

### Phase Purpose
Execute the release cleanly, monitor the live build, and respond quickly to launch issues without reopening scope.

### Primary Workstreams
- Release ops
- QA
- Engineering
- Community/support
- Documentation

### Phase Milestones
- `M11.1 - Release candidate validated`
  - Run final smoke, save/load, install, launch, and storefront verification checks.
  - Accepted when the RC is approved for release.
- `M11.2 - Storefront launch executed`
  - Publish the build, patch notes, announcements, and support contact path.
  - Accepted when players can purchase/download and launch the game.
- `M11.3 - Day-1 monitoring and triage`
  - Watch crash data, community bug reports, reviews, and support requests.
  - Accepted when urgent problems are triaged and hotfix readiness is confirmed.
- `M11.4 - Launch retrospective logged`
  - Record what worked, what failed, and what moves to the post-EA roadmap.
  - Accepted when the EA launch state is documented and future planning can begin.

### Detailed Deliverables
- Approved release candidate build.
- Final release notes and known-issues note.
- Storefront publish confirmation and screenshots of live listing.
- Launch-day support rota, even if solo and lightweight.
- Bug triage board with severity categories.
- Hotfix decision rules and patch preparation checklist.
- Launch metrics summary: installs/wishlists/conversion if available, crash rate, top issues, feedback themes.
- Short post-launch retrospective focused on stability, scope clarity, and player comprehension.

### Dependencies
- Phase 10 ship/no-ship approval.

### Entry Criteria
- Release candidate exists and has passed internal checks.
- Support and communication paths are live.

### Exit / Go-No-Go Criteria
- The EA build is live and installable.
- Players can start, play, save, and quit without widespread critical failure.
- A triage loop exists for day-1 issues.
- The project has a documented launch-state baseline for post-EA planning.

### Risks and Mitigation
- Risk: launch-day blockers appear despite RC testing.
  - Mitigation: maintain hotfix readiness and rollback-capable archives.
- Risk: player expectations mismatch the actual EA scope.
  - Mitigation: restate scope clearly in patch notes, store page, and FAQ.
- Risk: solo support load becomes overwhelming.
  - Mitigation: prepare templates for responses, issue intake, and prioritization before launch day.

### Budget / Tooling Note
- Keep a small reserve for emergency release tooling, storefront fixes, or limited external QA verification if needed.
- Avoid any non-essential spend once the build is live.

### GDD Traceability
- Primary: Section 1, Section 12.2
- Supporting: all implemented sections as the live release culmination

## 8. Feature-to-Phase Traceability Matrix

| GDD Section | Feature Area | Planned Phases | EA Outcome |
| --- | --- | --- | --- |
| 1 | project overview, vision, player fantasy | 0, 3, 10, 11 | carried into product definition, vertical slice validation, and release messaging |
| 2 | core gameplay loop, challenge philosophy, win conditions | 2, 3, 4, 7, 9 | fully implemented for EA through sandbox milestone play and progression gates |
| 3 | era progression | 4, 9 | Stone Age -> Medieval implemented; later eras deferred |
| 4 | citizen needs system | 2, 3, 4, 7, 9 | implemented and tuned across EA scope |
| 5 | economy system | 2, 3, 5, 7, 9 | harvesting, chains, trade, pricing, taxes, and budgets implemented at EA depth |
| 6 | world and AI cities | 2, 5, 8, 9 | procedural map, AI city-state trade layer, and diplomacy-lite implemented |
| 7 | dynamic events and pressure systems | 5, 6, 7, 9 | disasters and economic crises implemented; full Industrial/Modern climate model deferred |
| 8 | user interface and experience | 2, 3, 7, 8, 9 | full EA HUD, panels, overlays, accessibility basics, and sandbox readability support |
| 9 | art direction | 1, 8, 10 | realistic Stone/Medieval presentation implemented to an EA marketability standard |
| 10 | technical considerations | 1, 2, 9, 10 | engine selection, simulation architecture, performance profile, release pipeline defined |
| 11 | out of scope v1.0 | 0, 10 | explicitly deferred and protected from scope creep |
| 12 | open questions and next steps | 0, 1, 2, 5, 6, 7, 9 | converted into milestone work, answers, or deferrals |

## 9. Open Questions Resolution Map

| GDD Open Question | Resolution Phase | Resolution Target |
| --- | --- | --- |
| target map size and max population before performance degrades | 2 and 9 | prototype safely in Phase 2, lock real EA ceiling in Phase 9 |
| supply/demand pricing granularity in early eras | 5 | choose the simplest readable model that creates visible scarcity/abundance behavior |
| visible citizen identities vs aggregate representation | 2 and 3 | decide based on performance, readability, and emotional payoff during foundation and vertical slice review |
| territory expansion mechanic | 4 and 5 | decide whether expansion is build-out, claim-based, or hybrid before economy/trade scale-up |
| visual language for climate change effects | 6 and 8 | define EA precursor presentation in Phase 6 and polish its visual treatment in Phase 8 |

## 10. Deferred Scope List

| Deferred Item | Source | Defer Reason | Re-entry Trigger |
| --- | --- | --- | --- |
| Industrial era gameplay | GDD Section 3 | outside locked EA scope | revisit after EA stability and player retention data |
| Modern era gameplay | GDD Section 3 | outside locked EA scope | revisit after Industrial planning or major post-EA milestone |
| full climate meter and global climate progression | GDD Section 7.4 | tied to Industrial/Modern scope | revisit when later eras enter production |
| advanced diplomacy, alliances, treaties, wars | GDD Section 11 | explicitly out of scope | revisit only if trade/diplomacy-lite proves valuable post-EA |
| military units and combat | GDD Section 11 | explicitly out of scope | revisit only if game direction changes substantially |
| multiplayer / co-op | GDD Section 11 | explicitly out of scope and high complexity | revisit only after stable single-player post-EA base |
| mod support | GDD Section 11 | explicitly planned post-launch | revisit after save/data formats stabilize in live service |
| mobile port | GDD Section 11 | explicitly out of scope | revisit only after PC EA and platform fit review |
| campaign / scripted scenario mode | GDD Section 11 | explicitly out of scope | revisit if sandbox loop proves strong and content bandwidth exists |
| Mac launch build | roadmap assumption | Windows-first focus for solo release | revisit after Windows EA stabilizes |
| long-form tutorial scenario | roadmap assumption | sandbox-only onboarding chosen for EA | revisit if usability testing shows tooltip/onboarding limits |
| full final art on every asset | roadmap assumption | mixed placeholder/final art accepted for EA | revisit during post-EA content polish |
| cinematic photo mode | GDD Section 9.3 | low priority relative to shipping core systems | revisit once presentation polish is no longer blocking release quality |

## 11. Final Early Access Readiness Checklist

### Product Scope
- [ ] Windows-first EA feature list is final and accurate.
- [ ] Stone Age and Medieval are both fully playable.
- [ ] No Industrial or Modern dependency remains in required content.
- [ ] All explicitly deferred features are removed from the release promise.

### Gameplay and Systems
- [ ] Core loop works from new settlement to stable Medieval state.
- [ ] Citizen needs, jobs, economy, and progression all interact correctly.
- [ ] Trade routes and AI city-states function reliably.
- [ ] Disasters and economic crises are readable and recoverable.
- [ ] Pause, speed controls, and management actions behave correctly.

### UI / UX / Accessibility
- [ ] Default HUD surfaces the essential state.
- [ ] Drill-down panels answer building, citizen, and city-wide questions.
- [ ] Overlays are readable and colorblind-safe.
- [ ] Tooltips, font scaling, and pause-anytime management are present.
- [ ] New players can self-teach without a scripted tutorial.

### Content / Presentation
- [ ] Stone Age has a distinct visual identity.
- [ ] Medieval has a distinct visual identity.
- [ ] The transition between eras feels visually rewarding.
- [ ] Placeholder assets that remain are intentional and non-confusing.
- [ ] Audio feedback exists for UI, ambience, production activity, and major events.

### Stability / Saves / Performance
- [ ] The game launches reliably on intended Windows targets.
- [ ] Save/load works across normal play, progression, and crisis recovery.
- [ ] No known blocker or critical crash remains open.
- [ ] Performance targets are documented and validated at the chosen EA city-size ceiling.
- [ ] Load times and memory use are acceptable for the declared target hardware.

### QA / Documentation
- [ ] Smoke test checklist is current and has been run on the release candidate.
- [ ] Known issues are documented for players.
- [ ] Balance notes and performance notes are up to date.
- [ ] Third-party asset and audio attributions are complete.
- [ ] Support and troubleshooting documentation exists.

### Release Operations
- [ ] Feature lock is in effect.
- [ ] Store page text, screenshots, trailer, and branding assets are final.
- [ ] Build archival and rollback procedures are ready.
- [ ] Day-1 bug triage workflow is ready.
- [ ] Release notes, FAQ, and communication templates are prepared.
- [ ] Hotfix criteria are documented.

## 12. Completion Standard for This Milestone Document

This roadmap should be treated as complete only when:
- Every major GDD section is mapped to an implementation phase or explicitly deferred.
- Every phase includes purpose, workstreams, deliverables, dependencies, entry criteria, exit criteria, risks, budget note, and GDD traceability.
- The plan stays consistent with the locked assumptions: part-time solo, engine spike first, Windows-first, Stone Age + Medieval EA, sandbox-only onboarding, and full release ops through launch.
- The document can be handed to another engineer, producer, or future-self without leaving milestone-sequencing decisions unresolved.
