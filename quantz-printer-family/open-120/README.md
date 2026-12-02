# Quantz OpenFrame 120

[Complete print and build pack](Quantz-OpenFrame-120-Print-Pack.zip) · [A1 mini 3MF](Quantz-OpenFrame-120-A1-mini.3mf) · [P1S 3MF](Quantz-OpenFrame-120-P1S.3mf)

![Quantz OpenFrame 120, fully assembled](Full.jpg)

*The compact machine with its electronics, camera, filament reel and side service tray. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

The smallest open Quantz build. Side service tray, 1/4–20 camera mounting point, cable comb, alloy deck and adjustable accessory rail. Put the spool and optional factory enclosure hardware outside the reserved machine area.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron 0.2r1 open configuration |
| Nominal donor build volume | 120 × 120 × 120 mm |
| Deck / body footprint | 411 × 442 mm |
| Envelope reserved for the donor | 250 × 360 × 365 mm |
| Nominal deck top above datum | 32 mm |
| Printed accessory part types | 7 |
| Bambu Lab A1 mini, 0.4 mm | 3 plates, 264.9 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 2 plates, 268.7 g PLA reference |

The hardware kit supplies an independent Quantz chassis or open deck around the named motion platform. Obtain its rails, bed, toolhead, motors, electronics, wiring, power supply, fasteners and any licensed donor parts specified in the donor BOM. An off-the-shelf Bambu printer can fabricate the Quantz parts. This kit's cut sheet and fastener positions are sized for the named donor.

## Files

- `Assembly.scad` is the editable Quantz assembly with the printed and cut parts in place. `Quantz-Stock.step` contains solid models for the fabricated stock. The extrusion sections in the STEP are vendor envelopes. Match the specified rail section and fittings when ordering.
- `Layout.json` gives placement coordinates in millimetres. The front edge is at Y=0. `Fabrication/` has 1:1 DXF and SVG panel patterns. Set import units to millimetres and confirm the outer dimensions in the DXF before cutting.
- `Hardware.csv` lists Quantz cut stock, purchased fasteners and all printed quantities. `STL/` contains the print-ready solids and `Source/Parts.scad` has the original editable print geometry. Two Bambu Studio 3MF projects contain every Quantz part at its assembly quantity.
- `Donor/` contains the official CAD archive, its source record and licence. Relevant assembly, BOM, commissioning and firmware references are in `DONOR.md`.

## Build

1. Square the metal base and apply metal brackets at each joint. Attach the deck with flush hardware. Use independent metal ties to the donor feet to lock the donor frame to the deck. The four slotted printed stops are for positioning.
2. Align the donor reserve using the origin in `Layout.json`. Use the actual machine measurement, including protruding bed grips, cables and retainers. Install the original electronics covers and strain relief. Match-drill skin or strap holes where accessory hardware differs from the illustrated placement.
3. Complete the model-specific sequence below. With motors and heaters disconnected, verify full mechanical travel by hand, including cable sweep at the endpoints. Follow the donor's initial startup and temperature calibration sequence before using the appliance.

## Model-specific assembly

1. Build the V0.2r1 and leave out the donor decorative outer glazing as desired. Use the stock electronics protection and strain relief. Mount the spool on a separate holder sized for your spool.
2. Install the deck stop pairs loosely. Place the intact CoreXY on the deck and adjust the stop slots so the stops sit off the frame feet. Add independent metal hold-down brackets to actual donor foot positions. Bolt the storage tray through its four M5 deck holes.
3. Seat a regular 1/4–20 nut in the hex pocket for a light camera with the matching stud or arm. The rear adapter rail accepts M3 fasteners and an independently sourced module or bracket.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
