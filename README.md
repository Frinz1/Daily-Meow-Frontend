# Daily Meow — Frontend (`Flutter + Dart`)

Independent mobile client repository for **Daily Meow: Habit Quest** (`https://github.com/Frinz1/Daily-Meow-Frontend`).

## Contents
- `env/dev.example.json` & `env/prod.example.json` — Public/publishable client config templates (**never put `service_role` or secret keys here!**)
- `PRODUCT.md` — ICP, positioning, core loop, store compliance & PostHog gates
- `DESIGN.md` — WCAG 2.1 AA/AAA color tokens, offline `Lora` + `Nunito Sans` type scale, components & a11y checklist
- `ASSET_ART_BIBLE.md` — Exact `30` visual/motion + `4` SFX asset manifest & `#080D2B` alpha QA rules

## Related Repo
- Backend (Supabase / PostgreSQL): `https://github.com/Frinz1/Daily-Meow-Backend`

## Local Setup (Once Flutter Project Is Scaffolded)
```powershell
copy env\dev.example.json env\dev.json
# Fill ONLY public dev URL + publishable key (never service_role!)
flutter pub get
flutter run --dart-define-from-file=env/dev.json
```
