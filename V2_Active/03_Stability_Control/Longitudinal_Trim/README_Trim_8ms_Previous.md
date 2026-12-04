# Wing-and-tail trim at 8 m/s

## Setup

The [first trim setup](../Wing_Tail_Setup.md) uses the NACA 4412 wing, NACA 0010 horizontal tail, 0.3689 m² wing reference area and inviscid VLM2 in XFLR5 v6.62. The design mass is 0.630 kg. At 8 m/s and 1.225 kg/m³, the required level-flight lift coefficient is C_L = 0.4273806 from 2mg/(ρV²S).

The planned pitching-moment reference is 83.3 mm aft of the wing leading edge, or 35% MAC. The exports do not independently confirm the exact CG coordinates, tail height or all geometry settings. The verification polar's automatic name gives rounded mass and x-coordinate labels. Check the actual Inertia tab and side view when saving the model.

## Comparison

Values are linearly interpolated between the adjacent saved points. The baseline incidence is assigned from the run setup. The subsequent plane names identify the two trial incidences.

| Tail incidence and export | Angle at required lift | C_m at required lift | Angle at C_m = 0 | C_L at C_m = 0 |
| --- | ---: | ---: | ---: | ---: |
| [−1.50° baseline](data/tail_minus_1p50_deg.csv) | 1.907° | +0.006216 | 2.488° | 0.47677 |
| [−1.25° trial](data/tail_minus_1p25_deg.csv) | 1.864° | −0.000924 | 1.777° | 0.41996 |
| [−1.28° verification](data/tail_minus_1p28_deg.csv) | 1.869° | −0.000073 | 1.863° | 0.42680 |

![Pitching moment against lift for the three tail incidences](figures/trim_comparison.png)

## Decision and checks

Use **−1.28°** as the preliminary 8 m/s setting for the modeled wing and horizontal tail. The zero-moment lift is about 0.14% below the target. The local static-margin estimate from −ΔC_m/ΔC_L is 12.47% MAC. If the CG reference is 35% MAC, the neutral point is approximately 47.47% MAC. A change to the CG affects pitch balance and static margin, so hold it fixed when testing incidence changes.

Save the XFLR5 project and confirm the exact CG and tail height from the setup. Add the model side view when available. The next comparison is the same configuration at 6 m/s with C_L ≈ 0.760 as the level-flight target. Tail profile drag, fuselage and thrust-line effects remain outside the present model.
