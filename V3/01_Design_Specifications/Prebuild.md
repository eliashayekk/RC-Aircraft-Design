# R7 M4 C8 | Final pre-manufacturing review

**Disposition — template verification, material sorting and sacrificial trials may start. Structural bonding and flight remain on hold.** This issue changes stock placement, trimming, records and work order. It retains the M4 geometry, 1,200 mm wing, zero dihedral, V2 installation and 614 g target. No new FEA or physical testing.

[Four-page preparation guide](Prebuild.pdf) · [Printable dry-build sequence](../05_Manufacturing/Assembly_Manual/Build_sequence.pdf) · [Full manual](../05_Manufacturing/Assembly_Manual/R7_Manual.pdf) · [Weight and balance](../08_Weight_Budget/Weight_tracker.xlsx)

## Review findings

- The former 599.92 mm strips left only 0.08 mm total on 600 mm stock. Move all to uninterrupted 1,000 mm sheets 7 and 8. No added splice. Use the [eight-sheet plan](../05_Manufacturing/Cutting_Templates/Sheet_plan.csv) instead of previous layouts. Grain and nominal densities are preserved. This layout prioritizes usable trim margins over lowest sheet count.
- At the archived prices, seven long sheets × $3.28 and one wide × $4.90 total $27.86, up $3.32. Extra test material, delivery and taxes are excluded. No price refresh.
- The 176 numbered blanks include 97 direct profiles and 79 requiring subsequent fitting or shaping. The two print representations agree digitally on the 176 codes and 190 holes. [Blank comparison](../05_Manufacturing/Cutting_Templates/Blank_audit.csv) · [34 main template and jig pages](../05_Manufacturing/Cutting_Templates/Page_checks.csv) · [Fit measurements](../05_Manufacturing/Cutting_Templates/Fit_edges.csv). A ruler check on paper remains essential.
- Minimum solid edge distance 3.00 mm and solid separation 1.60 mm on stock. With 0.40 mm rough trim the corresponding minima are 2.60 and 0.80. Leave holes at nominal size. Test blade wander and sanding on scrap. If the cut intrudes on the adjacent allowance, move the entire blank to matched stock. No trimming of structural sections to save weight.
- In addition, print [one A4 offcut sheet](../05_Manufacturing/Cutting_Templates/Offcuts.pdf). The [12 coordinates](../05_Manufacturing/Cutting_Templates/Offcuts.csv) are lower-left stock positions checked against every main blank bounding box. On sheet 1 reserve the two ESC lifts. On 8 reserve four guide-post blanks and six trial pieces for three scarfs. These are separate from the 176. Finish posts with fit sheet 1. Do not cut duplicates.
- Use [Trial_parts](../05_Manufacturing/Assembly_Jigs/Trial_parts.csv) from the port datum. W02–13 are on 7. W01 and W14–17 are on 8. Check 2 × 87 + 15 × 94 − 16 × 24 = 1,200 mm. An overlap error accumulates if measured from the previous joint. Check each start independently. Keep both caps continuous. Reserve two 224 × 8 × 6 supports and confirm the actual retention and root stock against M4.
- [Inspection log](../07_Testing_QC/Inspection_log.csv) covers the print, matched stock, geometry, hardpoints and installed systems. [Material approval record](Materials.csv) and [joint tests](../07_Testing_QC/Joint_tests.csv) begin blank. No material certificate, approved proof load, coupon result, radio or flight release is implied. The proposed spruce selection and sampling counts are workshop choices. Grade and process must be confirmed.

## Mass and balance

The 211 planning entries give 612.722 g and 255.529 mm aft of the model X origin, or 27.30% of the 240 mm chord measured from X190. Only 1.278 g remains. This is a planning estimate, not a measured or cleared CG. Balance X = sum of mass × X divided by sum of mass. Use the same datum in all entries.

