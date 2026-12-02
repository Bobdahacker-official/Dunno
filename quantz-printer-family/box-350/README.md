# Quantz Box 350 Max

[Complete print and build pack](Quantz-Box-350-Max-Print-Pack.zip) · [A1 mini 3MF](Quantz-Box-350-Max-A1-mini.3mf) · [P1S 3MF](Quantz-Box-350-Max-P1S.3mf)

![Quantz Box 350 Max, fully assembled](Full.jpg)

*The five-tool layout with individual feed lines, a fitted control panel and an external five-reel rack. CAD visualization of an example hardware configuration.*

[Open the simpler CAD view](CAD.jpg)

Flying gantry and fixed build plate. Five rear filament positions, independent feeds, separate tool docks on the documented StealthChanger door buffer, and added height for the 350 mm extrusion tophat. Two 120 mm rear fan openings and two external low-voltage electronics plates support monitoring, illumination and service.

| Item | Design value |
| --- | --- |
| Donor configuration | Voron 2.4r2 350 + DraftShift StealthChanger V1.1 |
| Nominal donor build volume | 350 × 350 × 330 mm |
| Deck / body footprint | 660 × 750 mm |
| Envelope reserved for the donor | 550 × 640 × 900 mm |
| Height to top rail | 1010 mm |
| Printed accessory part types | 15 |
| Bambu Lab A1 mini, 0.4 mm | 8 plates, 557.7 g PLA reference |
| Bambu Lab P1S, 0.4 mm | 4 plates, 566.6 g PLA reference |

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

1. Source a 350 mm Voron 2.4r2 kit. Assemble it and commission with one tool first. The bundled general 2.4r2 STEP depicts the 250 reference frame. Use the linked 350 BOM and the donor manufacturer's size-specific drawings for actual rail and extrusion lengths.
2. Install the DraftShift StealthChanger V1.1 / LDO 350 Base Kit, five Anthead Tool & Dock sets, five compatible extruders, compatible hotends and tool boards, and the 350 Door Buffer / Extrusion Tophat Kit. DraftShift lists five Antheads for a 350 frame. Check the version of every shuttle and backplate before mounting any carriage.
3. Follow the official dock build, then run the official software setup and calibrate each dock and tool offset. Add one tool at a time. Keep independent umbilicals spaced through the tophat with no binding through the full gantry travel. Fit five compatible M10 bulkhead push-fit connectors to the Quantz feed-guide holes after confirming their thread and retention.
4. Use two 120 mm fans with 105 mm square mounting pitch and the included grilles. Route exhaust rearward to a suitable external system where required by the material. The two adaptor plates carry low-voltage modules via standoffs, outside the moving assembly. Fit a separate metal brace or bracket under each accessory if its mass would flex the skin.
5. Assemble the Quantz deck first. This enclosure uses an extra set of metal rails and panels around the 350 build. Lift the donor into position with the upper frame and front door removed. Install the upper frame after checking the open door swing and buffer clearance.
6. Material and nozzle combinations, purge or wipe strategy, and accessible print volume vary with the chosen toolheads and physical offsets. Set the slicer envelope only after calibrating every mounted tool. Use the donor's firmware limits for heating and acceleration.

## Print settings and verification

Both 3MFs are reference PLA layouts with 0.20 mm layers, 0.4 mm nozzle and supports off. For final enclosure parts, select materials rated for the actual temperatures and mechanical loads. The enclosure depends on aluminum hardware for structural loads. Keep power and moving parts in the rated donor protection system.

Digital checks covered all printable solids, both Bambu Studio projects, coordinate clearances against the nominal donor envelope, panel drill bounds, and matching fastener centres. There has been no physical build, thermal test, or commissioned print run. Check the fit of your exact donor and selected hardware before cutting the cabinet.
