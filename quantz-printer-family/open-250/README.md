# Quantz OpenFrame 250

[Complete print and build pack](Quantz-OpenFrame-250-Print-Pack.zip) · [A1 mini 3MF](Quantz-OpenFrame-250-A1-mini.3mf) · [P1S 3MF](Quantz-OpenFrame-250-P1S.3mf)

![Quantz OpenFrame 250, fully assembled](Full.jpg)

*The moving bed, CoreXZ belt system, controller and external filament reel. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

Open CoreXZ build with a moving Y bed, alloy base and side mount plates. A slotted maintenance panel and indexed peg plate place tools outside the designated motion area. A rear comb keeps accessories separate from the donor harness.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron Switchwire |
| Nominal donor build volume | 250 × 210 × 220 mm |
| Deck / body footprint | 590 × 680 mm |
| Envelope reserved for the donor | 425 × 580 × 525 mm |
| Nominal deck top above datum | 42 mm |
| Printed accessory part types | 7 |
| Bambu Lab A1 mini, 0.4 mm | 3 plates, 229.8 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 2 plates, 232.6 g PLA reference |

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

1. Use the Switchwire master CAD and the board-specific firmware in the pinned source. The reference CAD contains optional high spool mount and alternate accessory positions. Put the spool outside the Quantz deck space and install electronics on their stock under-frame mounts.
2. With the printer disconnected, move the bed to both Y limits. Check the front and rear cable chain sweep, the frame feet, and the location of any bed handle before installing a stop. The usable area depends on the bed and safe measured limits. Use the more conservative dimensions shown here as the starting slicer envelope.
3. Place the maintenance panel and peg plate beside the reserved motion space. Fasten both to the deck with M5 screws, washers and locknuts. Fit low-profile storage hardware and route stationary wires through the rear comb. Keep the donor harness on the stock chain.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
