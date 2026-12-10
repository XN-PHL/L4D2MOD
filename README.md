# XNP Ghost Runner｜求生之路 2

四技能冲刺与近战强化，支持八向地面冲刺和空中连斩。当前仓内版本为 **0.9.1 / R29**，多人模式尚未测试。

**[下载 R29 VPK](https://raw.githubusercontent.com/XN-PHL/L4D2MOD/f2d4b452ea6701bb2cbe8959bb2d0d80e30ebeaa/VERSIONS/v0.9.1_R29/ARTIFACTS/xnp_gr_0.9.1_test7c11d_r29_terminal_heavy_hemisphere_scan.vpk)**，放入 `Left 4 Dead 2/left4dead2/addons`。使用同一 VScript 入口的 XNP 版本只启用一个，无需 SourceMod 或 VSLib。

习惯用 Steam 管理模组的玩家可查看[创意工坊项目页](https://steamcommunity.com/sharedfiles/filedetails/?id=3780918320)，页面标题标示 v0.8.28。[R26 历史预览版](https://github.com/XN-PHL/L4D2MOD/releases/tag/v0.9.1-r26-preview)另有独立附件。

## Left 4 Dead 2 Four-Skill Dash & Melee Overhaul

A standalone Left 4 Dead 2 VScript movement and melee overhaul featuring 8-way Ground Dash, airborne Attack/Right Dash, Tank & Charger control, fall protection, combo damage, Quickdraw and more. No SourceMod or VSLib required.

## Current public line

- Public version: `0.9.1`
- Current engineering successor: `0.9.1 / R29 / C11D`
- Automated gates: PASS
- Horizontal / terminal Heavy runtime feel: USER_POSITIVE
- Later vertical/full-vector rebound experiments: rolled back; not current
- Multiplayer: NOT TESTED

## Main gameplay

- 8-way Ground Dash
- Airborne Attack Dash / triple slash, up to three consecutive uses
- Right Dash knockback/control
- Dedicated Tank / Charger heavy-target interactions
- Air Hold / Air-short
- 24-point DASH resource system
- Fall protection
- Emergency escape
- Faster melee attack speed (~1.8x vanilla)
- Quickdraw
- Consecutive-hit damage scaling
- Common Blast
- Tank Rock Parry
- Smoker escape
- Dedicated Boomer / Witch / Tank behavior
- Hidden 10-second self-terminate for unrecoverable map-out/stuck states

## Controls

The Skill Key is the in-game **Walk / Stealth** key, default **Left Shift**.

- Ground: Skill Key + movement direction
- Airborne: keep holding Skill Key + Left Click → Attack Dash
- Airborne: keep holding Skill Key + Right Click → Right Dash
- Airborne: hold Skill Key → Air Hold
- Release during Air Hold → Air-short

## Installation

Place the packaged VPK in:

`Left 4 Dead 2/left4dead2/addons`

Enable only one XNP build that owns the same VScript entry.

No SourceMod or VSLib is required.

## Versioned source policy

Historical source is preserved. Do not overwrite old stable source snapshots.

- Legacy root `SOURCE/`: historical v0.8.28 source
- Current v0.9.1 source: `VERSIONS/v0.9.1_R29/SOURCE/`

## Validation status

R29 passed:
- static audit;
- official VPK build/reverse identity checks;
- install identity check;
- ordinary `c1m1_hotel` load smoke.

Horizontal and terminal Heavy interaction feel is user-positive. Later
vertical/full-vector rebound experiments were rolled back and are not part of
the current baseline. Multiplayer remains not tested.

## Links

- Steam Workshop current project: https://steamcommunity.com/sharedfiles/filedetails/?id=3780918320
- Repository: https://github.com/XN-PHL/L4D2MOD

A Nexus Mods link may be added after the Nexus page is successfully published and verified.

## License

MIT for user-authored source. Left 4 Dead 2, Source, Valve and related game assets belong to Valve or their respective rights holders.
