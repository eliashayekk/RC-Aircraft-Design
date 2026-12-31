# R7 M4 · Ground and flight testing

**HOLD.** No physical tests have been signed off. Use [the test card](../04_Records/Test_card.csv), [inspection log](../04_Records/Inspection_log.csv), [limits record](../04_Records/Limits.csv) and [bench log](../04_Records/Bench.csv).

## G0 · Release review

### Before building or operating

Confirm the current Lebanese requirements for this aircraft, operator, date and site directly with the responsible authorities. Obtain applicable manufacturing and operating permissions. Record the reference and validity. Site permission alone does not establish airspace clearance.

### Before flight

The wing root, web scarf, wing retention, landing gear and control joints have no final physical acceptance here. Obtain competent review of each load path and documented evidence for this build. Do not improvise an overload demonstration. The digital clearance audit does not prove load capacity.

### Release rule

Start every row OPEN. A missing limit, missing approval, unresolved defect or change to the tested configuration is a hold. Record the evidence, responsible person and date. Repeat the affected checks after any change. Do not proceed to powered tests on an incomplete structure.

## G1 · Configuration and balance

### Identify this airframe

Record airframe ID, pack ID, propeller, motor, ESC, receiver, gyro mode, transmitter model memory, firmware and control hardware. Compare to the actual V2 labels. Photograph the assembled wing pickups and mark fastener positions. Inspect the complete aircraft for loose items.

### Measure ready-to-fly mass

Use a checked scale with the intended pack, closures and hardware installed and power disconnected. Record actual mass. Compare with the 614 g target. Investigate any excess before release. The 612.72 g estimate leaves only 1.28 g margin. Never thin a spar to meet a scale reading.

### Measure balance

Level the aircraft consistently. Measure X from the same datum on both sides. With the wing leading edge at X190, percent chord is 100 × (measured X − 190) / 240. Check lateral balance too. X255.53 is an estimate only. Require a reviewed CG interval for the as-built aircraft before accepting a reading.

## G2 · Mechanical checks

### Inspect the primary structure

Use Inspection_log.csv. Confirm full adhesive cure, matching incidence, root fit and no cracked ribs, loose doublers, crushed supports or open scarfs. Check both rear spars remain uncut. Look for movement around the wing bolts and for witness marks shifting. Record the measured twist.

### Inspect the running gear

Check the four main gear fasteners, keeper seating, wheel collars, tail pin stops and fork spacing. Roll unpowered on clean flat pavement. Inspect tracking and wheel freedom. Verify propeller clearance with a disconnected pack through the reviewed gear travel and tail-up attitude.

### Inspect the controls

With the propeller off, disconnect one linkage at a time and feel for tight spots. Inspect the tab folds, hinge lines, backing and locks. Reconnect and check return to neutral. Reject any progressive play, delamination, binding or horn movement. Verify the elevator offset clears the saddle.

## G3 · Radio and control authority

### Propeller removed

Secure the aircraft. Follow the transmitter, receiver and ESC manuals for power sequence. Check model memory, throttle inhibit, arming and disarming. Keep others outside the test area. Test loss of signal using the radio manufacturer’s procedure. Verify motor shutdown and safe recovery without an unexpected restart.

### Check direction from behind

Right roll raises the right aileron and lowers the left. Up elevator command raises the elevator trailing edge. Right rudder moves the trailing edge right. Verify any active stabilization opposes an imposed disturbance as specified for the selected mode. Stop for reversed or unverified correction.

### Measure displacement

Mark one repeatable trailing-edge point on each surface. Record neutral and both throws in mm. Repeat combined elevator and rudder extremes with opposite ailerons. Inspect the guide tubes, control wires and horn sweep with hatch fitted. The ±30° servo simulation is not a radio setting. Use approved throws only.

## G4 · Range and electrical checks

### Radio installation

Inspect antenna integrity and orientation, routing away from power leads and connector locks. Check the pack restraint and ESC cooling path. Record the minimum BEC voltage while cycling all controls together. Compare with the actual receiver, gyro and servo requirements. Reject any reset, chatter, stall or heating.

### Range test

Use the radio maker’s specified test mode, distance and antenna positions with an assistant. Verify every control at different aircraft orientations. Record the required and achieved range. Conduct any powered range check separately using the approved restrained setup. Restore normal transmission mode.

### Reject and repeat

