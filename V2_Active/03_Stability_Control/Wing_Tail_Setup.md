# Initial Wing-and-Tail Setup

Duplicate the isolated-wing plane in XFLR5 and name the copy `V2 NACA 4412 Wing + Tail`. This preserves the wing-only runs as a comparison case. Start with the main wing and horizontal tail for longitudinal trim. The [horizontal-tail XML](models/V2_NACA0010_Horizontal_Tail.xml) can be imported in the elevator editor after loading the NACA 0010 foil. Set the tail position and tilt in the Plane Editor. Add the NACA 0010 fin once its mounting station and height are available from the layout.

| Input | First model |
| --- | --- |
| Main wing | NACA 4412, existing mesh and 0° model incidence |
| Horizontal tail | NACA 0010, rectangular, 567 mm full span and 142 mm chord |
| Horizontal tail wing-editor rows | y = 0 and 283.5 mm, chord = 142 mm on both, symmetric, zero offset, twist and dihedral |
| Tail root leading edge | 600 mm aft of the wing leading edge |
| Tail height | Enter the CAD height relative to the wing root. If unavailable, document z = 0 as a temporary coplanar case |
| Tail incidence | −1.5° in the Plane Editor elevator tilt field, as a V1 starting assumption |
| Design mass | 0.630 kg |
| CG x coordinate | 83.3 mm aft of the wing leading edge, equivalent to 303.3 mm aft of the firewall |
| CG z coordinate | Enter the known vertical position. Use z = 0 only as an explicit preliminary assumption |
| Elevator | Fixed at neutral for the first run |

The aircraft handoff uses the firewall datum. The isolated-wing model uses the wing leading edge as its x origin. The tail position is therefore 820 − 220 = 600 mm and the CG is 303.3 − 220 = 83.3 mm in the new model. Enter coordinates in the units shown by XFLR5. Set incidence through the elevator tilt field so it applies across the entire tail.

## First trim pass

1. Define a Type 1, 8 m/s, inviscid VLM2 analysis. Use the wing reference area and the CG above as the moment reference. In the Inertia tab, enter the reference explicitly if the model inertia still has a zero CG.
2. Start with −4° to 8° at 0.5° increments. Export the CSV. Read C_m at the lift-balanced condition, C_L ≈ 0.427. Also find the C_m = 0 crossing if present and record its C_L. Level trim at 8 m/s requires both conditions at the same point.
3. If the two points are separated, compare elevator incidence cases with the same CG, geometry and solver settings. An incidence change shifts trim and changes tail load. A CG change also changes longitudinal stability, so keep the first comparison at 35% MAC.
4. Read dC_m/dα over the linear range around the operating point and use the matching dC_L/dα to estimate static margin as −(dC_m/dα)/(dC_L/dα). Use a consistent wing chord reference. Recheck at 6 m/s and with a viscous polar set before accepting the CG target. The tail's nominal chord Reynolds numbers are about 58,000 at 6 m/s and 77,000 at 8 m/s for the handoff air properties, so it needs its own low-Re polars.

This is a preliminary lifting-surface setup. The tail mounting heights, trim, static margin, control authority and effect of the fuselage remain to be verified.
