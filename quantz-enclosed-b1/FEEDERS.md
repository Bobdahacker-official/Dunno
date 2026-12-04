# Four B1 feeder versions

Choose a build version for the B1. The Bambu 3MFs are for the **printer that makes its parts**. The completed B1 runs the separate Voron/Klipper system.

| B1 version | Printable and cut parts | Feed path |
| --- | --- | --- |
| No AMS | Two 608 bearing plates, collars, one-lane bulkhead and the metal saddle layout | Passive direct feed on a metal 8 mm axle and two purchased 608 bearings. Sized for a reel up to Ø200 × 72 mm. Use a calibrated pause and resume for manual swaps. |
| AMS Lite | Four bench-tray keepers, a 423 × 252 mm tray template and four labelled PTFE openings | Keep the factory stand outside the cabinet. Use a dedicated BridgeBox, AFC and a four-to-one splitter near the extruder for automatic changes. Fit a cutter and the sensing arrangement required by the bridge and toolhead. |
| Original AMS | Four adjustable tray stops, a 380 × 360 mm metal roof tray and a two-hole feed panel | The published 368 × 283 mm footprint sits on its original feet. Retain the factory buffer and use a supported Klipper bridge. |
| AMS 2 Pro | Wider stop recesses, the same size metal roof tray and a dedicated bulkhead with a Ø16.4 mm accessory gland | Sized around the published 372 × 280 mm envelope. Retain the factory buffer, the factory ventilation and the feeder's rated power adapter if using drying. |

## Physical setup

- **No AMS.** Fit the 608s to the bearing plates and bolt the carriers to the horizontal rails on the separate rear bench rack. Use a stable bench and secure the rear deck with the four mounting holes. Allow about 260 mm behind the cabinet for the rack and line bend. Install the reel with its compatible hub adapters so the flanges cannot rub during travel.
- **AMS Lite.** Set the factory stand on the measured metal tray. Slide the keepers to the actual factory feet and then drill the stand pattern. The printed parts accommodate the stand position independently of the reel diameter. Keep the tubes outside the door sweep.
- **Original and Pro.** Secure four 8 mm metal spacers with through-M5 fasteners at the outer top-collar holes. These are separate from the cover fasteners. The spacers bear on the collar and frame so the shelf sits above the optional glazing. Fit the front valance with three M4 offset tabs to the front beam. Leave the rear and sides open for feeder access. Use the metal roof tray for all weight and independent frame restraints where needed. Adjust the printed stops against the actual housing. Check lid swing and rear plug and tube clearance before locking the stops.

## Automatic change setup

- [BridgeBox with AFC](https://github.com/J0eB0l/BridgeBox) lists stock AMS Lite, AMS 1 and AMS 2 Pro support. Enclosed units keep their stock filament buffer. Each Lite uses a dedicated bridge and four independent tubes until the splitter. Follow the current bridge and [AFC software](https://github.com/AFCProject/AFC-Klipper-Add-On) installation guide.
- [OpenAMS with Cortex Bridge](https://openams.si-forge.com/en/0ams/before-you-start) is another documented path for original AMS and AMS 2 Pro. It requires its listed stock buffer, spring, electronics and a filament cutter.
- The stock V0 Mini Stealthburner lacks a cutter. The build path for automatic variants uses a compatible V0 cutter-equipped toolhead, such as the [Dragon Burner cutter](https://github.com/chirpy2605/voron/tree/main/V0/Dragon_Burner_Cutter), paired with the correct extruder, hotend and sensor hardware. Commission one tube first and check the actual cutter actuation, end stops, purge and travel before enabling automatic changes. Toolchange coordinates and pin definitions depend on the chosen hardware.

The adapter parts were digitally verified. Bridge support comes from those projects' hardware documentation. No B1 feeder has been physically commissioned.

[AMS Lite specifications](https://bambulab-us.myshopify.com/products/ams-lite) · [Original AMS specifications](https://bambulab-us.myshopify.com/products/ams-multicolor-printing) · [Official AMS 2 Pro spec sheet](https://store.bblcdn.com/s3/default/02bc9c24b207476a9608a314b8039509/AMS_2_Pro-EN.pdf)
