# Quantz Box 250 Service

[Complete print and build pack](Quantz-Box-250-Service-Print-Pack.zip) · [A1 mini 3MF](Quantz-Box-250-Service-A1-mini.3mf) · [P1S 3MF](Quantz-Box-250-Service-P1S.3mf)

![Quantz Box 250 Service, fully assembled](Full.jpg)

*The Trident-based enclosure with the three-point bed, controls, cable carrier and external filament supply in place. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

Fixed CoreXY gantry, three-point motorised Z bed, pull-open service door, front instrument fascia, LED and camera mounts, rear cable pass-through and one 120 mm fan opening. The base accepts a bare or lightly trimmed Trident 250, with the spool externally mounted.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron Trident 250 |
| Nominal donor build volume | 250 × 250 × 220 mm |
| Deck / body footprint | 500 × 560 mm |
| Envelope reserved for the donor | 430 × 470 × 595 mm |
| Height to top rail | 690 mm |
| Printed accessory part types | 13 |
| Bambu Lab A1 mini, 0.4 mm | 5 plates, 361 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 3 plates, 366.3 g PLA reference |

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

1. Use a 250 mm Trident BOM and its board-specific configuration. Locate the complete machine on the deck before erecting the posts. Keep three independently driven Z supports and the stock Y/XY travel limits.
2. Fasten the 4 mm door to stock offset hinges with a 19 × 20 mm hole pitch and M4 fasteners. Fit a catch opposite the hinge. Use the right fascia cutout, stepped 52 × 100 mm bezel and module-specific spacers for a chosen panel. Build the rear fan opening with a 120 mm fan with a 105 mm square fixing pitch and use a matching grill and spacer.
3. Place the filament spool outside and leave the rear cable exit available. Check that electronics air inlets and the lower face of the donor remain clear. Run the Trident commissioning steps before adding the Quantz side and roof sheets.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
