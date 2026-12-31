# R7 technical files

[Current M4 SolidWorks assembly](../02_SolidWorks/R7_M4.SLDASM) · [STEP](../02_SolidWorks/R7_M4.step) · [M4 report](../04_Structures/README.md)

Keep the assembly and its eight MI04 parts together. Open R7_M4.SLDASM from 02_SolidWorks. The earlier R7 flight study is supporting evidence only. Its mass and control assumptions predate the M4 installation.

- [XFLR5 project](R7.xfl), [sideslip data](Beta.csv), [mode results](Modes.csv) and [plot](Check.png).
- [Study.m](Study.m) uses this folder as its working directory. It writes Beta, Modes, Removed, Mass, Root and Check. [Run record](Run.txt).
- [Bank7.m](Freeze/Bank7.m) uses Freeze as its working directory and calls [flatRhs.m](Freeze/flatRhs.m). See [bank cases](Freeze/Bank.csv) and [time histories](Freeze/Trace.csv).
- [Reinforced mass baseline](Freeze/ReinforcedBudget.csv) and [propeller clearance reference](Freeze/PropGap.csv) are historical. Use [M4 mass and CG](../08_Weight_Budget/Mass_CG.csv) for the current estimate.

Run scripts from a copy to preserve recorded outputs. The [input folder](../09_Archive/11_Revision_E/README.md) is required.

## Archived application screenshots

[Evidence index](../10_Engineering_Evidence/README.md) · Select a screenshot for the original image. Each caption identifies the study revision.

### Airfoil polar families · Early_V3

The XFLR5 graphs compare two-dimensional section polars. Use these to trace airfoil selection, not to read complete aircraft drag.

[![Airfoil polar families](../10_Engineering_Evidence/XFLR5/Early_V3/V3_2D.jpg)](../10_Engineering_Evidence/XFLR5/Early_V3/V3_2D.jpg)

### Mass and balance inputs · R4

The R4 analysis used a 620 g aircraft. Its CG datum and mass belong to that specific polar.

[![Mass and balance inputs](../10_Engineering_Evidence/XFLR5/R4/R4CG.jpg)](../10_Engineering_Evidence/XFLR5/R4/R4CG.jpg)

### Viscous VLM2 settings · R4

The analysis window records the selected vortex lattice method and viscous option for the R4 wing.

[![Viscous VLM2 settings](../10_Engineering_Evidence/XFLR5/R4/R4VLM.jpg)](../10_Engineering_Evidence/XFLR5/R4/R4VLM.jpg)

### Spiral response with fixed controls · R5

In the upper-right plot, the blue trace grows from a 2° initial bank. The other curves show simulated feedback cases. These gains were studied on R5 and have no approval for the V2 radio hardware.

[![Spiral response with fixed controls](../10_Engineering_Evidence/MATLAB/R5/R5Stability.jpg)](../10_Engineering_Evidence/MATLAB/R5/R5Stability.jpg)

### Flat-wing sideslip sweep · R7

The R7 study used the Type 5 polar at 4° angle of attack and 8 m/s. The project retained earlier R6 polars. Use Beta.csv for the R7 sweep and keep the earlier aircraft assumptions separate from M4.

[![Flat-wing sideslip sweep](../10_Engineering_Evidence/XFLR5/R7/Flat7.jpg)](../10_Engineering_Evidence/XFLR5/R7/Flat7.jpg)
