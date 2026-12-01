# Quantz Frame 120

![CAD assembly illustration for Quantz Frame 120](Quantz-Frame-120-CAD.jpg)

*CAD assembly illustration. Physical testing is pending.*

A modular starting point for a DIY 3D printer with an open 2020 aluminium chassis, a nominal **120 × 120 mm print area**, and printed parts for the interfaces around it. The seven designs include an interchangeable display bezel, a service panel with a top-open wiring port, a slotted low-voltage electronics tray, two cable bridges, a NEMA 17 drilling template, and recessed feet. The main metal frame occupies **260 × 280 mm**. Its top is **337 mm** from the bench with the feet installed. The optional rear tray takes the depth to approximately **407 mm**.

The metal frame and motion hardware carry printing loads. The print pack supplies the printable interface parts and a frame layout. Actual usable travel, bed clearance, firmware settings, and component fit depend on the hardware selected. The assembled printer has yet to be built or operated.

## Printed parts and interfaces

| Part | Quantity | Interface |
| --- | ---: | --- |
| Front fascia | 1 | Two adjustable M5 slots 128 mm apart. The main port is 52 × 20 mm, with two M3 holes 70 mm apart. |
| Display bezel | 1 | 44 × 15 mm opening in the supplied blank. The OpenSCAD source can be edited for a specific display. |
| Rear service panel | 1 | Two adjustable M5 slots 128 mm apart. The 34 mm-wide cable opening extends through the top edge. |
| Controller sled | 1 | 138 × 117 mm deck, with four M5 slots on 116 × 95 mm centres and a grid of M3 slots for off-the-shelf standoffs. |
| Cable bridge | 2 | Three edge-open 7.6 mm lanes, mounting holes on 58 mm centres, and narrow slots for small cable ties. Fit where your harness needs support. |
| Axis template | 1 | Four M3 holes on a 31 × 31 mm square around a 24 mm pilot opening. Use to mark a metal NEMA 17 adapter if its motor pattern matches. |
| Foot | 4 | Two recessed M5 positions 22 mm apart. The feet raise the base 17 mm. |

## Metal frame and stock hardware

| 2020 extrusion | Quantity | Length |
| --- | ---: | ---: |
| Front and rear beams | 2 | 260 mm |
| Base side beams between the front and rear beams | 2 | 240 mm |
| Uprights | 2 | 300 mm |
| Upper beam between the uprights | 1 | 220 mm |
| Rear sled extension side members, optional | 2 | 126 mm |
| Rear sled extension crossmembers, optional | 2 | 160 mm |

Use the extrusion vendor's metal corner brackets, tee plates, bolts and compatible M5 T-nuts. The frame layout places the front-left corner at X=0, Y=0. The two base side beams lie at X=0–20 and X=240–260. Set the uprights over those sides at Y=130–150. The centre-to-centre upright span is 240 mm. The two rear tray crossmember centre lines are Y=301 and Y=396. For the feet, use M5 hardware whose head fits the 10 mm nominal recess. Check thread engagement with your T-nuts and add flat, non-slip pads as needed.

## Assembly and hardware integration

1. Square the outer metal rectangle, join the uprights, and fasten the top beam with metal brackets. Check both base diagonals before installing motion components.
2. Add the feet under the front and rear beams, with two compatible T-nuts per foot. Fasten the front and rear printed panels to the forward and rearward slot faces. Use M3 screws, small washers and nuts to hold the bezel against the front fascia.
3. Choose and mount a complete hardware set for X, Y and Z. A stock or custom metal bed carriage, 150 mm-class bed, two compatible Z guides, an X linear rail or carriage, motors, belts or leadscrews, and limit switches are all user-supplied. A centred 150 mm bed with a target ±60 mm Y stroke has a swept envelope of Y=5–275 on this frame. Measure the real carriage, connectors and bed cable before putting anything in that envelope. The printed motor-pattern part is a drilling template. Use a metal mount for installed motors and motion parts.
4. Optional rear electronics deck. Mount an aluminium rear extension using your extrusion vendor's metal brackets and feet where required. Bolt the sled to its two cross rails and use standoffs sized to your low-voltage board. Route removable connectors through the top-open service port. Mount cable bridges where they can be reached without entering the motion envelope.
5. Supply the toolhead, bed, metal print surface, power system and wiring separately. Follow the selected manufacturers' mounting and wiring instructions. Keep the heated bed, hotend, mains connections and power supply in suitable hardware rated for their operating conditions. Check full travel manually with power disconnected before commissioning the machine.

## Printing

Use the Bambu Studio project or import individual STLs at their existing orientations. Black is set as the template colour. Choose a filament suitable for each part's temperature and load in your build. The documented slice uses PLA as a reference for the fit and layout. Hardware in the CAD preview illustrates the planning envelope.

## Files and verified print layout

- [Quantz-Frame-120-A1-mini.3mf](Quantz-Frame-120-A1-mini.3mf) opens on the Bambu Lab A1 mini with a 0.4 mm nozzle. The profile uses black PLA, 0.20 mm layers, three walls and 15% infill, with supports off.
- [Quantz-Frame-120-Print-Pack.zip](Quantz-Frame-120-Print-Pack.zip) includes this guide, all individually oriented STLs, editable OpenSCAD files, a 3D assembly reference, the same 3MF, and a digital verification report. Select your own printer and filament in your slicer when importing STLs.
- Use the quantities in the table. Dimensions are the mesh bounding boxes in print orientation, in millimetres.

| STL | Copies | Print dimensions |
| --- | ---: | --- |
| `front-fascia.stl` | 1 | 156 × 43 × 5 |
| `display-bezel.stl` | 1 | 80 × 25 × 3.5 |
| `rear-service.stl` | 1 | 156 × 45 × 4.5 |
| `controller-sled.stl` | 1 | 138 × 117 × 4.5 |
| `cable-bridge.stl` | 2 | 76 × 25 × 8 |
| `axis-template.stl` | 1 | 72 × 62 × 6 |
| `foot.stl` | 4 | 44 × 44 × 17 |

All 7 distinct STL meshes passed single-solid, winding and manifold checks. The assembly and nominal hardware clearance checks covered 177 pairs. The released A1 mini project was reopened and sliced in Bambu Studio, and the same meshes were sliced on the P1S 0.4 mm profile. Both completed with supports off.

The A1 mini project has 3 plates. Its reference estimate for all shown copies is **5 h 41 min and 168 g of PLA**. Time, mass, fit and surface finish can vary with the printer, settings and material.
