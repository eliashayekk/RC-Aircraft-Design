# Preliminary Longitudinal Static Stability

## Dataset and method

Dataset: `raw_data/T1-8_0 m_s-VLM2-0_6kg-x0_1m-Inviscid(1).csv`. This is the 8 m/s neutral-elevator wing-plus-horizontal-tail VLM2 dataset. Fit range: 0.5 to 2.5 degrees angle of attack, inclusive, using ordinary least-squares linear regression.

## Slopes

- `dCL/dalpha = 0.08549220 per degree`
- `dCm/dalpha = -0.01108920 per degree`

## Static margin

For a pitching-moment coefficient referenced to the CG:

`SM = -(dCm/dalpha)/(dCL/dalpha)`

`SM = 0.12971008 = 12.971% MAC`

## Neutral point

- CG: 0.0833 m aft of wing leading edge (user-confirmed analysis input)
- MAC: 0.238 m
- Neutral point: `0.11417 m` aft of wing leading edge
- Neutral point: `0.33417 m` aft of firewall, using wing LE station x=0.220 m
- Neutral point: `47.97% MAC` aft of wing LE

## Interpretation

The negative `dCm/dalpha` indicates a restoring pitching-moment trend around the fitted range. The positive static margin indicates the neutral point lies aft of the CG. This is a preliminary result for the wing-plus-horizontal-tail model only. It excludes the fuselage, vertical tail, propulsion effects, and any structural flexibility. The conclusion is conditional on the entered CG reference being correct.
