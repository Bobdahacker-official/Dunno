# Quantz Frame 120 Enclosed

![CAD assembly illustration for Quantz Frame 120 Enclosed](Quantz-Frame-120-Enclosed-CAD.jpg)

*CAD assembly illustration. Physical testing is pending.*

A black, enclosed DIY 3D-printer chassis with a chamfered clear front door, removable side glazing, vented lower skirts, and a separate vertical control bay. The front includes a replaceable display opening, USB pass-through, rotary control and recessed Quantz badge. The rear service plate leaves an open route for user-supplied harnesses.

The base frame measures **332 × 300 × 328 mm**. With the 14 mm feet it stands 342 mm high, before the sheet roof. Allow roughly 20 mm extra front depth for the door pull and allowance behind the case for cables. This revision uses a **Z-moving bed and an overhead XY gantry layout**. Its name describes a target 120 mm-class print area. Actual motion travel and fit depend on the hardware you select.

## Enclosure interfaces

| Interface | Dimensions and construction |
| --- | --- |
| Front door | 232 × 246 mm face in four printable quadrants. A single 3 mm clear sheet ties them together. Nominal seam width is 0.36 mm. |
| Door glazing | 226 × 240 mm across its outline, with a clipped upper-right corner. Use the included 1:1 DXF or SVG for the outline and drilled holes. |
| Door hardware | Two external metal hinges and a stock catch. The hinge patterns are 120 mm apart with 16 mm hole pitch and 4.5 mm through holes. |
| Door pull | 38 mm mounting-hole pitch. Attach through the glazing and skin using hardware that seats in the recesses. |
| Right display column | 52 × 100 mm clear opening, with a stepped reveal and removable rear mounting brackets. Check module depth and screen placement before buying hardware. |
| Lower controls | 8.25 mm rotary bushing opening and a 15.5 × 8.2 mm USB opening with two M3 mounting positions on 26 mm centres. |
| Rotary knob | For a nominal 6 mm D shaft. The socket has a 6.25 mm diameter and 2.55 mm centre-to-flat distance. |
| Rear service port | 36 mm-wide top-open pathway with adjacent vent slots. Fit edge protection and strain relief for the actual harness. |
| Side sheets | Two nominal 260 × 269 × 3 mm clear sheets and metal retention strips. Dry-fit the actual retainers before cutting the sheets. |
| Rear and top sheets | Nominal 332 × 276 mm rear sheet with its lower edge at Z=66 mm, and 332 × 300 mm roof. Add the openings required by your hardware before fabrication. |

## Metal frame

| 2020 extrusion | Quantity | Cut length |
| --- | ---: | ---: |
| Front and rear horizontal beams | 4 | 332 mm |
| Side horizontal beams between front and rear beams | 4 | 260 mm |
| Four corner posts and one control-bay divider | 5 | 288 mm |

Use compatible metal corner brackets, tee plates and M5 T-nuts. The front-left outer corner defines X=0 and Y=0. Set the front control-bay divider at X=248–268, Y=0–20. The lower and upper beams sit at Z=14–34 and Z=322–342, measured from the bench with the supplied feet.

The glazing cut file has 3.5 mm holes for skin and badge fasteners and 4.5 mm holes for hinges and pull. Select hinge leaves to match and drill the stationary side for the hardware. The exterior pivot is approximately X=17.7 and Y=−10.6 in the illustrated layout. Dry-fit and check the swing before drilling the chassis. Use suitable washers between fasteners and glazing.

The render illustrates the user-supplied motion hardware, cable chain, bed, toolhead and controller. The chassis pack supplies its printable parts, frame layout and glazing geometry. Operating the printer requires a complete set of motion parts, firmware, electronics, power and wiring.

## Assembly

