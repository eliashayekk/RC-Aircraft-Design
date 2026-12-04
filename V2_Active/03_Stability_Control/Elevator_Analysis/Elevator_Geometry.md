# Elevator Geometry Record

## Current modeled geometry

| Parameter | Value | Basis |
|---|---:|---|
| Horizontal-tail airfoil | NACA 0010 | Design selection |
| Horizontal-tail span | 567 mm | V2 baseline |
| Horizontal-tail chord | 142 mm | V2 baseline |
| Elevator chord | about 43 mm | 30% of 142 mm, rounded |
| Elevator span | 482 mm | Preliminary design choice |
| Half-span of elevator | 241 mm | Centered symmetric assumption |
| Fixed tail tip per side | 42.5 mm | (567 - 482)/2 |
| Hinge x | 70% chord | Preliminary design choice |
| Hinge y | 50% thickness | Preliminary design choice |

## XFLR5 section arrangement

| Section | y (m) | Chord (m) | Foil |
|---|---:|---:|---|
| 1 | 0.0000 | 0.142 | NACA0010_Elevator_Hinge_0deg |
| 2 | 0.2410 | 0.142 | NACA0010_Elevator_Hinge_0deg |
| 3 | 0.2410 | 0.142 | NACA 0010 |
| 4 | 0.2835 | 0.142 | NACA 0010 |

The paired sections at y=0.241 m define the inboard-to-outboard boundary of the flap region in the current XFLR5 construction. Verify flap recognition in a nonzero-deflection analysis before treating this as final control-surface implementation.

## Deflection convention

The XFLR5 flap dialog states `+ is down`. Therefore negative flap angle corresponds to trailing-edge-up elevator. A screenshot in this archive shows a -2.45 deg trial with TE flap enabled, hinge x=70% chord, and hinge y=50% thickness. This screenshot is not evidence that a particular CSV was generated at -2.45 deg.

## Design status

The 43 mm chord is derived from an approximately 30% tail-chord ratio. The 482 mm span is a preliminary choice, not yet optimized by control-effectiveness analysis. The 2D hinged foil and 3D spanwise flap-break model have been created. Further verification of control-surface effectiveness and export-to-deflection traceability is required.
