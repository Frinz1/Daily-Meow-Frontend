# Daily Meow Bundled Assets Guide

See `../ASSET_ART_BIBLE.md` for the full `30` visual/motion + `4` SFX manifest.

- `fonts/` — Bundle OFL **`Lora`** + **`Nunito Sans`** `.ttf` files here (*no runtime HTTP font fetch!*).
- `lottie/` — `fx_confetti.json`, `fx_levelup_ring.json`, `fx_sparkle.json` (`<40 KB` each).
- `audio/` — `sfx_tap.mp3`, `sfx_complete.mp3`, `sfx_coin.mp3`, `sfx_levelup.mp3` (`<30 KB` each).
- `images/` — Optional tiny local fallback thumbnails only. Heavy painted WebP poses, icons, overlays, and region maps belong on **Cloudflare R2 (`$0` egress)**!

## Enable in `pubspec.yaml` Once Files Are Added
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/lottie/
    - assets/audio/
  fonts:
    - family: Lora
      fonts:
        - asset: assets/fonts/Lora-SemiBold.ttf
          weight: 600
    - family: NunitoSans
      fonts:
        - asset: assets/fonts/NunitoSans-Regular.ttf
          weight: 400
        - asset: assets/fonts/NunitoSans-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/NunitoSans-Bold.ttf
          weight: 700
        - asset: assets/fonts/NunitoSans-ExtraBold.ttf
          weight: 800
```
