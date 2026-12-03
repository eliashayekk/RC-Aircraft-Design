# V2 Longitudinal Trim and Static Stability Record

**Status:** preliminary XFLR5 VLM2 results. Not flight validated.

## Scope

This record archives the wing plus horizontal-tail longitudinal study at 6 m/s and 8 m/s, the hinged elevator geometry, and a local static-margin estimate. The vertical fin, fuselage, propulsion slipstream, structural flexibility, and flight-test effects are not included in this model stage.

## Configuration used

| Item | Value | Status |
|---|---:|---|
| Design mass | 0.630 kg | V2 design mass, user-confirmed in analysis inputs |
| Wing | NACA 4412 | Current V2 candidate |
| Wing span | 1.550 m | Baseline geometry |
| Wing chord / MAC | 0.238 m | Rectangular wing |
| Wing area | 0.3689 m^2 | Baseline geometry |
| Horizontal tail | NACA 0010 | Modeled |
| Horizontal-tail span | 0.567 m | Modeled |
| Horizontal-tail chord | 0.142 m | Modeled |
| Horizontal-tail x-position | 0.600 m aft of wing LE | Plane Editor setting |
| Horizontal-tail incidence | -1.28 deg | Plane Editor setting |
| CG x-reference | 0.0833 m aft of wing LE | User confirmed F6 inertia input |
| CG z | 0 m | Preliminary assumption |
| Elevator hinge | 70% chord, 50% thickness | XFLR5 flap geometry |
| Elevator span | 0.482 m | Preliminary design choice |
| Elevator chord | about 0.043 m | Preliminary design choice |

The XFLR5 analysis used Type 1 fixed-speed, VLM2 ring-vortex analysis, with viscous effects disabled for these trim and stability comparisons. The analysis moment reference was set using the manually entered CG coordinates above. The user confirmed the F6 inputs were correct. The available screenshot of the separate Plane Inertia calculator shows zero values and is **not** evidence of the F6 analysis inputs.

## Required lift coefficients

Using `CL = 2 m g / (rho V^2 S)`, with `m=0.630 kg`, `g=9.81 m/s^2`, `rho=1.225 kg/m^3`, and `S=0.3689 m^2`:

- 6 m/s: `CL_required = 0.759788`
- 8 m/s: `CL_required = 0.427381`

## 6 m/s elevator trials

The CSV files do not embed the elevator flap angle. The table below reports the actual interpolation from each raw export at the required lift. File suffixes are retained to preserve traceability. The conversation identifies a selected nominal elevator setting of -2.4 deg, but the exact CSV-to-deflection mapping is not fully reconciled: export `(7)` was explicitly identified as -2.4 deg and gives a different moment from export `(5)/(8)`, while `(5)` and `(8)` are byte-identical. The available flap-dialog screenshot shows -2.45 deg, not -2.4 deg, and is not directly tied to a particular CSV. Do not treat the control-deflection mapping as fully verified until the exact run screenshot is paired with its export.

| Source export | alpha at required CL (deg) | Cm at required CL | CDi |
|---|---:|---:|---:|
| `Wing + Tail @ 6m_s(1).csv` | 5.8070 | -0.042172 | 0.029237 |
| `Wing + Tail @ 6m_s(2).csv` | 5.8434 | -0.036162 | 0.028844 |
| `Wing + Tail @ 6m_s(3).csv` | 5.8022 | -0.042982 | 0.029307 |
| `Wing + Tail @ 6m_s(4).csv` | 6.0037 | -0.006809 | 0.028508 |
| `Wing + Tail @ 6m_s(5).csv` | 6.0470 | +0.000805 | 0.028566 |
| `Wing + Tail @ 6m_s(6).csv` | 6.0525 | +0.001753 | 0.028573 |
| `Wing + Tail @ 6m_s(7).csv` | 6.0579 | +0.002703 | 0.028579 |
| `Wing + Tail @ 6m_s(8).csv` | 6.0470 | +0.000805 | 0.028566 |
| `Wing + Tail @ 6m_s.csv` | 5.8022 | -0.042982 | 0.029307 |

The lowest absolute moment among the supplied 6 m/s exports is from `Wing + Tail @ 6m_s(5).csv` and its byte-identical copy `(8)`: `Cm = +0.000805` at `CL = 0.759788`. The export's flap deflection is not recorded in the CSV. A separate user-identified -2.4 deg export `(7)` gives `Cm = +0.002703`. This discrepancy is explicitly left open rather than silently assigning a deflection to the better-matching export.

**Working design choice from the conversation:** retain -2.4 deg trailing-edge-up as the nominal 6 m/s elevator setting for the next design stage, but keep the result provisional until the matching screenshot/export pair is confirmed. XFLR5 flap convention in the dialog states positive is down, so negative is trailing-edge up.

## 8 m/s trim

The user confirmed the `Wing + Tail @ 8m_s(1).csv` export was run with the hinged elevator at 0 deg. At the required lift:

- `alpha = 1.8610 deg`
- `CL = 0.427381`
- `Cm = -0.001388`
- `CDi = 0.009004`

This is close to pitch trim, but not exactly zero moment. The earlier `Wing + Tail @ 8m_s.csv` export was associated in the conversation with the -2.4 deg elevator trial and gives a much larger positive moment at the required lift. The CSV itself does not encode the flap angle, so the chat confirmation is the source for that mapping.

## Static stability calculation at 8 m/s

The static-margin estimate uses the neutral-elevator 8 m/s dataset and a linear least-squares fit over `alpha = 0.5 to 2.5 deg`:

- `dCL/dalpha = 0.08549220 per degree`
- `dCm/dalpha = -0.01108920 per degree`
- `SM = -(dCm/dalpha)/(dCL/dalpha) = 12.971% MAC`

With `CG = 0.0833 m` aft of wing LE and `MAC = 0.238 m`:

- Neutral point aft of wing LE: `0.11417 m`
- Neutral point aft of firewall (wing LE at 0.220 m): `0.33417 m`
- Neutral-point location: `47.97% MAC` aft of wing LE

The negative `dCm/dalpha` is consistent with positive longitudinal static stability in this wing-plus-horizontal-tail model around the selected operating range. This result depends on the CG reference being correctly entered and on the modeled configuration. It is not a full-aircraft stability certification.

## Assumptions and limitations

1. CG z-coordinate is set to 0 m as a preliminary assumption.
2. The moment reference is assumed to be the manually entered CG at x=0.0833 m from wing LE; the user confirmed the F6 inputs.
3. The model excludes fuselage and vertical tail. No propulsion slipstream is modeled.
4. VLM2 with viscous unchecked reports inviscid/induced drag only. Do not interpret its `CD` as total aircraft drag.
5. The 6 m/s export-to-elevator-angle mapping has a documented discrepancy. Retain raw files and screenshots; do not delete intermediate trials.
6. The elevator geometry is a preliminary model: 482 mm movable span, approximately 43 mm chord, 70% chord hinge, 50% thickness hinge height.
7. These are numerical predictions. Flight testing and control-system validation remain necessary.

## Files

- `6m_s/raw_data/`: all supplied 6 m/s trial exports, kept with original filenames.
- `8m_s/raw_data/`: both supplied 8 m/s exports.
- `Static_Stability/raw_data/`: 8 m/s neutral-elevator export used for slope fit.
- `Control_Surface_Geometry/Elevator/screenshots/`: plane setup, section table, and flap-dialog evidence.
- `figures/`: comparison plots generated from the raw CSVs.
