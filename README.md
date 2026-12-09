# Dingalan Municipal Hall Navigator (prototype)

Interactive 3D wayfinding kiosk for the Dingalan, Aurora Municipal Hall.

- Search for a service or office (cedula, business permit, senior ID, etc.) and follow the red route.
- 3D building with ground and 2nd floor, based on the DPWH architectural plans (Sheets A-3 and A-4).
- Walk-through mode (1st or 3rd person), including climbing the stairs to the 2nd floor.
- Map styles: Auto (day/night), Cartoon, Night, Beach, Watercolor, Clay, High contrast.
- Town map of Dingalan from OpenStreetMap.
- Resets to the start after 1 minute of no use.

## Files

| Path | What it is |
| --- | --- |
| `index.html` | The app (loads three.js from a CDN) |
| `kiosk/navigator.html` | Offline version with three.js inlined, for the kiosk |
| `kiosk/*.bat` | Install, start and remove kiosk mode on Windows |
| `kiosk/BASAHIN-MUNA.txt` | Kiosk setup notes |
| `3d/Dingalan-Munisipyo-3D.glb` | 3D export of the building for Blender |

## Run

Open `index.html` (or `kiosk/navigator.html` offline) in Chrome or Edge.
For a kiosk PC, copy the `kiosk` folder and run `I-install-Kiosk.bat`.

## Notes

- Office requirements and hours are sample data; confirm with each office.
- Map data © OpenStreetMap contributors (ODbL).
- The walking character model's license should be confirmed before public use.
