# R24R1 Left Common Generic-SI Profile

Version: 0.8.29-test7C10Z-r24r1-audited-final-closure

Left/Attack Common now shares the existing ordinary small-SI contact gates:

- Continuous sweep: `ProcessDashSweep`, distance-to-segment limit `dash_sweep_radius=180.0`.
- Front acquisition: `ApplyGRDashFrontAOE`, range `600.0`, half-angle `50.0`, and the same static-world visibility gate as ordinary small SI.
- Generic small-SI launch profile: `GetDirectionalLaunchProfile("smoker")`, horizontal `980.0`, vertical `330.0`.
- Confirmed kill: existing delayed Common kill/ragdoll transaction remains in `ArmCommonRagdollLaunch`.
- Corpse launch: existing ragdoll helper receives the generic small-SI launch profile for `sourceType="sweep_hit"`.
- Reward: none.
- Aerial chain: none.
- Common-specific Ground and Right behavior: unchanged.

The canonical generic ordinary small-SI class represented by this profile is Smoker; the same default profile also covers Hunter, Jockey, and Spitter in `GetDirectionalLaunchProfile`. Boomer retains its separate native-death/bile semantics.
