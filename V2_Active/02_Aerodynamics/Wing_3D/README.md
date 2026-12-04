# V2 NACA 4412 Isolated Wing

The XFLR5 v6.62 model uses a symmetric rectangular wing with a 1.550 m span, a 0.238 m chord, a 0.3689 m² area and zero sweep, twist and dihedral. Aspect ratio is 6.513. The recorded VLM mesh uses 13 chordwise panels and 19 spanwise panels per half-wing, or 494 panels. The design mass of 630 g is used to calculate the lift reference independently of the isolated-wing model mass.

[Wing XML](models/V2_NACA4412_Wing.xml) · [Geometry and mesh screenshot](figures/wing_geometry.png)

## Runs and results

All runs are Type 1 fixed-speed analyses. The lift reference follows steady level flight, C_L = 2mg/(ρV²S), with ρ = 1.225 kg/m³ and g = 9.81 m/s². The 6 and 8 m/s cases require C_L = 0.760 and 0.427, respectively.

| Export | Stored angle range | Angle at required lift | C_Di | C_Dv | C_D |
| --- | --- | ---: | ---: | ---: | ---: |
| [8 m/s VLM2, inviscid](data/8ms_vlm2_inviscid.csv) | −4° to 8° | 1.50° | 0.00901 | 0 by setup | 0.00901 |
| [8 m/s VLM2, viscous](data/8ms_vlm2_viscous.csv) | −4° to 8° | 1.50° | 0.00901 | 0.01488 | 0.02390 |
| [6 m/s VLM2, inviscid](data/6ms_vlm2_inviscid.csv) | −2° to 10° | 5.91° | 0.02832 | 0 by setup | 0.02832 |
| [6 m/s LLT](data/6ms_llt.csv) | −2° to 16° | 5.30° | 0.02954 | 0.01963 | 0.04917 |

The table uses the 1.50° exported row at 8 m/s and linear interpolation at the required lift for 6 m/s. Drag estimates use D = ½ρV²SC_D. At 8 m/s the viscous VLM2 case gives 0.346 N of wing drag and a wing-only L/D of 17.9. At 6 m/s the stored LLT values give approximately 0.400 N and 15.5 at the target lift. The LLT CSV contains no per-point warning flags. The solver log remains the source for checking polar coverage at individual points.

The 8 m/s lift curves match at the exported precision. The viscous run adds profile drag, which accounts for about 62% of estimated wing drag at the lift reference. At 1.50°, the local lift coefficient peaks near 0.49 at the center and declines toward both tips. The peak was read approximately from the spanwise plot.

![Local wing loading at 8 m/s and 1.5 degrees](figures/8ms_vlm2_inviscid_spanwise.png)

[Viscous operating-point screenshot](figures/8ms_vlm2_viscous_spanwise.png)

## Stall status

The highest stored LLT C_L is 1.3518 at 16°. Lift is still increasing at that point. The subsequent export also ends at 16°, and the [solver log screenshot](figures/6ms_llt_convergence_log.png) shows 20° through 22° hitting the iteration limit. The screenshot does not establish the first failed angle or the polar coverage at 16°. The finite-wing lift peak and the 6 m/s stall target remain unresolved.

## Decision

Carry the NACA 4412 baseline into the [wing-and-tail analysis](../../04_Stability_Control/Wing_Tail_Setup.md). This keeps the wing geometry fixed while checking how tail load and CG affect trim. If trim or efficiency favors the NACA 2412, rerun it on the same mesh and compare at matched lift with the same tail and CG settings.
