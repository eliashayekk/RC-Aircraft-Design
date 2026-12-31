# RC Aircraft Design

**V3 · A 1.2 m high-wing RC aircraft built around the electronics and propulsion system from V2.**

[Design overview](V3/README.md) · [SolidWorks assembly](V3/02_SolidWorks/README.md) · [Build manual](V3/05_Manufacturing/Assembly_Manual/R7_Manual.pdf) · [Download V3 ZIP](https://github.com/eliashayekk/RC-Aircraft-Design/raw/refs/heads/main/V3/RC_Aircraft_V3.zip)

| R7 M4 · Aircraft assembly | Airframe · Internal structure |
|:---:|:---:|
| [![SolidWorks view of the M4 aircraft with a rectangular wing and orange ailerons](V3/02_SolidWorks/R7_M4.png)](V3/02_SolidWorks/R7_M4.png) | [![Uncovered airframe showing ribs, spars, fuselage and landing gear](V3/05_Manufacturing/Assembly_Manual/SolidWorks/V14.png)](V3/05_Manufacturing/Assembly_Manual/SolidWorks/V14.png) |

V3 scales down the V2 airframe while retaining its equipment. The rectangular wing has zero dihedral, so both panels can be assembled on a flat board. A conventional tail and wheeled landing gear complete the layout for operation on asphalt.

| Span | Chord | Wing area | Balsa stock | Target mass | Estimated mass |
|---:|---:|---:|---:|---:|---:|
| 1,200 mm | 240 mm | 0.288 m² | 2 mm | 614 g | 612.72 g |

> **Bench prototype.** The [mass budget](V3/08_Weight_Budget/Mass_CG.csv) leaves just **1.28 g** in reserve. Actual mass, balance, hardware fit and joint strength remain unverified. Structural bonding and flight release are on hold.

## Engineering studies

The screenshots below follow the design from airfoil selection to structural checks and flight simulation. Each caption identifies the configuration studied. Select an image to inspect the original capture.

### Aerodynamics · XFLR5

| Early V3 · Airfoil comparison | R7 · Flat-wing sideslip sweep |
|:---:|:---:|
| [![XFLR5 section polar curves for the early airfoil comparison](V3/10_Engineering_Evidence/XFLR5/Early_V3/V3_2D.jpg)](V3/10_Engineering_Evidence/XFLR5/Early_V3/V3_2D.jpg) | [![XFLR5 R7 aircraft model with sideslip operating points](V3/10_Engineering_Evidence/XFLR5/R7/Flat7.jpg)](V3/10_Engineering_Evidence/XFLR5/R7/Flat7.jpg) |

The first study compared two-dimensional airfoil polars. The R7 study then swept sideslip from −5° to +5° at 8 m/s and 4° angle of attack. At zero sideslip the model returned **C<sub>L</sub> = 0.524** and **C<sub>m</sub> = −0.0155**. The nonzero pitching moment means this point alone does not establish trim.

[Aircraft study](V3/03_Aerodynamics_Stability/README.md) · [Sweep data](V3/03_Aerodynamics_Stability/Beta.csv) · [XFLR5 project](V3/03_Aerodynamics_Stability/R7.xfl)

### Structures · SolidWorks Simulation

| R7 · Isolated spar stress | R7 · Full-airframe 6g load setup |
|:---:|:---:|
| [![Stress contour along the isolated wing spar with its root fixed](V3/10_Engineering_Evidence/SolidWorks/R7/Stress7.jpg)](V3/10_Engineering_Evidence/SolidWorks/R7/Stress7.jpg) | [![Applied force arrows on the wing and tail of the reinforced R7 assembly](V3/10_Engineering_Evidence/SolidWorks/R7/R7Load6.jpg)](V3/10_Engineering_Evidence/SolidWorks/R7/R7Load6.jpg) |

The spar study used a fixed root and a uniform material model. The full-airframe study added the wing and tail loads at a 614 g reference mass. Its [initial solve stopped](V3/10_Engineering_Evidence/SolidWorks/R7/Failed6.jpg) after a bonding error and a singular matrix. **The full assembly has no verified 6g safety factor.**

[Mechanical fit and structural checks](V3/04_Structures/README.md) · [Joint test records](V3/07_Testing_QC/Joint_tests.csv)

### Flight dynamics · MATLAB

| R5 · Six-degree-of-freedom simulation | R5 · Spiral stability and control response |
|:---:|:---:|
| [![Simulated height, speed, pitch, gust response and landing loads through a nominal flight](V3/10_Engineering_Evidence/MATLAB/R5/R5Nominal.jpg)](V3/10_Engineering_Evidence/MATLAB/R5/R5Nominal.jpg) | [![MATLAB plots comparing free bank response with simulated feedback gains](V3/10_Engineering_Evidence/MATLAB/R5/R5Stability.jpg)](V3/10_Engineering_Evidence/MATLAB/R5/R5Stability.jpg) |

The R5 simulator followed takeoff, climb, cruise and landing with assumed propulsion performance. In the stability study, a **2° initial bank** grew with the controls fixed. The feedback cases show how the simulated response changed. The gains remain unverified on the aircraft.

[Bank-response code](V3/03_Aerodynamics_Stability/Freeze/Bank7.m) · [R7 time histories](V3/03_Aerodynamics_Stability/Freeze/Trace.csv) · [All 30 engineering screenshots](V3/10_Engineering_Evidence/README.md)

## From CAD to balsa

**R7** identifies the flat-wing design, **M4** the mechanical installation and **C8** the current hand-cutting layout.

C8 places **176 whole blanks** on seven 1,000 × 100 mm sheets and one 600 × 300 mm sheet. The 599.92 mm strips run along the longer stock so each end retains its 0.40 mm trimming allowance. A separate offcut sheet covers six installation blanks and six trial pieces.

| Stage | Workshop files |
|---|---|
| Review dimensions and materials | [Pre-build review](V3/01_Design_Specifications/Prebuild.md) · [Body drawings](V3/01_Design_Specifications/Body_drawings.pdf) · [STEP model](V3/02_SolidWorks/R7_M4.step) |
| Check print scale and blade clearance | [C8 printing guide](V3/05_Manufacturing/Cutting_Templates/README.md) · [Blade test](V3/05_Manufacturing/Cutting_Templates/Blade_test.pdf) · [Sheet plan](V3/05_Manufacturing/Cutting_Templates/Start.pdf) |
| Dry-fit the airframe | [Exploded views](V3/05_Manufacturing/Assembly_Manual/M4_Exploded.pdf) · [Assembly jigs](V3/05_Manufacturing/Assembly_Jigs/Jigs_whole.pdf) · [30-step checklist](V3/05_Manufacturing/Assembly_Manual/Build_sequence.pdf) |
| Check installation and mass | [V2 equipment and linkages](V3/06_Electronics/README.md) · [Weight and balance workbook](V3/08_Weight_Budget/Weight_tracker.xlsx) |
| Record inspections | [Quality-control records](V3/07_Testing_QC/README.md) · [Ground and flight test plan](V3/07_Testing_QC/Ground_and_flight.pdf) |

## Project history

[V1 · Preliminary design](V1_Archive/README.md) · [V2 · Equipment baseline](V2_Active/README.md) · [V3 · Current prototype](V3/README.md) · [Shared airfoils and references](Shared_Resources/README.md)

