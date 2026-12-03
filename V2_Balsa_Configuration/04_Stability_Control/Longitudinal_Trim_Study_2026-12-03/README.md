# V2 Stability and Control: Longitudinal Study

This folder contains the current preliminary wing-plus-horizontal-tail trim and static-stability study.

## Start here

- [Longitudinal Trim and Static Stability Report](Longitudinal_Trim_and_Static_Stability_Report.md)
- [6 m/s raw exports and comparison](Longitudinal_Trim/6m_s/)
- [8 m/s raw exports and comparison](Longitudinal_Trim/8m_s/)
- [Static stability fit](Static_Stability/)
- [Elevator geometry and screenshots](Control_Surface_Geometry/Elevator/)
- [Trim residual comparison](Trim_residual_comparison.png)

## Current conclusions

- Preliminary horizontal-tail incidence: -1.28 deg.
- 8 m/s neutral-elevator case is close to trim at the 630 g required lift.
- Linear-fit static margin from the 8 m/s neutral-elevator dataset: approximately 12.97% MAC.
- The 6 m/s elevator setting is provisionally -2.4 deg trailing-edge-up, but the raw-export mapping discrepancy is documented in the report and must be reconciled before finalizing the control schedule.

All results are XFLR5 VLM2 predictions, not flight-validated values. The current model excludes the fuselage and vertical tail.
