# Quantz Box 120 DIY

[Complete print and build pack](Quantz-Box-120-DIY-Print-Pack.zip) · [A1 mini 3MF](Quantz-Box-120-DIY-A1-mini.3mf) · [P1S 3MF](Quantz-Box-120-DIY-P1S.3mf)

![Quantz Box 120 DIY, fully assembled](Full.jpg)

*The original black enclosure with glazing, a fitted touchscreen, internal motion hardware and an external filament reel. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

Preserves the original 332 mm front frame, four-part chamfered glazed door, recessed front and rear Quantz wordmarks, vertical screen column, rotary opening and USB pass-through. A deeper base and removable crown add room for a documented 120 mm CoreXY donor. Two rear M3 slot-grid carriers and a crosswise M3 adapter rail let you position a USB hub, switch breakout or other low-voltage modules with M3 standoffs.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron 0.2r1 bare-frame kit |
| Nominal donor build volume | 120 × 120 × 120 mm |
| Deck / body footprint | 332 × 420 mm |
| Envelope reserved for the donor | 250 × 360 × 365 mm |
| Height to top rail | 421 mm |
| Printed accessory part types | 21 |
| Bambu Lab A1 mini, 0.4 mm | 7 plates, 433.5 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 3 plates, 441.2 g PLA reference |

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

1. Follow the original door drilling and hinge pattern in `Fabrication/Door-Glazing-1to1.dxf`. Attach the four door pieces to the common 3 mm sheet. Use two stock hinges (16 mm centres), the original 38 mm pull-hole pattern and a separate catch. The right display opening is 52 × 100 mm. Use the included 39 × 12 mm slotted straps, or make a module-specific carrier.
2. Use the Voron 0.2r1 compact motion assembly. Omit the optional tall extrusion tophat from the donor BOM when installing inside this cabinet. Place the spool and spool brackets outside the cabinet. Fit the donor first, then the crown and glazing. The donor V0 CAD includes those optional components, a spool, tools and decorative objects. Hide those groups for the fit review.
3. Match any rear accessory plate to the PCB using its 3.45 mm slot grid, nylon or metal M3 standoffs and an insulating spacer if needed. The donor controller and rated power supply stay in their original hardware bay. Pass the added low-voltage accessories through the rear slot with edge protection.
4. The donor can lift through the roof aperture once the roof sheet is removed. The original front door is for operator access.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
