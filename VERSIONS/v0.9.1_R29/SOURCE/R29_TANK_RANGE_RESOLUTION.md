# R29 Tank Range Resolution

- RADIUS_SOURCE=FALLBACK_USER_DESIGN_224
- Local static file search did not expose authoritative tank_swing_range/tank_attack_range values.
- Runtime dynamic cvar following is not used.
- Candidate widths remain Tank 210 and Charger 160 for enumeration/diagnostics only.
- Immediate heavy settlement uses a separate 24.0 hull-gap/current-tick sweep margin plus vertical validity and strict world LOS.
- Terminal settlement uses actual terminal origin, fixed hull gap <=224.0, forward hemisphere dot >=-0.001, vertical validity, strict world LOS, and Tank/Charger-only filtering.
- User samples: 196.623 => immediate FAIL; 21.1574 => immediate PASS.
