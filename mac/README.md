# A380 Night Ops for macOS (Apple silicon)

A native `.app` (Electron 45, arm64) that runs the same scene as the web version (`../a380.html`) with
everything bundled for offline use and no background throttling. Resolution (720p to native Retina) and frame
rate (30, 60 or unlimited) are set in Settings → Graphics; the default is 1080p at 60 fps.

## Install

1. Unzip `A380-Night-Ops-mac-arm64.zip` and drag **A380 Night Ops.app** into Applications.
2. The app is ad-hoc signed but not notarized by Apple, so the first launch is blocked. Either:
   - open it once, then go to **System Settings → Privacy & Security** and click **Open Anyway**, or
   - run in Terminal: `xattr -dr com.apple.quarantine "/Applications/A380 Night Ops.app"`

Requires an Apple silicon Mac (M1 or later) and macOS 12 or newer.

## Build

```sh
cd mac
npm install          # Electron + @electron/packager (pinned)
bash build.sh        # -> dist/A380-Night-Ops-mac-arm64.zip
```

`build.sh` works on macOS or Linux. It wraps `../a380.html` into `web/index.html`, swaps the CDN script tags for
three.js r128 files vendored from npm, copies `../model`, packages for `darwin-arm64`, then ad-hoc signs with
`codesign` (macOS) or [`rcodesign`](https://crates.io/crates/apple-codesign) (elsewhere).

`main.js` serves `web/` from a privileged `app://` scheme so the glTF loader's fetches work, and keeps the GPU
on Chromium's Metal-backed path. `icon.png` is the 1024 px app icon; `make_icon.py` turns it into `.icns`.

## Credits and licences

Aircraft model "Qantas A380" by zairiq-zairiq-123-pixar-cars-bfdi (CC BY 4.0); tug model "GameAsset - Airport
Pushback" by Loïc ALIX (CC BY-NC 4.0, non-commercial only). See `../model/*/license.txt`.
