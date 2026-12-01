#!/usr/bin/env bash
# Builds "A380 Night Ops.app" for macOS arm64 into mac/dist/ (works on Linux or macOS).
#   1. web/: the scene (../a380.html wrapped as a page), three.js r128 + examples vendored locally, the models
#   2. packages it with Electron for darwin-arm64
#   3. ad-hoc signs the bundle (codesign on macOS, rcodesign elsewhere) and zips it
set -euo pipefail
cd "$(dirname "$0")"
rm -rf web dist && mkdir -p web/vendor build
[ -d node_modules/@electron/packager ] || npm install --no-audit --no-fund
# three.js r128 from the npm registry (same files the web version loads from the CDNs)
if [ ! -d build/three ]; then (cd build && npm pack three@0.128.0 --silent >/dev/null && mkdir three && tar -xzf three-0.128.0.tgz -C three && rm three-0.128.0.tgz); fi
T=build/three/package
cp "$T/build/three.min.js" web/vendor/
for f in controls/OrbitControls shaders/CopyShader shaders/LuminosityHighPassShader postprocessing/EffectComposer \
         postprocessing/RenderPass postprocessing/ShaderPass postprocessing/UnrealBloomPass loaders/GLTFLoader; do
  mkdir -p "web/vendor/$(dirname $f)"; cp "$T/examples/js/$f.js" "web/vendor/$f.js"; done
cp -r ../model web/model
{ printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1">\n<title>A380 Night Ops</title>\n<style>body{margin:0;background:#080809}[hidden]{display:none!important}</style>\n</head>\n<body>\n'
  sed -e 's#https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js#vendor/three.min.js#' \
      -e 's#https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/#vendor/#' \
      -e 's#const DPR_MAX = Math.min(window.devicePixelRatio || 1, 1.5);#const DPR_MAX = Math.min(window.devicePixelRatio || 1, 2);   // native build: full Retina#' ../a380.html
  printf '\n</body>\n</html>\n'; } > web/index.html
grep -q 'cdn\.' web/index.html && { echo "CDN reference left in web/index.html"; exit 1; } || true
[ -f build/icon.icns ] || python3 make_icon.py build/icon.icns
npx --no-install electron-packager . "A380 Night Ops" --platform=darwin --arch=arm64 --electron-version=45.3.2 \
  --out=dist --overwrite --icon=build/icon.icns --app-bundle-id=app.funapp.a380nightops --app-category-type=public.app-category.simulation-games \
  --ignore='^/(build|dist|node_modules|build\.sh|make_icon\.py|README\.md)($|/)' --asar
APP="dist/A380 Night Ops-darwin-arm64/A380 Night Ops.app"
if command -v codesign >/dev/null; then codesign --force --deep --sign - "$APP";
elif command -v rcodesign >/dev/null; then rcodesign sign "$APP";
else echo "WARNING: no codesign/rcodesign found; the app will need ad-hoc signing on the Mac (see README)"; fi
(cd "dist/A380 Night Ops-darwin-arm64" && rm -f ../A380-Night-Ops-mac-arm64.zip && zip -qry ../A380-Night-Ops-mac-arm64.zip "A380 Night Ops.app")
echo "Built: mac/dist/A380-Night-Ops-mac-arm64.zip"
