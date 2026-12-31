# R7 technical files

[Current M4 SolidWorks assembly](Freeze/R7_Balsa/Mechanical_M4/CAD/R7_M4.SLDASM) · [STEP](Freeze/R7_Balsa/Mechanical_M4/CAD/R7_M4.step) · [M4 report](../03_Engineering/README.md)

Keep the assembly and its eight MI04 parts together. Their original folder path is preserved for SolidWorks. The earlier R7 flight study is supporting evidence only. Its mass and control assumptions predate the M4 installation.

- [XFLR5 project](R7.xfl), [sideslip data](Beta.csv), [mode results](Modes.csv) and [plot](Check.png).
- [Study.m](Study.m) uses this folder as its working directory. It writes Beta, Modes, Removed, Mass, Root and Check. [Run record](Run.txt).
- [Bank7.m](Freeze/Bank7.m) uses Freeze as its working directory and calls [flatRhs.m](Freeze/flatRhs.m). See [bank cases](Freeze/Bank.csv) and [time histories](Freeze/Trace.csv).
- [Reinforced mass baseline](Freeze/ReinforcedBudget.csv) and [propeller clearance reference](Freeze/PropGap.csv) are historical. Use [M4 mass and CG](../04_Records/Mass_CG.csv) for the current estimate.

Run scripts from a copy to preserve recorded outputs. The [input folder](../11_Revision_E/README.md) is required.
