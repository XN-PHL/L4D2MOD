# v0.8.28 Four-Skill Dash

This release promotes the user-tested runtime to the stable Four-Skill Dash identity without changing gameplay function bodies.

## Highlights

- Four dash routes: Ground, Air Short, Attack, and Right control dash.
- Final Ground startup uses a safe direct offset-20 airborne acquisition, with offset-22/24 fallbacks only when raw ground state remains true.
- Ground FLAT phase remains 0.25 seconds with one initial 1450 horizontal write and input-mask-change steering.
- Airborne triple slash, target-specific Tank/Witch/Charger handling, rock/parry/shard logic, melee speed enhancement, fall protection, and the 18-charge HUD remain intact.
- In-game release notice is reduced to one bilingual identity line.

## Validation

- User runtime acceptance: PASS.
- Gameplay function body changes from the accepted runtime baseline: 0.
- Codex did not launch the game during release preparation.