1. Enter measured dimensions and masses in Stock. Density screens the selected sheet. Weigh blanks separately because most of a sheet does not stay on the aircraft.
2. In Parts use E for actual grams and F for measured X. Empty cells keep the plan. Enter zero only for a confirmed omission. For a group weigh the same configuration and avoid counting components twice.
3. In Bonding enter matching dry and fully cured masses. The 16 group estimates total 8.95 g within the combined allowance. Stock and Bonding do not automatically add to Parts. Reconcile actual glue and remaining consumables in the relevant budget line once.
4. Use Balance C8 and E8 for the complete flight configuration, including pack, propeller, retainers and covering. Investigate any unexplained difference or projected mass above 614 g before closing bays. Check the CG independently against approved limits.

## Controlled bench procedure

### Before the first cut

- **01   Replace old sheets** — Use the eight C8 masters OR the 13 whole-part pages. Keep the matching Print_index and 04_Cut_list. Do not mix C8 with P1 or C7. Fit_templates and Jigs_whole cover separate operations. Mark port, starboard, grain and code before lifting any piece.
- **02   Sort the balsa** — All sheets are 2.00 ±0.10 mm at five points, with grain along length. Weigh and label each dry sheet. Reject splits, crushed edges, grain runout at narrow lands or twist that needs force to flatten. Density in kg/m³ = grams × 1,000,000 / (L × W × t in mm). Density alone cannot establish strength.
- **03   Match pairs** — Sheets 1–4 target 100 kg/m³. Use 113 for 5–6 and 160 for 7–8. At nominal size expect 20 g for 1, 2 and 4, 36 g for 3, 22.6 g for 5–6 and 32 g for 7–8. Record actual stock in Excel. Match left and right parts by mass and stiffness. Hold substitutions for review.
- **04   Check the print** — Actual size, 100%, no fit or tiles. Measure X and Y on each page, both 99.8–100.2 mm. Independently measure long reference lengths and part stations against the cut list. Check the 599.92 mm strips on 7–8 with a steel rule. Reject drift or clipping. Use clean continuous stock.
- **05   Leave trim stock** — Cut internal openings first with backing. Blue holes have no extra allowance. Confirm actual hardware before drilling. Rough-cut outside at the grey dashes (+0.40 mm per side), then block-sand to the solid blank line. No second allowance. Test blade loss on scrap. Stop if the 0.80 mm minimum corridor is insufficient.
- **06   Fit before bonding** — The solid line may still need a bevel, taper, scarf or local fitting. Use Blank_audit and the M4 views. Keep 54 mm floor width on both lands. BT is 393.08 along its slope, with 390 run and 47 rise. Never scale a view. Log QC 01–06 before releasing the affected batch.

### Materials and finished sections

- **Balsa   /   eight sheets** — Seven 1,000 × 100 and one 600 × 300, all 2 mm. Long sheets are 1, 2 and 4–8. Sheet 3 is wide. Use parallel plies unless the drawing specifies otherwise. Two plies for 3 or 4, three for 5 or 6, four for 8. Sand both faces evenly after full cure to nominal ±0.15 mm. Check the section gauges.
- **Spar caps   /   two** — Select clear straight-grained spruce for trial, 420 kg/m³ planning density. Start with two uninterrupted pieces at least 1,210 × 11 with enough thickness to dress to 3. Finish each to 1,200 × 9 at center, taper width to 6 per jig 6. No cap splices. Confirm species and grade before load-bearing use.
- **Ply   /   0.4–1.5** — Specify aircraft plywood with intact veneers, documented grade and no visible voids. Two 0.40 ±0.05 root patches, nominal 47.75 × 14.86 envelope, face grain chordwise. Servo bridges in 1.5 stock, two 13 × 57.6 and one 28 × 50. Transfer exact outlines from M4.
- **Ply   /   2–4** — 2 mm stock for two 200 × 24 cheeks, tray 151 × 48, two 29 × 33 fork blanks and four Ø6 bushes. Main plate 46 × 50 × 2.5. At 3 mm allow two 66 × 50 formers, two 65 × 43 doublers and 6 × 50 seat. Firewall 68 × 54 × 4. Verify hole margins on actual blanks.
- **Retention and running gear** — Use two 14 × 13 × 38 blocks and four pickups per CAD. Verify grade, bolt engagement and bearing surfaces. Four M4 × 32 wing and four M2 × 20 gear positions. Keeper 30 × 34 × 2.5. Require spring alloy, temper and fastener ratings before acceptance. Check Ø2 × 20 smooth tail pin and two independent stops.
- **Controls and covering** — Keep V2 equipment. Trial Ø1.2 wing and Ø1.5 tail steel rods. Check elevator 4.4/5.4 and rudder 5/6 guide ID/OD against actual ends. Allow 1.1 m² film including waste, 15 g/m² planning basis. Weigh a sample with backing removed. Match shrink on scrap before covering both faces.

