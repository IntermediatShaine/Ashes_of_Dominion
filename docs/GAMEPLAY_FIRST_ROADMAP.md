# Gameplay-first demo roadmap — 2026-12-01

Owner direction: implement the gameplay and technical systems before final voice/audio and graphical perfection. Use existing placeholder assets and make UI/telegraphs readable; do not undertake final art production. This roadmap is a proposed ordering, not measured readiness or approval of new balance formulas.

## Gates and bounded slices

| Order | Focus | Exit evidence |
| --- | --- | --- |
| 1 | Stability and persistence | Windows playthrough; import/tests/smoke/relaunch green; review schema-3 migrations and persistent POIs; decide legacy wilderness checkpoint contract before altering saves |
| 2 | Combat | Attack/death/peaceful-map invariants; readable windups, responsive dodge/defense and distinct attack styles; data-driven values and physics regression tests |
| 3 | Progression | Survivor start retained; XP and attributes produce effects; unlock and equip a small set of classes and equipment; alignment and reputation independent; save round trips |
| 4 | Exploration | Mist-safe previews; meaningful alternative routes; small dungeon and persistent encounters, loot and discovery; deterministic seed/version tests |
| 5 | Settlement | Production, housing, staffing, upgrades and governance tradeoffs; meaningful resource scarcity and defense; no duplicate rewards or negative stocks |
| 6 | Factions | Autonomous bounded world ticks, diplomacy, territorial change and threat after configurable expedition grace; distinguish personal morality from relations |
| 7 | Companions and military | Small representative slice: up to three important companions, permanent death/capture as designed, recruitment and autonomous soldiers; avoid full-scale army expansion until foundations stable |
| 8 | Narrative and onboarding | Clear survivor opening, guided first expedition and return, consequential choices and explicit next objectives; text only |
| 9 | Functional interface | HUD, character, inventory, settlement, map, diplomacy, pause/save/load; useful feedback and readable placeholders; keyboard/mouse and viewport checks |
| 10 | Distribution | Windows build and fresh-machine playtest; Steam integration staged separately; no store credentials in source |
| 11 | Final presentation | Final 2.5D art, animation, graphical polish, sound and voice; replace assets through the visual registry where applicable |
| 12 | Release | Final balance, performance, regression, accessibility and distribution verification |

Testing and functional UI are continuous. Preserve CharacterState / UniverseState / MultiverseState ownership, deterministic named RNG streams, versioned saves and migration, stable landmarks, service boundaries and established design. Prefer one tested branch/PR per slice. No large rewrites or progress percentage inflation. Proposed advanced abilities, companion/military numbers, transfer rules and governance formulas remain decisions to review; implement a limited demo rather than every planned endgame system.

## First slice
Fix documented melee attack guard, including cancellation before the next physics sweep; extend existing integration test and add focused tests. No art or audio changes. CI and manual gameplay acceptance required before merge. Subsequent slice: baseline Windows manual acceptance and combat feel tuning; legacy wilderness persistence architecture remains a separate decision.
