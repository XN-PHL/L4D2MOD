# XNP Four-Skill Melee System v0.9.1 — R26 Preview

## Release status

This is a **preview/prerelease artifact** for the current 0.9.1 engineering successor.

Automated validation:
- Static audit: PASS
- Official VPK reverse identity: PASS
- Install identity: PASS
- `c1m1_hotel` load smoke: PASS
- Parent mutation count: 0

User runtime:
- Tank Right Dash player rebound: PENDING visual check
- Charger Right Dash player rebound: PENDING visual check
- Multiplayer: NOT TESTED

Do not present this release as final runtime verification.

## Highlights

- Four-skill melee mobility system
- 8-way Ground Dash
- Airborne triple slash / Attack Dash
- Right Dash knockback and heavy-target collision behavior
- Air Hold / Air-short
- 24-point DASH resource
- Fall protection and emergency escape
- Melee speed enhancement, Quickdraw, combo scaling
- Common Blast and Tank Rock Parry
- Dedicated Special Infected interactions
- Hidden self-terminate for unrecoverable stuck states

## R26 narrow change

R26 addresses Right Dash player recoil ownership for heavy targets:
- Tank recoil becomes the final velocity owner for the event;
- Charger gains the same-class player rebound route;
- no authorized change to the established Tank recoil profile;
- no change to Left/Attack Charger behavior;
- no change to self-terminate behavior.

## Artifacts

- `XNP_Four_Skill_Melee_System_v0.9.1_R26_Preview.vpk`
  - SHA-256: `085A696FEAB921E0CEA1FE716B6AAA8E776C84A83A0265909994DDC08DB60D6C`
- `XNP_Four_Skill_Melee_System_v0.9.1_R26_SOURCE.zip`
  - SHA-256: `7527BEF6010AB7321B7816BB659A8940CCC599ED9374320B77CF4BFCDC281C6A`

## Source layout

To preserve historical stable source, do not overwrite root `SOURCE/`.

Place the current snapshot under:

`VERSIONS/v0.9.1_R26/SOURCE/`
