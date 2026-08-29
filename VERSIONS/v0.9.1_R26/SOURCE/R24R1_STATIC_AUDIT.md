# R24R1 Static Audit

Version: 0.8.29-test7C10Z-r24r1-audited-final-closure
Build marker: GR_0829_TEST7C10Z_R24R1_AUDITED_FINAL_CLOSURE_A
Parent core SHA-256: 11ABEE5712FECDB7937396C2E9F782143FFF3FE1D64B8F29BD9EAADB3B6D60E5
C10Z staged core SHA-256: 620FC9A2528C01DF95FEE0E9344B8440AE300375635310D07BDC9184B4C6DF7B

## Static gates

- UTF-8 without BOM: PASS for every text/config/VMT file.
- NULL bytes: PASS (none in text/config/VMT files).
- Lexical balance: PASS; `()`, `{}`, and `[]` all end at zero and never go negative outside strings/comments.
- Strings and block comments: PASS, closed.
- Same-line `} try`: PASS, zero.
- Empty catch followed by same-line execution: PASS, zero.
- Duplicate function definitions: PASS, zero among 781 functions.
- Old C10Y runtime identity in core: PASS, zero.
- C10H Harness marker in core: PASS, zero.

## Four-route closure

1. Boomer temporary health: pre-native ordinary-melee hook is attached in `AllowTakeDamage`; Attack Dash reward executes before native-death candidate; Ground and Right routes remain unchanged.
2. Door panel: visible panel lifetime is 5.0 seconds; panel-only linear impulse is multiplied by 1.20. Fragment lifetime remains 1.20 seconds and `SpawnDoorFragments` is byte-identical at function-block level.
3. Right Common: confirmed contact calls `ApplyRightCommonForcedDisplacement`; it uses ordinary-SI displacement steps and verifies position delta. No reward, stun, or special-lifecycle call exists in the Common branch.
4. Left Common: both sweep and front contact gates include Common; front visibility uses the same static-world path as ordinary small SI; live and corpse launch use the generic SI profile; no reward or chain is granted.

## Frozen settings

- Ground initial XY speed: 2200.0.
- Ground total skill distance: 150.0.
- Recharge interval/amount: 8.0 seconds / +1.
- Emergency cooldown: 12.0 seconds.
- High-speed fall guard: 1000.0 arm, 900.0 rearm, 3.0 seconds.
- Fall protection route retains `IgnoreFallDamage`.
- Right speed: `1450.0 * 0.80 = 1160.0`.
- Existing Boomer no-bile candidate and bile-guard functions: function-block hashes equal to parent.

## Frozen function-block hashes

PASS for door snapshot/restore/fragments, Right control profile/heavy push/line geometry, special control launch, Boomer no-bile and guard lifecycle, Left small-special classifier, and directional launch profile.

No runtime gameplay success is claimed by this static audit. Ordinary-map load smoke only verifies mount/include/initialization.
