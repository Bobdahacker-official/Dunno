# Quantz Spool Station

![CAD assembly illustration for Quantz Spool Station](Quantz-Spool-Station-CAD.jpg)

*CAD assembly illustration. Physical testing is pending.*

An open, serviceable roller cradle for a filament spool. Two lift-out roller assemblies rest in removable, curved truss cheeks above a hollow two-web base. The spool runs on its flanges. The turned roller profile uses shallow, closely spaced circumferential grooves, rounded shoulders, and tapered bearing entries. The rollers print upright. Base footprint is **146 × 134 mm**.

## Parts and hardware

| Item | Quantity | Detail |
| --- | ---: | --- |
| Printed base | 1 | Curved end profiles, two locating pockets per side, open relief webs, and optional 4.4 mm bench fixing holes. |
| Printed cheek | 2 | Curved truss side plate with axle saddles and two locating tabs. |
| Printed roller | 2 | 107 mm long, 35 mm outside diameter, bearing pockets at both ends. |
| Standard 608 bearings | 4 | 8 × 22 × 7 mm. |
| Straight 8 mm axle, roughly 140 mm long | 2 | Use a smooth 8 mm bearing journal and compatible retainers at the ends. |
| Matching retainers and washers | 4 sets | Choose hardware whose washers can bear on the inner race without rubbing the outer race. |

The spool footprint should lie well within the 107 mm roller surface. The initial fit envelope is 190–220 mm flange diameter and up to 82 mm outside width. Confirm that both flange edges sit securely on the two rollers before feeding filament. Axle centres are 84 mm apart with their centres 38 mm above the bench.

## Assembly

1. Seat the four bearings into the roller ends. The pockets have 22.35 mm nominal bores and lead-ins, with shoulders that stop the bearings. If a bore is loose on your printer, adjust the pocket diameter in the source or use a removable thin shim around the outer race. Keep the rollers concentric.
2. Slide an axle through both bearings. Set its end retainers so the assembly stays centred but rotates freely, with no side load on the bearings.
3. Lower both cheeks into the base. The tabs have 0.35 mm nominal lateral clearance on each side of the matching locating pocket. Drop the assembled shafts into the open saddles.
4. Lower the spool centrally onto the rollers and test feeding by hand. A straight filament path helps keep the spool centred. Fix the base to the bench if the assembly tends to move during feeding.

The digital checks use nominal 608 bearing and 8 mm shaft envelopes. Spool tracking and noise need a physical test.

## Files and verified print layout

- [Quantz-Spool-Station-A1-mini.3mf](Quantz-Spool-Station-A1-mini.3mf) opens on the Bambu Lab A1 mini with a 0.4 mm nozzle. The profile uses black PLA, 0.20 mm layers, three walls and 15% infill, with supports off.
- [Quantz-Spool-Station-Print-Pack.zip](Quantz-Spool-Station-Print-Pack.zip) includes this guide, all individually oriented STLs, editable OpenSCAD files, a 3D assembly reference, the same 3MF, and a digital verification report. Select your own printer and filament in your slicer when importing STLs.
- Use the quantities in the table. Dimensions are the mesh bounding boxes in print orientation, in millimetres.

| STL | Copies | Print dimensions |
| --- | ---: | --- |
| `base.stl` | 1 | 146 × 134 × 14.02 |
| `cheek.stl` | 2 | 106 × 41.1 × 8 |
| `roller.stl` | 2 | 35 × 35 × 107 |

All 3 distinct STL meshes passed single-solid, winding and manifold checks. The assembly and nominal hardware clearance checks covered 18 pairs. The released A1 mini project was reopened and sliced in Bambu Studio, and the same meshes were sliced on the P1S 0.4 mm profile. Both completed with supports off.

The A1 mini project has 2 plates. Its reference estimate for all shown copies is **5 h 32 min and 183 g of PLA**. Time, mass, fit and surface finish can vary with the printer, settings and material.
