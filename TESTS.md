# SM1 Rev B verification

## Digital checks

- [x] Source router checked connectivity and 0.20 mm different-net clearance before pouring copper. 13 references, 14 nets, 53 routed segments, 10 GND stitching vias.
- [x] Both pours rebuilt with isolated islands disabled. EasyEDA Pro 3.2.209 DRC showed All (0) twice, including during export.
- [x] Gerber outline 81.28 × 53.34 mm. Non-plated 3.2 mm holes at x = 5.08 and 76.20 mm, y = 5.08 and 48.26 mm.
- [x] ESPHome 2026.12.3 compiled the optional USB bench reader. No hardware flashed.

## Physical tests pending

Record the build date, module revisions, pack and panel specifications, ambient temperature, measurement equipment and results. Use a current-limited source and a dummy load before connecting the radio.

| Test | Acceptance criterion | Result |
| --- | --- | --- |
| Fit | Compare a 1:1 print with actual U1 and U2 rows, battery plug, mounting hardware, USB clearance and cables. | Pending |
| Unpowered | Confirm polarity, no rail shorts, and correct jumper behavior. | Pending |
| Power | Verify output with USB alone and a bench source at J1 separately. Confirm voltage after D1 under load. | Pending |
| Shutdown | JP2 grounds EN and removes regulated output after C2 discharges. Confirm no backfeed from the reader. | Pending |
| Meter | Compare Vbat and node current with calibrated instruments. Confirm correct sign and voltage loss at the shunt. | Pending |
| Battery | Verify polarity, charge limits and independent temperature and undervoltage protection against cell specifications. | Pending |
| Load | Check voltage droop and regulator temperature at transmit peaks, weak sunlight and minimum pack voltage. Confirm radio restarts after brownout. | Pending |
| Runtime | Log pack current, nighttime reserve and recovery after sunrise in the actual enclosure. | Pending |

DRC does not establish a safe operating envelope. Stop on abnormal heating or unexpected measurements.
