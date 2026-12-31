# MarauTech SM1 · Solar Mesh Rev B

A two-layer power carrier for a **separate 3.3 V mesh radio**. Use an Adafruit BQ25185 3.3 V buck breakout for solar and USB-C charging. An optional INA219 measures node current. Bridge JP1 instead for a lower-cost build.

[Project page and runtime calculator](https://marautech.github.io/SM1/) · [Assembly guide](https://marautech.github.io/SM1/guide.html) · [Instrukcja po polsku](INSTRUKCJA.md) · [Verification](TESTS.md)

![Top view before copper fill](docs/sm1.svg)

## Hardware

| Item | File |
| --- | --- |
| EasyEDA Pro 3.2.209 | [Native project copy](hardware/MarauTech-SM1-B.eprj2) |
| Fabrication | [Gerbers and drills](hardware/SM1-RevB-Gerber.zip) |
| Parts and pin order | [BOM](hardware/BOM.csv) |
| Editable source | [Schematic](hardware/SM1.sch) · [PCB](hardware/SM1.brd) · [EAGLE import ZIP](hardware/MarauTech-SM1-B.zip) |
| Optional external USB test reader | [ESPHome for XIAO ESP32-S3](firmware/sm1.yaml) |

Rev B is 81.28 × 53.34 mm. Four 3.2 mm holes have centers 5.08 mm from each adjacent edge. The mounting pattern is 71.12 × 43.18 mm. Use two-layer FR-4, 1.6 mm nominal, 1 oz copper, standard green mask and white legend. The drawings show the carrier before GND fills. Only the Gerber archive goes to the bare-board fabricator.

**Prototype status.** DRC passed in EasyEDA. No bench or outdoor tests have been completed. The board requires the specified charger module, a suitable pack and a compatible external load. The carrier contains no radio, MCU or independent battery protection. Solar input regulation is not full MPPT. The module provides USB-C, the battery connector and charging logic. No fixed battery lifetime, weather resistance or continuous load rating is claimed.

## Wiring

Read left to right with the branding upright. J1 takes GND and nominal 6 V solar positive. J2 exposes GND and nominal 3.3 V after the optional measurement path. J3 carries ground, half battery voltage, SCL, SDA. U1 VIN faces left. U2 VCC faces left. Close JP1 only when bypassing U2. JP2 closes to disable the regulator and does not isolate the pack. Confirm the pack charge limits and connector polarity in the [guide](https://marautech.github.io/SM1/guide.html) before applying power.

## Development

The board itself requires no firmware. With the optional external reader, use Python 3.12 and ESPHome 2026.12.3. Run `python -m esphome compile firmware/sm1.yaml` and use the reader's USB port for logs. This configuration is separate from the radio's mesh firmware.

To regenerate the EAGLE sources use Python 3.12 with Shapely 2. Run `python tools/board.py`, `python tools/export.py`, then `python tools/preview.py`. The latter produces a vector illustration with approximate lettering. Import the generated ZIP into a new EasyEDA project, synchronize channel IDs from the schematic, set Keep Island to No on both GND zones and rebuild both pours. Recheck DRC and export the native project and Gerbers after any edit. The repository copy has its local user fields cleared. Run `node tools/site.cjs` to refresh downloads and test the site before publishing from main /docs.

## Module references

Pin positions were checked against [Adafruit BQ25185 with 3.3 V output](https://github.com/adafruit/Adafruit-bq25185-with-3.3V-Buck-PCB) and [INA219 STEMMA QT](https://github.com/adafruit/Adafruit-INA219-Current-Sensor-PCB). The carrier uses its own footprints. Confirm physical fit against your purchased revisions.

[MarauTech FC4](https://marautech.github.io/FC4/) · No redistribution license has been selected for this prototype.
