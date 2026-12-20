# DESIGN.md — Daily Meow Design System

> Authoritative visual, typography, motion, accessibility, and component spec for **Daily Meow: Habit Quest** (Flutter implementation reference).  
> **Mode:** **Dark-only MVP** · **`Operate`** (core app chrome) + **`Experience`** (Onboarding, Story Reader, Journey Map, Milestone Celebration).  
> **Brief wins rule:** Preserves the pinned nocturnal navy + purple + warm gold storybook palette while enforcing **WCAG 2.1 AA/AAA** contrast and `/taste` visual restraint.  
> **All contrast ratios below were locally computed via Python.**

---

## 1. Visual Soul & Restraint Rules

- **Aesthetic:** *Midnight Storybook Sanctuary* — cozy deep-indigo night sky, warm lantern-gold rewards, clean rounded cards with subtle hairline top light reflection (`specularTop`), crisp hand-painted storybook illustrations with dark-indigo/brown contours.
- **60-30-10 Color Balance:**
  - **60% Canvas:** `#080D2B` (`bg`)
  - **30% Structural Surfaces:** `#141C48` (`surface`) & `#202957` (`elevated`) separated by `borderSubtle`
  - **10% Focal Accents:** `#8B42D6` (`primary` CTAs), `#4269D8` (`secondary`), `#F2C56B` (`gold` rewards & milestones)
- **Anti-Slop Bans:**
  - No neon outer glows everywhere (soft warm aura reserved strictly for Level-Up, Story unlock, and Region claims).
  - No muddy full-width purple-to-cyan gradients on every quest card.
  - Max **1–2 badges per card** (demote secondary info to muted inline metadata).
  - Zero emoji icons in nav, headers, buttons, or empty states — use **`lucide_icons_flutter`** (or `phosphor_flutter`).

---

## 2. Color Tokens & Verified WCAG 2.1 Contrast Table

```dart
abstract final class DailyMeowColors {
  // Surfaces
  static const bg            = Color(0xFF080D2B); // Main canvas
  static const surface       = Color(0xFF141C48); // Cards / panels
  static const elevated      = Color(0xFF202957); // Sheets / modals / nested pills
  static const scrim         = Color(0xB8040716); // rgba(4,7,22,0.72) modal backdrop

  // Borders & Specular Sheen
  static const borderSubtle  = Color(0x1AF7F3FF); // rgba(247,243,255,0.10)
  static const borderStrong  = Color(0x33F7F3FF); // rgba(247,243,255,0.20)
  static const borderGold    = Color(0x47F2C56B); // rgba(242,197,107,0.28)
  static const specularTop   = Color(0x1AFFFFFF); // rgba(255,255,255,0.10)

  // Text
  static const text          = Color(0xFFF7F3FF); // Primary text
  static const muted         = Color(0xFFA7A8C4); // Supporting text
  static const white         = Color(0xFFFFFFFF); // Secondary/Primary btn text

  // Brand & Semantic Fills + Dark-Surface Text Variants
  static const primary           = Color(0xFF8B42D6); // Filled primary buttons
  static const primaryTextOnDark = Color(0xFFB784F5); // Purple links/labels on dark
  static const secondary         = Color(0xFF4269D8); // Filled secondary buttons
  static const secondaryTextOnDark = Color(0xFF7EA2F8); // Blue links/labels on dark

  // Rewards & Status
  static const gold          = Color(0xFFF2C56B); // Rewards, XP bar glow, milestones
  static const onGold        = Color(0xFF080D2B); // Ink ON Gold fills
  static const success       = Color(0xFF46C98A); // Completed check / active dot
  static const onSuccess     = Color(0xFF080D2B); // Ink ON Success fills
  static const danger        = Color(0xFFEF5A72); // Destructive / delete / errors
  static const warning       = Color(0xFFF5A642); // Offline / soft-cap notice
  static const info          = Color(0xFF66B2FF); // Informational tips

  // Rarity (ALWAYS paired with text label + distinct icon shape!)
  static const rarityCommon   = Color(0xFFA7A8C4); // Circle dot
  static const rarityUncommon = Color(0xFF46C98A); // Diamond
  static const rarityRare     = Color(0xFF7EA2F8); // 4-point star
  static const rarityEpic     = Color(0xFFC694FF); // Crown / sparkle
}
```

