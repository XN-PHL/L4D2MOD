# R29 Diff Scope Audit

Result: PASS

## Parent

- Core SHA256: 06FA10BAF9C79542A6B6D1536D70A851F1ACB82D602775EBE05DBDB774174457
- Core size: 1111917

## R29

- Core SHA256: 19C0122D31B6C54638C826016D4E7DF687071A9D113E227A528E23DE235078F3
- Core size: 1126323
- New functions: IsRightHeavyTargetType, NormalizeRightHeavyDirection, GetLockedRightHeavyDashDirection, LockRightHeavyDashDirection, ClearRightHeavyDirectionLock, GetRightHeavyPointGap, ConfirmRightHeavyImmediateContact, IsRightHeavyTerminalFinishReason, FindRightHeavyTerminalPrimary, ProcessRightHeavyTerminalScan, FinishGRDashStrikeWithRightTerminalScan

## Changed parent files

- addoninfo.txt
- BASELINE_IDENTITY.json
- ems/xnp_ghostrunner_execution_branch/settings_combat.cfg
- ems/xnp_ghostrunner_execution_branch/settings_core.cfg
- README_TEST.md
- scripts/vscripts/director_base_addon.nut
- scripts/vscripts/xnp_ghostrunner_execution_branch.nut

## Unexpected changed files

- none

## Missing parent files

- none

Frozen Common, small-special, Witch, Attack, Ground, Air Hold, emergency, fall, melee, Quickdraw, combo, Common Blast, Rock Parry, door and HUD functions were not edited except shared helpers receiving optional overrides whose default path retains R26 behavior.
