# R7 M4   /   Mechanical fit

**Bench prototype.** Retain the V2 equipment. The 614 g target remains unverified. No new strength analysis or flight clearance.

[Native assembly](../02_SolidWorks/R7_M4.SLDASM) · [STEP](../02_SolidWorks/R7_M4.step) · [SolidWorks image](../02_SolidWorks/R7_M4.png) · [Installation, manual pages 63–80](../05_Manufacturing/Assembly_Manual/R7_Manual.pdf) · [Body register](../01_Design_Specifications/Body_drawings.pdf) · [Index](../01_Design_Specifications/Drawing_index.csv)

## M4 audit

1. [Service probes](Checks/Access.csv) show the hatch assembly and wiring cross the battery envelope. Center the pack at X116.50. Lift the hatch with its ESC cradle. Disconnect and clear the flexible loom. See manual page 77. Probes include the moving parts themselves. Exclude the pack, canopy and removable electronics when checking fixed obstructions. Dry-fit the harness, latch, ESC restraints, captive nuts and pack strap. These are not fully modeled.
2. [Initial collision](Checks/BeforeOffset.csv) at −12.49° was corrected with a 1.40 mm offset above the pin. [Final SolidWorks sweep](Checks/Sweep.csv) checks 320 rigid body placements. [Simultaneous tail movement](../06_Electronics/Combined_tail.csv) uses 169 pairs of servo angles at 5° intervals. Rod gap is the shortest distance between finite centerline segments less the two radii. Wood separation uses the elevator rotation envelope below the rudder. The two ailerons occupy separate span ranges. Detailed fittings, elastic motion and simultaneous powered loads remain unverified.
3. [Budget](../08_Weight_Budget/Mass_CG.csv) gives 612.72 g at X255.53 under the assumed material densities and eight 1 g end fittings. The original control allowances give 618.27 g after the geometry updates. The [sensitivity cases](../08_Weight_Budget/Sensitivity.csv) are separate changes. The 1.28 g nominal reserve permits only 0.16 g extra per fitting if everything else matches. Weigh V2 equipment with the actual leads. Confirm gyro installation and do not count the same fasteners or wire twice. Verify the 614 g target and actual balance before closing the aircraft.
4. [Tolerance analysis](../01_Design_Specifications/Tolerances.csv) subtracts assumed worst-case errors additively. Hand positioning by eye can consume both tail margins. Fit each guide using a straight mandrel. Match-drill the bolt stacks. Use the two ESC supports on sheet 7 of the templates. Fit the hatch to measured width. No changes to the rear spars.

## Retained interfaces

- A fresh 3 × 66 × 50 rear former has one Ø32 opening centered 36 mm from the bottom and 25 from either side. The circle moved up 3 mm. No notch. Enlarging an old opening would give a different shape.
- The assumed rudder output axis now sits at X409, Z13. The pin is at 409, −33, 5. Check the offset on the real servo. Align the Ø6/5 sleeve to the rod and transfer the angled roof exit using a mandrel. Use the three Ø5.4/4.4 sleeves for the elevator only.
- Read the [pin schedule](../06_Electronics/Linkage_measurements.csv) as nominal geometry. Measure the two actual end allowances before cutting each rod. Confirm locking, thread engagement, backing, shaft reach and freedom at combined extremes. The neutral assembly uses fixed references, without moving mates or detailed clevis hardware.
- [13 hinge tabs](../06_Electronics/Hinges.csv) include six folded aileron tabs captured in the loose closeouts. Never slit the rear spar. Both full 4 × 9 × 599.92 mm spar bodies match R7C dimensions and volume. See the [comparison](Spar_check.csv). Test the fold, bond, pullout and cycles on scrap first. This checks geometry only.
- Open the [offline rod calculator](../06_Electronics/Rod_lengths.html) and measure each real end at its installed depth. Nominal centers are not cut lengths. See manual pages 75 and 76.
- Print [fit checks](../05_Manufacturing/Assembly_Jigs/Fit_templates.pdf) at actual size. Sheets 1, 5 and 7 are A4 landscape, sheets 2–4 and 6 A2 landscape. Verify both 100 mm rulers within 0.2 mm. Use these for M4 interfaces instead of earlier projections. Orange crosses locate reference points only. The original stock maps exclude extra guides, supports and bridges.

## Evidence and limits

[SolidWorks neutral check](Checks/Final.log) covers 315 bodies and 546 candidate pairs with zero reported overlaps. [Motion data](../06_Electronics/Motion_screen.csv) covers four constant-length runs with 241 samples each over ±30° servo rotation. The check uses ideal pivots, sleeve ends, passage projections and leading-edge gaps. It excludes rod flex, tolerances in actual fittings, elastic hinge motion and a complete moving collision check.

| Run | Surface angle range, degrees | Minimum guide margin, mm | Minimum former margin, mm |
|---|---:|---:|---:|
| Elevator | −12.49 to 12.49 | 0.453 | 3.939 |
| Rudder | −12.69 to 12.99 | 0.406 | 2.138 |

The previous rudder guide contact is absent in the model. The elevator has 0.253 mm left after the stated center and radial allowances. Check real full travel without a propeller. These angles do not prescribe radio endpoints. Record physical results in the [inspection log](../07_Testing_QC/Inspection_log.csv) before closing or covering the airframe.

[Local prices](../01_Design_Specifications/Lebanon.pdf) · [Editable list](../01_Design_Specifications/Shopping.csv). Only numeric lines enter the subtotal. Quote and reuse items have no assigned cost.


[Body dimensions](Checks/M4_Dimensions.csv) · [Neutral intersections](Checks/M4_Intersections.csv) · [Rebuild record](Checks/Offset.log) · [Project index](../README.md)
