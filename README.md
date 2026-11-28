# A380 Night Ops

A browser-based 3D night scene: a procedurally modelled Airbus A380 on runway 09, built with Three.js (r128) loaded from a CDN. There's no build step.

Open `index.html` in a browser, or serve the folder with any static host (for example GitHub Pages). `a380.html` is the same page without the outer document tags, used for publishing as a Claude artifact.

## Controls
- **Flight:** Take off · Land (joins the circuit, flies the 3° ILS, lands and taxis to stand 21) · Taxi to gate
- **Ground handling (at stand 21):** Jet bridges (U1L + M2L) · Escape slides · Catering high-loader (M5R) · Baggage (container loader + LD3 dolly train) · Pushback tug
- **View:** Chase / Gate / Runway / Tower; drag to orbit, scroll to zoom. Sim rate 1×/2×/4×.

## Lighting and markings (runway 09)
ICAO-style threshold stripes, designators, touchdown zone and aiming point markings, plus centreline and side stripes. Lights include:
- edge lights that turn yellow for the last 600 m
- colour-coded centreline lights
- touchdown zone barrettes
- green threshold and red end lights
- a 900 m approach lighting system with sequenced flashers
- a PAPI that responds to the camera's angle
- blue/green taxiway lights, stop bars and wig-wag guard lights

The A380 shows navigation lights, double-flash strobes, beacons, logo lights, landing and taxi lights, and glowing cabin windows.