### Joint specimens

- **L   /   Lamination** — Use 25 × 60 strips from the same balsa lot. Build each required ply stack with matching grain and flat cauls. Gauge ends and center after cure. Require thickness ±0.15 mm, no spring-back, open seams, dents or dry patches. Section one sacrificial specimen to inspect the bond.
- **W   /   Scarf** — Two 94 × 18 × 2 blanks per sample. Grain along 18. Sand opposing 24 mm ramps through 2 mm thickness (12:1). Use stops and flat cauls. Check 24 ±0.5 overlap, nominal 164 overall and 2.00 ±0.10 through the joint. Reject a step, slip, split feather or visible gap. No butt joints.
- **R   /   Root and cheek** — Copy a full P0 or S0 rib contact face, 0.40 ply patch and cap interface. Make a separate cheek sample with actual 2 mm ply and cap stock. Use the built-up stack in the jig. Inspect every edge for lift. Check spar seating and the nominal 1.2 mm paired doubler gap.
- **F   /   Floor and firewall** — Build a 60 mm long U section with the 54 mm floor under both 2 mm walls. Check 54 ±0.2 outside and 50 ±0.2 inside. Copy the firewall and doubler corner separately with production thicknesses. Reject edge crush, gaps or forced squaring.
- **H   /   Moving surfaces** — Test each hinge type on representative offcuts. Use woven 0.20 × 8 tabs, lengths 14.35 wing, 16 elevator, 12 rudder. Cut the pocket only into the loose wing closeout. Maintain wing gap 3.0 and tail 2.5, each ±0.25. Cycle through combined travel. Reject binding, lift, migration or a stiff glue line.
- **P   /   Pickup and gear** — Make separate full-thickness replicas of a wing pickup and the gear plate stack. Use final bushes, washers and hardware. Verify centers ±0.15 mm, flush seating and no forced alignment. Mark for slip. Require independent review of the fixture and proof loads before any loading.

### Test and acceptance record

- **01   Match the process** — Make at least three samples per joint variant and batch plus an unbonded reference. Repeat after a change of material, adhesive, surface prep or cure conditions. Reserve extra test stock beyond the eight sheets. Use Joint_tests.csv and duplicate rows for new variants.
- **02   Prepare** — Use the bonding guide for locations. Mockup PVA is for mockups only. Select an adhesive explicitly compatible with both substrates and intended service. Save product data and batch details. Record temperature, humidity, dry mass and fit. Prepare fresh faces and remove dust.
- **03   Bond and cure** — Record mix ratio, spread, open time and clamp method per current product instructions. Use release-faced cauls and stops. Maintain contact without crushing the wood. Log fixture release and full cure separately. Do not test before full cure. Reweigh the identical assembly.
- **04   Inspect** — Photograph both faces with a scale. Measure the cured geometry. Reject the process if any sample fails its dimensional or visual checks. Identify cause, quarantine matching parts and repeat with a fresh set. A clean visual result alone does not qualify a structural bond.
- **05   Structural hold** — Before any strength test record the approved load direction, supports, load, duration, deflection limit and failure criteria. Use guarded equipment and sacrificial specimens under competent supervision. Log peak load, displacement, residual set and failure location. Leave unapproved fields on HOLD.
- **06   Record disposition** — Only a signed review can release the corresponding structural operation. Keep the web, root, pickups, gear and hinges on hold pending evidence. No physical results are assumed. Track masses separately in Weight_tracker.xlsx. Background reading: USDA Wood Handbook, chapter 10.

[Bonding guide](../05_Manufacturing/Assembly_Manual/R7_Gluing_Guide.pdf) · [USDA Wood Handbook, chapter 10](https://research.fs.usda.gov/treesearch/62250). Use the selected adhesive manufacturer’s current instructions. Numerical workshop criteria in this package are project proposals.