Stop for a dropout, delayed response, abnormal current, unexpected movement or inconsistent failsafe. Isolate power before approaching moving parts. Correct the cause and repeat the whole affected test. Never use a successful short-range check to override a range failure.

## G5 · Restrained propulsion test

### Set limits before power

Verify motor, battery, ESC, connectors and propeller compatibility from the exact product data. Enter permissible current, voltage, rpm, temperatures and test durations on the record first. Use the most restrictive applicable rating. Check motor rotation with the propeller removed. Do not use a damaged or swollen pack.

### Set up the stand

Use a purpose-built rated restraint, appropriate instruments and an experienced assistant. With power disconnected, check propeller type, balance, orientation, nut and clearance. Keep people and loose objects away from the propeller disc and its forward path. Do not hand-hold the airplane for the test.

### Run and inspect

Follow the approved staged run plan. Record loaded voltage, current, rpm, thrust if measured, BEC and temperatures in Bench.csv. Stop for vibration, restraint movement, overheating, voltage sag, radio loss or any limit breach. Disarm, disconnect when safe, let the system cool and inspect before repeating.

## G6 · Asphalt taxi trial

### Site and people

Use an authorized closed model runway with no pedestrians, vehicles or public-road traffic. Brief the pilot and observer on the stop call, boundaries, escape route and retrieval. Inspect the surface for debris. Verify the current weather, wind and local restrictions against documented limits.

### Low speed only

Complete an unpowered roll first. After all powered ground checks pass, start with brief walking-speed runs into wind. Test tracking both ways, throttle closure and available stopping distance. Keep enough clear pavement to stop. Do not perform high-speed hops or lift the tail as a taxi experiment.

### Abort

Close throttle for a ground loop tendency, wheel shimmy, nose-over tendency, tail-wheel migration, propeller risk, runaway acceleration or incursion. Disarm and isolate power before retrieval. Recheck axle retention, wing marks, gear plate and propeller. Investigate every strike before further running.

## F1 · First flight decision

### Independent go or hold

Require signed G0–G6, confirmed CG and control ranges, measured power margin, conservative timer with reserve and an approved wind envelope. Verify the field is clear and visual contact can be maintained. Choose an experienced RC test pilot and observer. Brief loss of power, landing direction and the abort point.

### Takeoff and initial circuit

After final control-direction and range confirmation, use the authorized runway and approved takeoff plan. Abort on the ground if tracking or acceleration is abnormal. Once airborne, maintain a shallow controlled climb and remain inside the agreed area. At safe height evaluate trim and response with small inputs.

### Keep the task narrow

Fly a short circuit within the pre-briefed limits. Defer stalls, high speed, abrupt reversals and aerobatics. Excessive trim, oscillation, power loss or intermittent control calls for an early landing in the clearest safe area. Never attempt to catch the aircraft.

## F2 · Landing and recovery

### Approach

Keep reserve for a go-around. Establish the approach into wind where the approved circuit permits. Keep the runway clear. Go around early if unstable and sufficient control, power and runway environment remain. With power loss prioritize a controllable glide toward an unoccupied area.

### After touchdown

Close throttle, keep direction through the rollout and stop clear of people. Disarm, isolate the battery and inspect the aircraft before handling the propeller. After a hard landing or abnormal battery condition stop testing and apply the site emergency procedure.

### Postflight review

Record duration, trim, battery condition, temperatures, tracking and unusual motion. Compare all witness marks. Inspect the wing root, folded tabs, saddle, linkage locks and landing gear. Log defects, corrective work and required retests. Change one variable at a time. A successful circuit does not clear the design envelope.

## Sources and scope

General guidance only. No Lebanese operating permission or flight release is established by this document.

- [BMFA handbook · General model safety](https://handbook.bmfa.org/13-general-model-safety)

- [Lebanese Army · Manufacturing authorization guidance](https://www.army.gov.lb/ar/administrative_transactiont/%D8%AA%D8%B9%D9%84%D9%8A%D9%85%D8%A7%D8%AA-%D8%AA%D8%B1%D8%AE%D9%8A%D8%B5-%D8%AA%D8%B5%D9%86%D9%8A%D8%B9-%D8%B7%D8%A7%D8%A6%D8%B1%D8%A7%D8%AA-%D9%85%D8%B3%D9%8A%D9%91%D8%B1%D8%A9-%D8%B9%D9%86-%D8%A8%D8%B9%D8%AF)