| Pair | Ratio | Status | Hard Rule |
|---|---|---|---|
| `text` on `bg / surface / elevated` | `17.43 / 14.91 / 12.68:1` | ✅ AAA | Safe everywhere |
| `muted` on `bg / surface / elevated` | `8.20 / 7.01 / 5.96:1` | ✅ AA/AAA | Safe everywhere |
| `surface` on `bg` / `elevated` on `surface` | `1.17 / 1.18:1` | ⚠️ Flat | **Always** add `borderSubtle` + `1px specularTop` |
| `white` / `text` on `primary` | `5.46 / 4.99:1` | ✅ AA | Safe on filled primary CTAs |
| `primary` `#8B42D6` on `surface / elevated` | `2.98 / 2.54:1` | ❌ **FAIL** | Use `primaryTextOnDark` (`5.92 / 5.03:1`) |
| `white` on `secondary` | `4.95:1` | ✅ AA | **Use `#FFFFFF`**, avoid `#F7F3FF` (`4.53:1` thin!) |
| `secondary` `#4269D8` on `elevated` | `2.80:1` | ❌ **FAIL** | Use `secondaryTextOnDark` (`6.52 / 5.55:1`) |
| `onGold` on `gold` / `gold` on `surface` | `11.77 / 10.06:1` | ✅ AAA | **NEVER** put white/light text on Gold (`1.48–1.62:1`!) |
| `onSuccess` on `success` / `success` on `surface` | `9.05 / 7.74:1` | ✅ AAA | **NEVER** put white/light text on Success (`1.93:1`!) |
| `danger` on `surface` / `bg` on `danger` | `4.94 / 5.78:1` | ✅ AA | Safe |
| `warning` on `surface` / `bg` on `warning` | `8.08 / 9.44:1` | ✅ AAA | Safe |
| `info` on `surface` | `7.27:1` | ✅ AAA | Safe |
| `rarityCommon / Uncommon / Rare / Epic` on `surface` | `7.01 / 7.74 / 6.52 / 7.04:1` | ✅ AA/AAA | Always pair with label + icon shape |

---

## 3. Typography (100% Offline Bundled `.ttf`)

Bundle OFL **`Lora`** (serif display) and **`Nunito Sans`** (UI sans) in `assets/fonts/` inside `pubspec.yaml`. Zero runtime `google_fonts` HTTP calls.

| Role | Font Family | Size / Line-Height | Weight | Usage |
|---|---|---|---|---|
| `displayHero` | **Lora** | `28sp / 1.20` | SemiBold (`600`) | Greeting, Level-Up banner, Story Chapter title |
| `displayTitle` | **Lora** | `22sp / 1.25` | SemiBold (`600`) | Screen titles (`Your Journey`, `Today's Adventure`) |
| `headingCard` | **Nunito Sans** | `16sp / 1.35` | Bold (`700`) | Quest card title, shop item name |
| `body` | **Nunito Sans** | `15sp / 1.50` | Regular (`400`) | Story 2-sentence body, descriptions |
| `bodyStrong` | **Nunito Sans** | `14sp / 1.40` | SemiBold (`600`) | Buttons, category pills, nav labels |
| `meta` | **Nunito Sans** | `13sp / 1.35` | Medium (`500`) | `+20 XP · +5 Gold`, frequency subtitles |
| `micro` | **Nunito Sans** | `11sp / 1.25` | Bold (`700`), `+0.6` tracking, uppercase | Rarity labels, `CHAPTER 07` eyebrow *(min `11sp`!)* |
| `counter` | **Nunito Sans** | `16–24sp` | ExtraBold (`800`) | **Must enable `FontFeature.tabularFigures()`** so XP/Gold counters never jitter! |

**Dynamic Type:** Support system font scaling up to `1.5×` with `Expanded`/`Flexible` wrapping — never clip quest titles or button labels inside fixed heights.

---

## 4. Spacing, Radii & Elevation

- **Spacing Scale (`4dp` grid):** `4`, `8`, `12`, `16` *(screen horizontal margin)*, `20`, `24` *(section gap)*, `32`, `48`.
- **Intentional Radii Hierarchy:**
  - Bottom sheets / large modals: **`24dp`**
  - Cards & Story Banner: **`16dp`**
  - Buttons, inputs, search bars: **`12dp`**
  - Tags, difficulty chips, rarity pills: **`8dp`**
  - Full circular badges / center `+` FAB: **`999dp`**
- **Elevation Recipe (No muddy `shadow-2xl`!):**
  - Card container: `#141C48` fill + `1px` `borderSubtle` + `1px` top `specularTop` gradient fade (`transparent → white/10 → transparent`) + subtle drop shadow `Color(0x66000000), blur 18, offset (0, 8)`.
  - Featured card (*Daily Adventure Log*, unlocked Region): `borderGold` + gentle gold ambient shadow `Color(0x26F2C56B), blur 20`.

---

## 5. Motion, Haptics & Sound Pairing

