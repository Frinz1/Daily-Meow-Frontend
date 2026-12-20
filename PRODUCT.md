# PRODUCT.md — Daily Meow: Habit Quest

> Durable product context for engineers, designers, and future AI sessions (`/impeccable init` reference).  
> **Companion build spec:** [DAILY_MEOW_MVP_SPEC.md](https://github.com/Frinz1/Daily-Meow-Backend/blob/main/DAILY_MEOW_MVP_SPEC.md)  
> **Date:** December 21, 2026

---

## 1. Product Identity

- **Name:** **Daily Meow: Habit Quest** *(subtitle differentiates from Google Play's cat-facts app "The Daily Meow" and crowded "Meow Habits" listings; run formal USPTO/EUIPO Class 9 & 41 check before commissioning final wordmark/logo).*
- **Tagline:** *Your little adventures make a bigger journey.*
- **Category:** Cozy-epic fantasy habit RPG / personal growth companion (Mobile-first: iOS + Android).
- **Playable Hero:** One **orange ginger cat adventurer** named by the user. The cat **is** the player — never a sidekick to a generic human avatar.
- **Core Philosophy:** Real-world progress drives fantasy progression. Fantasy rewards should make daily life warmer and more playful — **never** stressful, punishing, or manipulative.

---

## 2. Target Audience (ICP) & Market Wedge

### Primary ICP Hypothesis
> **Young adults & students (ages 18–30)** — including ADHD-leaning, routine-fatigued, or cozy-game-loving users — who **tried and quit Habitica** (guilt, HP loss, dated pixel clutter) **and** find **Finch** slightly too soft because they crave real RPG progression (gear, levels, world map, storybook adventure).

### Market Position (White Space Verified in Dec 2026 Discovery)

```text
                High RPG / Adventure Depth
                          ▲
       Habitica           │       ★ DAILY MEOW
   (harsh HP loss,        │   (zero guilt, cozy-epic
    dated pixel UI)       │    storybook cat, curated
                          │    daily chapters & gear)
  Punitive ───────────────┼─────────────── Gentle / Zero-Guilt
                          │
       Habitify /         │          Finch
        Streaks           │   (beloved soft self-care
   (clean, zero soul)     │    pet, light RPG depth)
                          ▼
                Low RPG / Adventure Depth
```

### Key User Pain Points We Solve Directly
1. **Punishment & Guild Guilt (Habitica):** No HP loss, no lost Gold/gear, no hurting teammates when you miss a day or forget to log.
2. **Streak Anxiety (Finch / Duolingo):** Replace brittle consecutive counters with **`Active Days`** (`total days with ≥1 completed quest`) + one-tap **Pause Mode** + zero-shame welcome-back messages.
3. **Currency & Setup Overload:** Launch with **only `XP` + `Gold`** and **5-field quest creation** — zero intimidating stat sheets on Day 1.
4. **Habit-Tracker Dryness:** Every day you complete `≥1` quest unlocks a **2-sentence curated chapter** (`Daily Adventure Log`) tied to your current region and quest category — making real life feel like a storybook journey without expensive AI/LLM infrastructure.
5. **Ad & FOMO Fatigue:** Zero third-party ads, zero lootboxes, zero expiring cash-shop pressure.

---

## 3. Core Gameplay Loop

1. **Name your cat** & pick 3 starter habits (Guest-first — zero login wall before fun!).
2. **Complete a real-world quest** (honor-system tap → instant chime, haptic, inline toast + `5s Undo`).
3. **Earn `XP` + `Gold`** (server-computed, idempotent, capped at `10` rewarded quests/day).
4. **Unlock today's Adventure Log chapter** (`+5 Gold`, region-matched, category-influenced, non-repeating).
5. **Dress your cat** in the Gold Shop (`6` starter cosmetics, all visibly rendered on `cat_idle`).
6. **Unlock new Regions** via **real-behavior milestones** (*7 active days*, *5 Hard/Epic quests*, *30 active days*, *60 active days + 15 Hard/Epic*) — never raw XP grinding.

---

## 4. Platform & Compliance Constraints

- **Platform Mode:** Mobile-native **adaptive** (`iOS` + `Android` via Flutter).
- **Primary App Mode:** **`Operate`** (Home, Quests, Shop, Hero, Settings — speed and scanability win); **`Experience`** (Onboarding, Adventure Log Reader, Journey Map, Milestone Celebration).
- **Store Mandates:**
  - **Apple Guideline 4.8:** Equal-prominence **Sign in with Apple** alongside Google login + token revocation on delete.
  - **Apple Guideline 5.1.1(v):** Permanent in-app **Delete Account** button (no email/support hoop).
  - **Google Play:** New personal accounts require **≥12 opted-in testers continuously for 14 consecutive days** on Closed Testing before Production (recruit `15–20`). Plus Data Safety form & **external web account-deletion URL** on Cloudflare Pages.
  - **Age Rating & COPPA:** Cute storybook cat art attracts younger audiences — declare **13+** cleanly or design COPPA-safe flows if targeting under-13s later. Zero social/chat/UGC in MVP keeps safety risk minimal.

---

## 5. Monetization Strategy (Post-MVP — NOT in v1.0!)

- **v1.0 Launch:** **100% Free, zero ads, zero IAP/RevenueCat.** Validate retention first!
- **v1.2+ (Only After D7 ≥20% & D30 ≥10%):** Ethical **Supporter Pass** modeled on Finch/TaskHero — core habit loop, quests, regions, and stories stay free forever; optional subscription unlocks extra cozy outfits, seasonal themes, or community-sponsored *"Guardian"* passes. **Never** paywall streak protection or sell pay-to-win XP multipliers.

---

## 6. Product Validation Gates (Measured in PostHog)

| Metric | Target | Why It Matters |
|---|---|---|
| **First-Quest Activation** | **≥ 60%** within `2 min` of install | Proves onboarding & 5-field quest flow feel effortless |
| **Day 1 Retention** | **≥ 40%** | Proves Day-1 Lv 2 + Ch. 01 story + first hat loop hooks |
| **Day 7 Retention** | **≥ 20%** | Unlocks *Crystal Highlands* (`7` active days) validation |
| **Day 30 Retention** | **≥ 10%** | Gate before investing in Rive rigging, IAP, or Regions 3–5 art |
| **Missed-Day 48h Recovery** | **≥ 30%** | Proof our anti-shame UX beats punitive habit trackers |
| **First Cosmetic Sink** | **≥ 40%** of D3+ users buy & equip ≥1 item | Proves Gold feels meaningful, not decorative |
| **Crash-Free Sessions** | **≥ 99.5%** (Sentry) | Engineering quality baseline |

---

## 7. Pre-Build Product Discovery Script (Run Before Sprint 3)

### 7.1 10–15 Mom Test Interviews *(Never pitch — ask about past behavior!)*
1. *"Tell me about the last habit or routine app you quit. What exact moment made you stop opening it?"*
2. *"Walk me through how you track daily routines right now — can you show me?"*
3. *"When you miss a day or break a streak, what do you actually feel and do next?"*
4. *"Have you ever spent real money on a habit, journaling, or cozy game app? What pushed you over the line?"*
5. *"Do you prefer checking a simple list, or seeing a character/story grow from your days? Why?"*

### 7.2 5-Person Unassisted Usability Test
Watch each tester (silently!) complete: **Onboarding → Create 1 custom quest → Complete 3 quests → Open today's Adventure Log → Buy & equip 1 hat.** Fix every hesitation before beta release.

---

## 8. Explicit Non-Goals (MVP)

- No multiplayer, guilds, leaderboards, trading, or PvP
- No combat mechanics (`HP`, `MP`, `ATK`, `DEF`, `SPD`)
- No AI/LLM-generated quests or daily stories
- No `Crystals`, `Materials`, or Crafting economy in v1.0
- No third-party Health/Calendar integrations in v1.0 *(defer to v1.2+)*
- No light mode in v1.0
- No Rive skeletal mascot rigging in v1.0
