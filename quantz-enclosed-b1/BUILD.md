# Build the Quantz Enclosed B1

The B1 is a **362 × 432 × 438 mm cabinet** before the filament system and its rack. Its motion platform is the Voron V0.2r1, with a nominal **120 × 120 × 120 mm** build volume. Start with the donor's rail, bed, hotend, stepper, control and power hardware.

The fit envelope in Layout.json is X 54–308, Y 31–396 and Z 44–406 mm, with Y=0 towards the front. Use the V0.2r1 without the large optional extrusion tophat or external spool bracket. Measure the actual harness and moving parts before cutting stock. The published Bambu 3MFs fabricate the B1 parts.

## Frame and skin

1. Square the 2020 frame. Use metal corner brackets and M5 T-nuts. Install the braces and the aluminum deck first. Hardware.csv lists lengths and sheet dimensions.
2. Assemble the motion core using the [official V0.2r1 manual and firmware](https://github.com/VoronDesign/Voron-0/tree/a0d5d1bc91d1b3bc0af6109384d8704f2bf97d10) and the [LDO V0.2-S1 Rev.A+ BOM](https://docs.ldomotors.com/en/voron/voron02/BOM/RevA%2B). Install the complete donor with its bed, temperature protection and electronics. Secure the actual feet to the deck with metal straps. The independent printed stops locate the core without changing pulley alignment.
3. Dry-fit the 3 mm side skins, 2 mm front and rear metal fascias, and the four feet. Use the DXF files in millimetres to cut the side and roof panels. Give each stack of three curved front covers a nominal 0.5 mm seam. Use metal spacers where needed between the cover and upright.
4. Cut the 4 mm tinted polycarbonate door from the template. It includes a 17 × 18 mm hinge leaf pitch and 74 mm handle pitch. Select two offset metal hinges to match or use a fitted metal adapter leaf. Fit a catch and protective washers. An optional Charcoal perimeter mask hides the seal around the door.
5. Bolt the badge carrier to the right side. Seat the Jade White insert with thin adhesive. The rendering shows Charcoal on top of the raised lettering, which you can apply with a top-layer color swap or finish by hand. Attach the separate Bambu Green index strip below the badge.

## Recessed 5-inch screen

The bezel fits the **Raspberry Pi Touch Display 2, 5-inch** in landscape. The module nominally measures 143.4 × 91.46 × 15.9 mm. The rear seat is 144.2 × 92.25 mm. The carved reveal tapers to 137.8 × 85.8 mm, leaving the active touch surface accessible.

1. Print the bezel face down. Check the actual screen before fitting inserts. Use four M3 heat-set inserts with about 3.85–4.0 mm outside diameter and no more than 4.5 mm length. Test your insert in the included gauge.
2. Put the module in from the back. Use thin silicone shims at the perimeter if needed. Tighten the side clamps against the module's outer housing with minimal load and keep their pressure off the active lens. The retainer pattern is 150 × 72 mm. Rotate the second retainer so both ledges face inward and keep the middle of the back open for the power and DSI connectors.
3. Pass the rear section through the 158.4 × 102.3 mm fascia opening. Four M3 flange screws match the 108 × 106.6 mm pattern in the cut file.
4. Mount the **Raspberry Pi 4B** in the front-right service strip with standoffs at the 58 × 49 mm board pattern. Route its correctly specified DSI and power leads through stationary space clear of the door and gantry. Use the Pi's official installation instructions and your preferred KlipperScreen interface. The screen in the visualization is an example.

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

With power disconnected, verify the rotated screen and ribbon cable clearance, gantry and door sweep, full bed travel, pulley heights, stops and the lid mounting. Follow the donor [startup guide](https://docs.vorondesign.com/build/startup/) and the board and heater manufacturers' own instructions. Fit metal anchors and sleeve spacers where a roof attachment passes through glazing. The weight of a loaded feeder transfers to the metal frame. Keep the enclosure trim out of heated and moving hardware.

Mesh, fastener centre, nominal envelope and sliced plate checks passed. The B1 has yet to undergo a physical build, fit test or thermal and motion commissioning.