| Action | Visual Motion | Haptic | SFX | Reduced-Motion Fallback |
|---|---|---|---|---|
| Button / card press | `scale(0.96)` spring (`100ms`) | `selectionClick` | `sfx_tap` *(optional)* | Instant opacity `0.85` |
| Quest check (`Easy/Normal`) | Checkbox fill morph + floating `+20 XP` pill (`650ms`) + `5s` Undo toast | `lightImpact` | `sfx_complete` | Instant fill + static toast |
| Daily Story unlock | Warm gold border shimmer + subtle card slide-up (`300ms`) | `mediumImpact` | `sfx_coin` | Immediate reveal |
| Buy / equip cosmetic | Brief sparkle burst (`fx_sparkle.lottie`) on `cat_idle` | `mediumImpact` | `sfx_coin` | Static fade-in |
| **Milestone Celebration** *(Epic, All-Clear, Level-Up, Region Unlock, Achievement)* | Modal + `fx_confetti` / `fx_levelup_ring` Lottie (`<= 2.5s`, dismissible!) | `heavyImpact` | `sfx_levelup` | Clean static card + instant dismiss |

Always check `MediaQuery.disableAnimationsOf(context)` **AND** the user's in-app `reduced_motion` toggle.

---

## 6. Core Component Specs

1. **5-Slot Bottom Navigation Bar:** Height `64dp + safeAreaBottom`, `#10173D` surface with `1px top borderSubtle`. Slots: `Home` · `Quests` · raised circular **`+`** (`52×52dp`, `#8B42D6` fill, white icon, `borderGold` ring) · `Shop` · `Hero`. Active tab: `primaryTextOnDark` or `gold` icon + label (never color-only: filled indicator pill behind active icon!).
2. **Quest Card (on `Home`):** Left category vector icon in tinted `40×40dp` rounded tile (`12dp` radius) · Center Title + `1` compact metadata line (`+20 XP · +5 G · Daily`) · Right **`48×48dp` hit-target** checkbox (visual box `24×24dp`, `8dp` radius). Completed state: subtle opacity `0.62`, strikethrough title, `#46C98A` check with `#080D2B` glyph.
3. **Daily Adventure Log Card (on `Home`):** Featured `borderGold` card sitting below hero/XP strip. Shows `CHAPTER 07` eyebrow + `Lora` title + 2-line preview + `+5 G` pill (`onGold` text!) when ready; tapping opens `/story/:logId`. **Locked state (before 1st quest today):** Cozy teaser (*"Complete 1 quest to unlock today's chapter"* with `cat_rest` silhouette) — never depressing or blank.
4. **XP Progress Bar:** Track `#0C1233` (`10dp` height, `999dp` radius, `1px borderSubtle`), Fill gradient `#D49C38 → #F2C56B`, tabular readout (`50 / 85 XP`) right-aligned directly below.
5. **Toast + Undo Bar:** Floats `12dp` above bottom nav, `#202957` fill + `borderStrong`, shows `Morning Stretch done · +20 XP · +5 G` + crisp `UNDO` button (`primaryTextOnDark`, `48dp` height, `5s` timeout, resets timer on hover/touch).
6. **Shop / Inventory Tile:** Square illustrated icon container (`#0C1233`, `12dp` radius), rarity tag (`icon shape + text`), item name, price pill (`res_gold` + tabular price), clear `Owned` / `Equipped` / `Buy` CTA state.
7. **System States (Required on Every Screen!):**
   - **Loading:** Shimmer skeletons matching card geometry (never blank spinner screen!).
   - **Offline:** Non-blocking amber pill at top (`Offline · 2 quests queued`) — completions still work locally!
   - **Empty:** `cat_encourage` pose + friendly 1-liner + primary CTA (`Add your first quest`).
   - **Error:** Clear message + `Retry` button + offline-safe fallback.
   - **Pause Mode:** Calm banner on Home (`Resting today · Welcome back whenever you're ready`).

---

## 7. Accessibility Checklist (Pre-Release Gate)

- [ ] Every text/control pair passes **WCAG 2.1 AA** (`≥4.5:1` normal text, `≥3:1` large/UI indicators) per Section 2 table.
- [ ] All interactive targets ≥ `48×48dp` Android / `44×44pt` iOS (including icon-only header bell/gear & checkboxes).
- [ ] Screen reader `Semantics` labels on cat portrait, checkboxes (*"Complete Morning Stretch, 20 XP, 5 Gold"*), active tab, and locked region pins.
- [ ] Rarity, completion, and active-tab states never rely on color alone (always paired with shape/icon/text).
- [ ] Tested at **`1.5×` font scale** and narrow **`320–360dp`** Android viewport with zero overflow.
