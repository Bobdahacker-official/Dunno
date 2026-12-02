# Design research

| Platform | Feature checked | Quantz design decision |
| --- | --- | --- |
| Voron 0.2r1 | Compact 120 mm CoreXY using 1515 extrusion and a Z-moving bed | Used as the intact motion system for Box 120 and OpenFrame 120. |
| Voron Trident 250 | Fixed overhead CoreXY, three driven Z points | Used for Box 250 Service, with a separate front control fascia and rear fan mount. |
| Voron 2.4r2 350 | Four independently driven Z belts, stationary bed | Used for OpenFrame 350 and Box 350 Max. The configuration and hardware BOM must match the 350 mm size. |
| Voron Switchwire | CoreXZ motion and a Y-moving bed | Used for OpenFrame 250. The accessory wing is outside the moving bed reserve. |
| DraftShift StealthChanger | Detachable toolheads, modular docks, door buffer and umbilical clearance | Defined the five-tool upgrade path and the tall Box 350 Max enclosure. |
| Rat Rig V-Core 4.1 | One machine family with CoreXY, Hybrid and IDEX paths | Considered as an alternative multi-material architecture. The Box 350 uses independent parked heads via StealthChanger. |
| Bambu Lab H2D and H3C | Dual-nozzle and tool changer features | Informed the feature comparison. No Bambu hardware or shell is used as a donor. |
| Bambu Lab A1 mini and P1S | Print bed and printer profile differences | All six Quantz part sets are segmented and digitally sliced on both machines. |

Sources: [Voron hardware and motion architectures](https://docs.vorondesign.com/hardware.html) ·
[Voron mechanical build manuals](https://docs.vorondesign.com/build/mechanical/) ·
[Voron kit sourcing](https://docs.vorondesign.com/sourcing.html) ·
[LDO Voron 2.4 350 BOM](https://docs.ldomotors.com/en/voron/voron2/350_BOM/Rev_D%2B) ·
[DraftShift supported toolheads](https://stealthchanger.com/hardware/toolheads/) ·
[DraftShift tophat](https://stealthchanger.com/hardware/tophat/) ·
[Rat Rig V-Core 4.1](https://ratrig.com/products/rat-rig-v-core-4-1) ·
[Bambu Lab H2D](https://blog.bambulab.com/bambu-lab-launches-h2d-to-rethink-personal-manufacturing/) ·
[Bambu Lab H3C](https://blog.bambulab.com/tool-changer-game-changer-bambu-lab-presents-h3c-the-defining-new-generation-of-3d-printers/) ·
[Klipper documentation](https://www.klipper3d.org/Config_Reference.html).
