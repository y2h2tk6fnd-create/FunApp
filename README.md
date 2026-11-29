# A380 Night Ops

A browser-based 3D night scene: an Airbus A380 on runway 09, built with Three.js (r128) loaded from a CDN. There's no build step.

Serve the folder with any static web server and open `index.html` (opening the file directly from disk won't work, because the browser blocks loading the model that way). GitHub Pages works too. `a380.html` is the same page without the outer document tags, used for publishing as a Claude artifact.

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

## Aircraft model and credit
This work is based on ["Qantas A380"](https://sketchfab.com/3d-models/qantas-a380-a502bd0e1d044b06b63597d00309bb56) by [zairiq-zairiq-123-pixar-cars-bfdi](https://sketchfab.com/zairiqzairiqpixarcarsbfdi), licensed under [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/). See `model/license.txt`.

Changes made to the model:
- scaled ×1.385 to real A380 dimensions (72.7 m long, 79.8 m span)
- binary buffer embedded into `model/a380.gltf.json`
- landing gear split into nose, port and starboard groups so it can retract
- livery graded to matte charcoal by a straight per-texel colour mapping in a shader on the original texture (`model/textures/a380_livery.png`) so it stays sharp; the livery's red keeps its hue
- engine fans, aft flap-track fairings and gear bay doors cut out and animated
- fuselage-side UVs smoothed (polynomial fit, <1.5 px change) to remove texture kinks across irregular triangles; bicubic magnification with antialiased lettering edges in close-ups
- the model's own ailerons, spoilers, flaps, elevators and rudder cut out and hinged on their measured hinge lines
- passenger and cargo doors rebuilt as curved shells sampled from the fuselage surface
- glowing cabin-window panes placed over the painted windows (positions measured from the texture), with the cockpit left dark

## Pushback tug model and credit
This work is based on ["GameAsset - Airport Pushback"](https://sketchfab.com/3d-models/gameasset-airport-pushback-b7fce88407db486fa9a082042424c15f) by [Loïc ALIX](https://sketchfab.com/loic.alix), licensed under [CC BY-NC 4.0](http://creativecommons.org/licenses/by-nc/4.0/) (non-commercial use only). See `model/tug/license.txt`.

Changes made to the tug model:
- kept only the highest-detail version (LOD0)
- embedded the geometry into `model/tug/tug.gltf.json`
- textures downscaled to 1024 px JPEG

Because of this licence, the project as a whole must not be used commercially while the tug model is included.