1. Square and fasten the metal base and roof frame. Install the five uprights between the horizontal beams. Mount the feet from below with M5 heads that sit within the recesses and have verified thread engagement.
2. Mount the front header and sill to the horizontal crossmembers. Fit both hinge jambs and the three right control panels. Dry-fit the controls and display.
3. Cut the front door from a 3 mm clear sheet using the 1:1 drawing. Fasten its four skin pieces from the front and fit the handle, badge, metal hinges and catch. Check the full swing with power disconnected.
4. Install the side glazing and removable roof and rear panels. Keep the service port accessible. Add cable strain relief and edge protection matched to your harness.
5. Mount your metal XY gantry, Z guides and bed, motors, toolhead, and low-voltage electronics. Allow clearance for the required travel and the cable harness. Use purpose-built, rated housings for mains equipment. Verify travel and cable clearance manually before powering the machine.
6. Use the removable metal or printed display adapter strips to hold standoffs or adapter brackets sized to the chosen screen.

## Printing and cutting

Both the front badge and rear service plate have recessed Quantz lettering. The light front wordmark in the CAD illustration shows a contrasting fill of the actual engraving.

The supplied black PLA slice is a reference for fit and layout. For an operating printer, choose trim and panel materials rated for the expected temperature and electrical environment. Use the metal frame, hinges and fasteners for structural loads. Keep printed trim outside the heated and moving hardware envelopes.

Door-Glazing-1to1.dxf and Door-Glazing-1to1.svg use millimetres. Verify the **226 × 240 mm** bounds at import scale. Set the OpenSCAD part selector to "stock-door-template" to edit or regenerate the cut outline. Fastener selection, thermal behaviour, motion calibration and physical fit still require testing on the assembled machine.

## Files and verified print layout

- [Quantz-Frame-120-Enclosed-A1-mini.3mf](Quantz-Frame-120-Enclosed-A1-mini.3mf) opens on the Bambu Lab A1 mini with a 0.4 mm nozzle. The profile uses black PLA, 0.20 mm layers, three walls and 15% infill, with supports off.
- [Quantz-Frame-120-Enclosed-Print-Pack.zip](Quantz-Frame-120-Enclosed-Print-Pack.zip) includes this guide, all individually oriented STLs, editable OpenSCAD files, a 3D assembly reference, the same 3MF, and a digital verification report. Select your own printer and filament in your slicer when importing STLs.
- Use the quantities in the table. Dimensions are the mesh bounding boxes in print orientation, in millimetres.

| STL | Copies | Print dimensions |
| --- | ---: | --- |
| `door-upper-left.stl` | 1 | 115.82 × 122.82 × 5 |
| `door-upper-right.stl` | 1 | 115.82 × 122.82 × 5 |
| `door-lower-left.stl` | 1 | 115.82 × 122.82 × 5 |
| `door-lower-right.stl` | 1 | 115.82 × 122.82 × 5 |
| `front-header.stl` | 2 | 125.82 × 37.8 × 5 |
| `front-sill.stl` | 2 | 125.82 × 43.7 × 5 |
| `hinge-jamb.stl` | 2 | 17 × 122.7 × 5 |
| `control-display.stl` | 1 | 80 × 141.7 × 5 |
| `control-upper.stl` | 1 | 80 × 91.8 × 5 |
| `control-lower.stl` | 1 | 80 × 93.8 × 5 |
| `display-bracket.stl` | 2 | 39 × 12 × 4.5 |
| `nameplate.stl` | 1 | 104 × 20 × 3.19 |
| `door-pull.stl` | 1 | 20 × 61 × 12.79 |
| `side-vent.stl` | 4 | 149.8 × 38 × 4.79 |
| `rear-service.stl` | 1 | 122 × 50 × 5.2 |
| `foot.stl` | 4 | 40 × 40 × 13.99 |
| `dial-knob.stl` | 1 | 28.96 × 29 × 12.8 |

All 17 distinct STL meshes passed single-solid, winding and manifold checks. The assembly and nominal hardware clearance checks covered 708 pairs. The released A1 mini project was reopened and sliced in Bambu Studio, and the same meshes were sliced on the P1S 0.4 mm profile. Both completed with supports off.

The A1 mini project has 6 plates. Its reference estimate for all shown copies is **11 h 36 min and 350 g of PLA**. Time, mass, fit and surface finish can vary with the printer, settings and material.

The complete pack also provides the 1:1 door glazing files in DXF and SVG.
