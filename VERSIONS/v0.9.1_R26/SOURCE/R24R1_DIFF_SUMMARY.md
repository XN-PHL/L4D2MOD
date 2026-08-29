# R24R1 Diff Summary

Parent: XNP_GR_0.8.29_TEST7C10Y_R23R1_AUDITED_THREE_ISOLATED_FIXES_SOURCE
Child: XNP_GR_0.8.29_TEST7C10Z_R24R1_AUDITED_FINAL_CLOSURE_SOURCE

Changed runtime/config identity files:

- `addoninfo.txt`
- `BASELINE_IDENTITY.json`
- `README_TEST.md`
- `ems/xnp_ghostrunner_execution_branch/settings_core.cfg`
- `scripts/vscripts/director_base_addon.nut`
- `scripts/vscripts/xnp_ghostrunner_execution_branch.nut`

Core diff size before reports: 105 insertions, 28 deletions. Runtime changes are limited to 11 function blocks:

- `SpawnDoorPanelProxy`
- `HandleQualifiedSpecialHit`
- `ApplyBoomerMeleeTempRewardBeforeNativeDeath` (new)
- `AllowTakeDamage`
- `ArmCommonRagdollLaunch`
- `KillAttackDashCommonTarget`
- `ApplyRightCommonForcedDisplacement` (new)
- `ProcessRightDashPushHit`
- `ProcessAttackDashHit`
- `ProcessDashSweep`
- `ApplyGRDashFrontAOE`

No other function block changed. `settings_combat.cfg` and all materials are byte-identical to parent.
