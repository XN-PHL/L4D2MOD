# R24R1 Boomer Temporary-Health Eligibility Matrix

Version: 0.8.29-test7C10Z-r24r1-audited-final-closure

| Source route | Eligibility | Temp-health timing | Charge behavior | Native death / bile behavior |
|---|---|---|---|---|
| Ordinary melee | Existing eligible melee survivor hits a live Boomer with positive native melee damage | `AllowTakeDamage` calls `ApplyBoomerMeleeTempRewardBeforeNativeDeath` before the victim can become invalid; requests existing `special_hit_temp_health_amount=40.0` | This pre-death helper does not grant charge (`charge_route=false`); existing qualified-hit charge route remains unchanged | Existing native death behavior remains unchanged |
| Attack Dash | Confirmed Attack Dash contact with Boomer | Existing full mode reward moved immediately before `ExecuteSkillBoomerNoNewBileCandidateOnce` | Existing `HandleModeQualifiedContactReward` still grants the same charge | Existing no-new-bile candidate and 2.00-second bile guard functions are byte-identical to parent |
| Ground Dash | Existing confirmed Ground Boomer route | Existing pre-death reward path unchanged | Existing charge behavior unchanged | Existing no-new-bile behavior unchanged |
| Right Dash | Existing confirmed Right Boomer route | Existing live-target reward path unchanged | Existing charge behavior unchanged | Existing route unchanged |

Deduplication uses the existing `SpecialHitDedup` table with an isolated `boomer_temp:` key. This prevents duplicate temporary health without consuming the existing qualified-hit key used by charge/impact/FX processing.
