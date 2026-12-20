# ASSET_ART_BIBLE.md — Daily Meow Art Direction & Production Sheet

> Locked production bible for **all `30` visual/motion assets + `4` tiny SFX** (`XP + Gold` v2.0 scope — down from ChatGPT's `82` listed / `160+` real!).  
> **Companion build spec:** [DAILY_MEOW_MVP_SPEC.md](https://github.com/Frinz1/Daily-Meow-Backend/blob/main/DAILY_MEOW_MVP_SPEC.md) · **Color tokens:** [DESIGN.md](./DESIGN.md)

---

## 1. Unified Style Law (Zero Style Schizophrenia!)

### Approved Style: *Hand-Painted Nocturnal Storybook*
- **Rendering:** Digitally hand-painted 2D fantasy storybook illustration — warm painterly brush texture, soft **top-left directional lighting**, subtle rim highlight for dark navy `#080D2B` backgrounds.
- **Linework (REVISED from ChatGPT draft!):** Use **controlled warm dark-indigo or dark-umber contour outlines** (matching the crisp silhouette clarity of your icon reference sheet `media_1797791959302_f98bae78.jpg`!). *Why?* Zero-outline painting melts into dark navy at `32–48px` mobile sizes.
- **Perspective:** Consistent **three-quarter (`3/4`) top-front view** for every icon, cosmetic, and badge.
- **Palette Harmony:** Warm ginger fur, mossy forest greens, burnished gold `#F2C56B`, leather browns, twilight indigo/violet shadows. Rich, controlled saturation — never muddy/desaturated medieval ink (discard `media_1797791969157_e051ff02.jpg` completely!).

### Strictly Prohibited Styles
- Anime / chibi gloss cel-shading (discard *Char* reference `media_1797791933102_7cd9b558.jpg`)
- Combat armor, oversized galaxy swords, skulls, or gore
- Realistic 3D renders or photorealistic stock cutouts (never mix a photo water bottle with painterly art!)
- Desaturated crosshatched ink/watercolor realism
- Pixel art, flat corporate vector icons (for items — UI chrome *does* use Lucide/Phosphor vectors!)
- **Baked-in text** (no `"Seeds"`, `"XP"`, `"Fleurs"`, gibberish runes) or baked card frames/backgrounds
- **Vertical split seams** on the world map (discard `media_1797791873977_0d310221.jpg`)

---

## 2. Master Cat Character Sheet & Copyright Rule

> [!IMPORTANT]
> **U.S. Copyright Office Part 2 Report (*Copyrightability*, Jan 29, 2025):** Wholly AI-generated artwork created from text prompts alone is **not copyrightable** in the U.S.  
> **Rule:** **Commission or hand-draw `cat_master_turnaround` + the final app logo/wordmark.** Retain original layered `.psd` / `.procreate` files and a signed work-for-hire / IP assignment contract if hiring an illustrator. If AI assists secondary props, perform **human overpainting/cleanup** and verify tool commercial terms.

### Locked Cat Design Traits
- **Species:** Cute bipedal **orange ginger tabby cat** (NOT a fox — round cat ears with soft inner peach, shorter curved tabby tail, compact paws, warm expressive amber-brown eyes).
- **Proportions:** Compact storybook mascot (~`2.2` heads tall — charming and readable even at `96dp`!).
- **Base Outfit:** Simple **moss-green adventurer tunic** + **warm brown leather belt** *(clean neckline, ears, and shoulder anchor areas so all 6 cosmetics snap on without clipping!)*.
- **Consistency Lock:** Every pose (`idle`, `celebrate`, `rest`, `encourage`) and every overlay (`ovr_*`) **must** be traced/derived from `cat_master_turnaround` — never generate fresh unrelated cats per screen.

---

## 3. Complete MVP Asset Manifest (`30` Visual/Motion + `4` SFX)

**Cloudflare R2 Base Path:** `https://cdn.<your-domain>/daily-meow/v1/`  
**Format Standard:** WebP (lossy q85–90 with true alpha for painted art; lossless for sharp icons if small), delivered at `1×/2×/3×` buckets where needed.

| # | Asset ID | Group | Master Size | R2 Path | Notes |
|---|---|---|---|---|---|
| 1 | `cat_master_turnaround` | Master | `2048×2048` layered | *(local archive only)* | **Human-drawn** front/3-4/side + face sheet + signed IP rights |
| 2 | `cat_idle` | Cat Pose | `1024×1024` alpha WebP | `cat/cat_idle.webp` | Neutral cozy stand — **base layer for ALL 6 cosmetic overlays!** |
| 3 | `cat_celebrate` | Cat Pose | `1024×1024` alpha WebP | `cat/cat_celebrate.webp` | Paws raised, joyful grin — Milestone / Level-Up modal |
| 4 | `cat_rest` | Cat Pose | `1024×1024` alpha WebP | `cat/cat_rest.webp` | Curled/sleepy by lantern — Pause Mode, locked Story Card |
| 5 | `cat_encourage` | Cat Pose | `1024×1024` alpha WebP | `cat/cat_encourage.webp` | Warm wave / pointing paw — Onboarding, empty states, welcome-back |
| 6 | `res_xp` | Resource | `512×512` alpha WebP | `icons/res_xp.webp` | Glowing lavender-blue adventure star/gem |
| 7 | `res_gold` | Resource | `512×512` alpha WebP | `icons/res_gold.webp` | Thick warm gold `#F2C56B` paw-embossed coin |
| 8 | `ico_head_sprout` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_head_sprout.webp` | *Leaf Sprout Pin* (`COMMON`, `HEAD`) |
| 9 | `ico_neck_scout_scarf` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_neck_scout_scarf.webp` | *Scout Scarf* (`COMMON`, `NECK`) |
| 10 | `ico_acc_satchel` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_acc_satchel.webp` | *Leather Satchel* (`UNCOMMON`, `ACCESSORY`) |
| 11 | `ico_head_adv_hat` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_head_adv_hat.webp` | *Adventurer Hat* (`RARE`, `HEAD`) |
| 12 | `ico_acc_lantern` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_acc_lantern.webp` | *Lantern Charm* (`RARE`, `ACCESSORY`) |
| 13 | `ico_neck_star_cape` | Cosmetic Icon | `512×512` alpha WebP | `shop/ico_neck_star_cape.webp` | *Starlight Cape* (`EPIC`, `NECK`) |
| 14 | `ovr_head_sprout` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_head_sprout.webp` | Registered pixel-exact to `cat_idle` canvas |
| 15 | `ovr_neck_scout_scarf` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_neck_scout_scarf.webp` | Registered pixel-exact to `cat_idle` canvas |
| 16 | `ovr_acc_satchel` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_acc_satchel.webp` | Registered pixel-exact to `cat_idle` canvas |
| 17 | `ovr_head_adv_hat` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_head_adv_hat.webp` | Registered pixel-exact to `cat_idle` canvas (ears peek cleanly!) |
| 18 | `ovr_acc_lantern` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_acc_lantern.webp` | Registered pixel-exact to `cat_idle` canvas |
| 19 | `ovr_neck_star_cape` | Idle Overlay | `1024×1024` alpha WebP | `overlays/ovr_neck_star_cape.webp` | Rendered **behind** `cat_idle` (`z_order = back`!) |
| 20 | `ach_first_step` | Badge | `256×256` alpha WebP | `badges/ach_first_step.webp` | Shared gold-rimmed crest + pawprint |
| 21 | `ach_daily_trio` | Badge | `256×256` alpha WebP | `badges/ach_daily_trio.webp` | Shared crest + 3 stars |
| 22 | `ach_active_7` | Badge | `256×256` alpha WebP | `badges/ach_active_7.webp` | Shared crest + campfire/sunburst |
| 23 | `ach_first_gear` | Badge | `256×256` alpha WebP | `badges/ach_first_gear.webp` | Shared crest + hat/ribbon |
| 24 | `ach_highlands` | Badge | `256×256` alpha WebP | `badges/ach_highlands.webp` | Shared crest + crystal peak |
| 25 | `reg_whispering_woods` | Region Art | `1080×640` WebP | `regions/reg_whispering_woods.webp` | Nocturnal mossy forest w/ warm fireflies |
| 26 | `reg_crystal_highlands` | Region Art | `1080×640` WebP | `regions/reg_crystal_highlands.webp` | Twilight mountain peaks + glowing teal/lavender crystals |
| 27 | `map_world_base` | World Map | `1080×1920` WebP | `regions/map_world_base.webp` | **Single seamless** portrait island (5 natural biome zones, no seam!) |
| 28 | `fx_confetti` | Lottie | `<40 KB` `.lottie`/JSON | `assets/lottie/fx_confetti.json` *(bundled!)* | Warm gold/violet/mint petals for Milestone modal |
| 29 | `fx_levelup_ring` | Lottie | `<40 KB` `.lottie`/JSON | `assets/lottie/fx_levelup_ring.json` *(bundled!)* | Radial gold crest pulse |
| 30 | `fx_sparkle` | Lottie | `<40 KB` `.lottie`/JSON | `assets/lottie/fx_sparkle.json` *(bundled!)* | Cosmetic buy/equip shimmer |
| 31–34 | `sfx_tap`, `sfx_complete`, `sfx_coin`, `sfx_levelup` | Audio SFX | `<30 KB` `.ogg`/`.mp3` | `assets/audio/*.mp3` *(bundled!)* | Warm marimba/chime storybook foley — never harsh arcade beeps |

*(Store-release pack added during Sprint 4: Android adaptive icon, iOS `1024×1024` icon, splash screen, 5–6 screenshots per store.)*

---

## 4. `cat_idle` Layer Stack Order (Flutter `Stack`)

All 6 overlays share the exact `1024×1024` transparent canvas of `cat_idle` — **zero manual pixel offset math in Dart!**

```text
Layer 4 (Top):    HEAD overlay      (ovr_head_sprout / ovr_head_adv_hat)
Layer 3:          ACCESSORY overlay (ovr_acc_satchel / ovr_acc_lantern)
Layer 2:          NECK-FRONT scarf  (ovr_neck_scout_scarf)
Layer 1:          BASE cat_idle
Layer 0 (Bottom): NECK-BACK cape    (ovr_neck_star_cape — sits behind shoulders!)
```

*(Store `layer_order` `'back' | 'front'` on `item_definitions` or a tiny constant map in Flutter so the cape renders cleanly behind the ears/tail!)*

---

## 5. Production Workflow & QA Gate (Every Single Asset)

1. **Step 1 — Golden 6-Item Style Sheet:** Approve `cat_idle`, `res_xp`, `res_gold`, `ico_head_sprout`, `ico_neck_scout_scarf`, and `reg_whispering_woods` **first** side-by-side on a `#080D2B` canvas. Do NOT produce the remaining 24 assets until those 6 look painted by the **same artist**.
2. **Step 2 — Dark-Navy Alpha QA (Mandatory!):** Inspect every PNG/WebP **composited directly on `#080D2B` AND `#141C48`**. Reject immediately if you see:
   - Fake painted checkerboard transparency
   - Bright white or grey edge halos / fringes
   - Cropped shadows or inconsistent padding (keep `8–12%` safe margin around centered icons)
   - Text or stray UI frames
3. **Step 3 — Thumbnail Legibility Test:** Shrink icons to **`32×32dp`** and **`48×48dp`**. Must remain immediately identifiable!
4. **Step 4 — Memory Budget:** Verify `map_world_base` (`1080×1920` WebP) stays `< 450 KB` on disk and `reg_*` stays `< 250 KB` on disk. Use `memCacheWidth` / `memCacheHeight` in Flutter `CachedNetworkImage`.
5. **Step 5 — Never Reference Third-Party URLs:** Never feed Dribbble, Behance, Etsy, or RuneScape signed URLs into image-to-image generators. Keep only your own approved golden 6-item sheet as the visual reference!
