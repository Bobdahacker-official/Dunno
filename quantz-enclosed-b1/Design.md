# Quantz Enclosed B1 exterior design

Revision 4 uses matching graphite panels and a Charcoal front. The control band and smoked glazing share the same face plane, divided by a 3 mm seam. The recessed pull sits in the right edge of the door and fastens from behind. Its 72 mm finger opening has an undercut lip and a smooth face-down print surface. The opaque door mask hides the hinge fasteners and keeps the wider glazing field clear.

The render uses an aluminum surface with broad reflections, a smoked glazing material and a neutral studio floor. The product views use the fabricated panel geometry and the printed parts. The screen UI and purchased electronics are shown as assembly references.

## Reference review

The review used all of the supplied product and workshop images, 69 targeted Exa and web searches, and a separate Exa synthesis run. The references informed the proportions, component placement and access details.

| Reference | Applied to the B1 |
| --- | --- |
| P2S straight-on and front-right images | Use the formed sides and dark front as two continuous surfaces. The right-aligned display and 24 mm rolled front corners give the B1 its own proportions. [Official P2S product images](https://bambulab.com/en-us/p2s) |
| H2S and H2C frames and screen close-up | Keep the screen in a recessed dark opening, with space behind it for the actual module and connectors. Extend the single smoked door almost to the plinth. [H2S](https://bambulab.com/en-us/h2s) · [H2C](https://bambulab.com/en-us/h2c) |
| H3C and the AMS product images | Treat the smoked lid and raised feeder as separate units. The removable lid seats against a silicone gasket. The feeder dock bolts directly to the frame outside the lid footprint. [H3C](https://bambulab.com/en-us/h3c) · [AMS 2 Pro](https://us.store.bambulab.com/products/ams-2-pro) |
| Workshop row and black Quantz reference | Use a dark mounting border to hide glazing attachments. Keep the full-width aluminum sides calm and leave cable access at the rear. The large viewing field exposes the toolhead and bed. [Prusa CORE One+ serviceable steel enclosure](https://www.prusa3d.com/p/3d-printers/for-makers/prusa-core-one/) |
| Top, window and door details | Make the roof collar a continuous piece, conceal mechanical fasteners toward the back and keep the door hardware accessible with the door open. [Vitsœ design principles](https://www.vitsoe.com/us/about/good-design) · [Southco concealed hinges](https://southco.com/en_us_int/hinges/embedded-hinges/st-constant-torque-embedded-hinges) |

## From references to fabrication

- Each 1.5 mm side wrap has a 22.5 mm inside radius. The formed STEP controls the finished dimensions. The flat DXFs show bend tangents and start with K=0.42. Confirm bend allowance and minimum flange with the selected fabricator's tooling. [Protolabs sheet-metal enclosures](https://www.protolabs.com/resources/design-tips/designing-sheet-metal-enclosures/) · [SendCutSend bending design guidance](https://sendcutsend.com/guidelines/bend-deformation/)
- The default shell includes the aluminum roof collar and its 292 × 369 mm access opening. The option uses a 308 × 396 × 4 mm tinted polycarbonate cover, an independent gasket and four M4 shoulder or thumb fasteners. Ø6.2 mm holes give the lid some room to expand. Select washers and fastener pressure for the sheet you buy. [Plaskolite polycarbonate fabrication](https://plaskolite.com/docs/default-source/fab/fab015_tuf_en.pdf)
- The original AMS and AMS 2 Pro sit on an independent metal dock. AMS Lite remains on its own stand. Use the feeder manufacturer's stated operating, lid and tube clearances. Automatic feeding uses the documented third-party bridge and cutter setup. [Original AMS](https://us.store.bambulab.com/products/ams-multicolor-printing) · [AMS Lite](https://us.store.bambulab.com/products/ams-lite) · [AMS 2 Pro installation](https://wiki.bambulab.com/en/ams-2-pro/manual/intro-and-connection-guide)
- The optical cut and tapered physical seat are sized for the landscape Raspberry Pi Touch Display 2, 5-inch. The full render shows example software. [Raspberry Pi 5-inch mechanical drawings](https://pip-assets.raspberrypi.com/categories/1083-raspberry-pi-touch-display-2/documents/RP-010430-MM-3-touch-display-2-5-inch-product-brief.pdf)
