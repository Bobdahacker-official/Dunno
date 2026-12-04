# Build the Quantz Enclosed B1

The B1 is a **362 × 434 × 438 mm cabinet** before the filament system and its rack. Its motion platform is the Voron V0.2r1, with a nominal **120 × 120 × 120 mm** build volume. The removable top cover has its own build pack. Start with the donor's rail, bed, hotend, stepper, control and power hardware.

The fit envelope in Layout.json is X 54–308, Y 31–396 and Z 44–406 mm, with Y=0 towards the front. Use the V0.2r1 without the large optional extrusion tophat or external spool bracket. Measure the actual harness and moving parts before cutting stock. The published Bambu 3MFs fabricate the B1 parts.

## Frame and skin

1. Square the 2020 frame. Use metal corner brackets and M5 T-nuts. Install the braces and the aluminum deck first. Hardware.csv lists lengths and sheet dimensions.
2. Assemble the motion core using the [official V0.2r1 manual and firmware](https://github.com/VoronDesign/Voron-0/tree/a0d5d1bc91d1b3bc0af6109384d8704f2bf97d10) and the [LDO V0.2-S1 Rev.A+ BOM](https://docs.ldomotors.com/en/voron/voron02/BOM/RevA%2B). Install the complete donor with its bed, temperature protection and electronics. Secure the actual feet to the deck with metal straps. The independent printed stops locate the core without changing pulley alignment.
3. Have the two 1.5 mm aluminum side wraps formed to the STEP file. Each has a 90° front bend, a 22.5 mm inside radius and a 407 mm finished height. The flat DXFs show the two bend tangents. Keep the aluminum fasteners behind the visual face. Use M4 captive studs secured to the inside of the wrap near Y=24 and Y=406, with short metal bridge brackets to the 2020 uprights. Dry-fit the brackets and select stud length and reinforcement with the fabricator. Finish the formed skins in low-sheen graphite and the door mask, control band and plinth in matte Charcoal. Mount the continuous cut aluminum top collar, removable rear sheet, setback plinth pieces and metal jamb. Fit a dark compressible gasket between the jamb and glazing in the closed position. Allow about 4.25 mm compressed thickness and cut the gasket clear of the pull pocket. The door, fascia and right wing share the same 1 mm nominal side reveal.
4. Cut the 4 mm smoked polycarbonate door and the opaque vinyl mask with the supplied 1:1 files. Use a compatible pair of offset metal hinges or fit metal adapter leaves to the 11 × 18 mm door pitch and the 10 × 18 mm pitch on the fixed hinge backing plate. The nominal hinge axis in the layout is X 39.8, Y −0.75 mm and the hinge stations are Z 91 and 262 mm. Through-bolt the hinge backing plate to the frame with a metal angle. Choose black low-profile fasteners, isolating washers and a metal catch. The pull drops into the 19.6 × 85 mm radiused opening from the front. Print it face down. Fit two short M3 heat-set inserts about 3.8–4.0 mm in diameter in the end bosses on a 94 mm pitch. Align the bosses with the two Ø5.9 mm holes and secure from behind with correctly sized M3 screws and non-marking washers. Mount the slim feet in the underside T-slots and cover the counterbores with the 4.5 mm neoprene pads. Fit the glazing seal and dry-run the fully assembled door.
5. Transfer the six 1 mm-thick printed Jade White letters to the dry right-hand face with low-tack transfer tape and a compatible thin adhesive, or cut the included SVG from Jade White vinyl. Centre the wordmark at Y 199, Z 195 mm. The Green index mounts inside the rear service panel.
6. Finish the upper edge with the continuous 4 mm aluminum collar. Use the separate Top-Lid option for the removable polycarbonate cover and gasket. Roof feeder loads go straight into the 2020 frame through independent metal spacers.

## Recessed 5-inch screen

The bezel fits the **Raspberry Pi Touch Display 2, 5-inch** in landscape. The module nominally measures 143.4 × 91.46 × 15.9 mm. The rear seat is 144.2 × 92.25 mm. The carved reveal tapers to 137.8 × 85.8 mm, leaving the active touch surface accessible.

1. Print the bezel face down. Check the actual screen before fitting inserts. Use four M3 heat-set inserts with about 3.85–4.0 mm outside diameter and no more than 4.5 mm length. Test your insert in the included gauge.
2. Put the module in from the back. Use thin silicone shims at the perimeter if needed. Tighten the side clamps against the module's outer housing with minimal load and keep their pressure off the active lens. The retainer pattern is 150 × 72 mm. Rotate the second retainer so both ledges face inward and keep the middle of the back open for the power and DSI connectors.
3. Fit the bezel from behind the 141.2 × 89.2 mm fascia opening. Use four compatible M3 blind studs on the back of the fascia at a 108 × 106.6 mm pitch. Those points are in Layout.json. Specify a surface-preserving captive-stud attachment with the metal fabricator. Check the bezel lip sits flat against the back of the fascia.
4. Mount the **Raspberry Pi 4B** on the removable front-right bridge plate. Attach the plate to the front upright with a metal angle. Fit standoffs at the 58 × 49 mm board pattern. Route its correctly specified DSI and power leads through stationary space clear of the door and gantry. Use the Pi's official installation instructions and your preferred KlipperScreen interface. The screen in the visualization is an example.

[Official Touch Display 2 product brief](https://www.raspberrypi.com/products/touch-display-2/) · [Display setup](https://www.raspberrypi.com/documentation/accessories/touch-display-2.html) · [Pi 4B mechanical drawing](https://datasheets.raspberrypi.com/rpi4/raspberry-pi-4-mechanical-drawing.pdf)

## Working motor and service parts

| Hardware | Supplied part and dimensions |
| --- | --- |
| Two LDO 35STH52-1504AH NEMA 14 motors | Original A/B upper and lower drive frames and tensioners from V0.2r1. Use the corresponding left and right files and the donor's belt alignment. |
| LDO 42STH25-1004CL200E Z motor | Original V0.2r1 Z motor mount. The motor has the integrated 200 mm Tr8×8 screw. Use the matching donor nut. |
| LDO 36STH20-1004AHG extruder motor | Original Mini Stealthburner motor plate for the stock toolhead. A cutter-equipped toolhead retains its own specified motor and mount. |
| 120 mm rear fan | 105 × 105 mm pitch and Ø111 mm cutout. Use metal screws, a guard and a fan gasket. The printable part is an outer trim ring. |
| Filament and cable routing | Nominal M10 bulkhead fittings for PTFE. The Pro variant adds a Ø16.4 mm accessory gland. The rear combs guide stationary cables with independent strain relief. |

The motor mounts are real upstream V0.2r1 STLs with corresponding source and GPL license in the donor manifest. Use the ABS motor-mount 3MF or follow the donor's material and settings. The stock motion core is serviced independently of the B1 shell.

## Before first movement

With power disconnected, verify the screen and ribbon cable clearance, gantry and door sweep, full bed travel, pulley heights, stops and the lid mounting. Follow the donor [startup guide](https://docs.vorondesign.com/build/startup/) and the board and heater manufacturers' own instructions. Fit the metal anchors and dock spacers at the aluminum collar, outside the removable glazing. The weight of a loaded feeder transfers to the metal frame. Keep the enclosure trim out of heated and moving hardware.

Mesh, fastener centre, nominal glazing sweep, motion envelope and sliced plate checks passed. The B1 has yet to undergo a physical build, fit test or thermal and motion commissioning.
