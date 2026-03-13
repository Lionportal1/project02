# Performance Budgets

See also: [EA milestone document](./Chronicles_of_Civilization_EA_Milestone_Document.md)

## Purpose
This document defines provisional performance expectations for the Windows-first Early Access target. These are Phase 0 planning budgets and must be validated or revised during Phase 1 engine evaluation and Phase 9 optimization.

## Target Platform Assumption
- Primary platform: Windows PC
- Input assumption: keyboard and mouse first
- Hardware target class: mid-range gaming or productivity PC suitable for simulation games

## Provisional Budgets
| Area | Target | Floor | Validation Phase |
| --- | --- | --- | --- |
| Frame rate during typical play | 60 FPS | 30 FPS | Phase 9 |
| Frame rate at max supported EA city size | 30 FPS | 24 FPS | Phase 9 |
| Boot to main menu | <= 20 seconds | <= 30 seconds | Phase 1, Phase 9 |
| Load existing save | <= 10 seconds | <= 20 seconds | Phase 9 |
| Manual save completion | <= 5 seconds | <= 10 seconds | Phase 9 |
| Autosave disruption | low and clearly communicated | no lock-up or data loss | Phase 9 |
| Memory use | < 4 GB RAM | < 5 GB RAM | Phase 9 |

## Profiling Priorities
- simulation tick cost
- camera and visibility management cost
- UI overlay refresh cost
- save/load serialization cost
- world generation or load setup cost

## Reporting Rules
- Record both the test scenario and the hardware class when capturing performance numbers.
- Separate typical-play metrics from stress-case metrics.
- If the supported city-size ceiling changes, update this document and the milestone roadmap references.
