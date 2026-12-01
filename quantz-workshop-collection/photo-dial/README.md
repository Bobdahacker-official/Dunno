# Quantz Photo Dial

![CAD assembly illustration for Quantz Photo Dial](Quantz-Photo-Dial-CAD.jpg)

*CAD assembly illustration. Physical testing is pending.*

A hand-turned **122 mm-class indexed photo platform** for small parts and product close-ups. It combines a engraved dial with 24 major marks, 48 intermediate marks, segmented concentric registration grooves and a softly scalloped rim, a hollow pedestal around a 608 bearing, three repositionable fixture clamps, and two rear support blocks for a sweep card. The open ribbed base clears the table perimeter and carries four mounting points. Its assembled footprint, including the two rear supports, is about **136 × 154 mm**. A fixed engraved pointer sits just ahead of the dial.

## Parts and hardware

| Item | Quantity | Detail |
| --- | ---: | --- |
| Printed base and dial | 1 each | The base holds the bearing and the rear sweep supports. |
| Printed axle spacer | 2 | Separate the rotating assembly from the outer race and bearing shield. |
| Printed prop clamp | 3 | Slotted, rounded shoe with a swept upright and three grip dimples. |
| Printed sweep support | 2 | 2.4 mm card slot. |
| 608 bearing | 1 | 8 × 22 × 7 mm. |
| M8 × 20 low-profile button head bolt and M8 jam nut | 1 each | Bolt head up to about 15.5 mm wide and 4.4 mm tall. Use a jam nut about 4 mm tall. |
| M3 machine screws and matching standard hex nuts | 3–6 sets | Up to six fixture locations. Usually M3 × 8 mm works with the illustrated clamps. |
| M4 machine screws, washers and nuts | 2 sets | Hold the rear supports through the matching slots. Use slim heads up to 8 mm in diameter and 3 mm high. M4 × 12–14 mm suits the illustrated assembly. |
| Thin matte card | 1 | Form a gentle curve. Use approximately 0.8–2 mm card. |

## Assembly

1. Press the 608 into the pedestal from above until it meets the shoulder. The nominal bore is 22.35 mm. Keep the bearing square and check the races turn freely.
2. Press the M3 nuts into the six underside pockets before fitting the axle. Slip the low-profile M8 bolt down through the dial, upper spacer, bearing and lower spacer. Thread the thin jam nut from below through the 17.5 mm opening. The nut should stay inside the bottom plane. Snug it against the spacers and check that the dial turns without the spacers rubbing the bearing shield.
3. Move each clamp in its slot and use a screw from above. The fixed holes sit on a 60 mm pitch circle. Keep screws clear of the surrounding base.
4. Insert the two M4 screws from underneath. Their heads sit flush in the base recesses. Fasten the rear supports from above and slide in the card. If needed, choose a thin card that bows smoothly toward the object. Keep it clear of the turning dial.
5. Rotate by hand, aligning each 15° mark with the fixed pointer. The engravings support repeatable visual indexing. Use them as a reading scale.

The digital checks include the nominal bearing and shaft fits, and clearance between the dial, fixture clamps, pedestal and rear supports.

## Files and verified print layout

- [Quantz-Photo-Dial-A1-mini.3mf](Quantz-Photo-Dial-A1-mini.3mf) opens on the Bambu Lab A1 mini with a 0.4 mm nozzle. The profile uses black PLA, 0.20 mm layers, three walls and 15% infill, with supports off.
- [Quantz-Photo-Dial-Print-Pack.zip](Quantz-Photo-Dial-Print-Pack.zip) includes this guide, all individually oriented STLs, editable OpenSCAD files, a 3D assembly reference, the same 3MF, and a digital verification report. Select your own printer and filament in your slicer when importing STLs.
- Use the quantities in the table. Dimensions are the mesh bounding boxes in print orientation, in millimetres.

| STL | Copies | Print dimensions |
| --- | ---: | --- |
| `base.stl` | 1 | 136 × 150 × 16 |
| `dial.stl` | 1 | 121.89 × 121.89 × 8 |
| `axle-spacer.stl` | 2 | 12 × 12 × 2.6 |
| `prop-clamp.stl` | 3 | 35 × 15 × 14.85 |
| `sweep-support.stl` | 2 | 34 × 26 × 22.91 |

All 5 distinct STL meshes passed single-solid, winding and manifold checks. The assembly and nominal hardware clearance checks covered 38 pairs. The released A1 mini project was reopened and sliced in Bambu Studio, and the same meshes were sliced on the P1S 0.4 mm profile. Both completed with supports off.

The A1 mini project has 2 plates. Its reference estimate for all shown copies is **3 h 44 min and 110 g of PLA**. Time, mass, fit and surface finish can vary with the printer, settings and material.
