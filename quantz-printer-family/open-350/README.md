# Quantz OpenFrame 350

[Complete print and build pack](Quantz-OpenFrame-350-Print-Pack.zip) · [A1 mini 3MF](Quantz-OpenFrame-350-A1-mini.3mf) · [P1S 3MF](Quantz-OpenFrame-350-P1S.3mf)

![Quantz OpenFrame 350, fully assembled](Full.jpg)

*The stationary bed and four Z drives, with a completed gantry, electronics and side accessories. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

Stationary 350 mm bed and a flying CoreXY gantry with four belted Z drives. The wide accessory wing carries a service tray, tool panel, peg mount and M3 adapter plate. Build and tune it with one toolhead using the standard Voron 2.4 motion system.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron 2.4r2 350 open configuration |
| Nominal donor build volume | 350 × 350 × 330 mm |
| Deck / body footprint | 711 × 645 mm |
| Envelope reserved for the donor | 550 × 550 × 650 mm |
| Nominal deck top above datum | 42 mm |
| Printed accessory part types | 9 |
| Bambu Lab A1 mini, 0.4 mm | 4 plates, 356.5 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 2 plates, 361.2 g PLA reference |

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

1. Use a 350 size Voron 2.4r2 donor and the 350 mm kit BOM. The included master STEP is the 250 mm reference, so use the 350 model drawings and BOM for sizing. Use the standard single-tool arrangement and retained electronics protection.
2. Position the printer on the deck, fix metal retainers near the actual feet, and fit the printed stops as lateral locators. Keep any exhaust housing, external spool and large rear cable loop off the accessory wing.
3. Attach the tray and service panels with M5 fasteners through the deck's marked holes. Use the M3 slots for accessory standoffs. Below the stock Voron gantry, verify each moving line and tool can complete the full cycle without reaching the new mounts.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
