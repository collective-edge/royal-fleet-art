# 01 — Design System Tokens

> Canonical Machine-Readable Sources: [`spec/tokens.json`](tokens.json) (W3C DTCG) · [`spec/tokens.css`](tokens.css) (1:1 CSS Custom Properties)
> Upstream Brand Authority: `royal-brand-kit v2.0` (`tokens.json`, `snippets/palette.css`, `snippets/type-tokens.json`)

---

## 1. Brand & Cel-Livery Palette

Royal Ambulance’s brand identity is unapologetically purple, anchored by crisp ambulance white and technical cel-ink contours. Every hex value below maps 1:1 to `royal-brand-kit` and `spec/tokens.json`.

| Token Name (CSS) | DTCG Path | Hex | RGB | Strict Functional Role & Guardrails |
|---|---|---|---|---|
| `--royal-primary` | `color.brand.royalPrimary` | `#43205B` | `67, 32, 91` | Primary livery fill, official logo mark fill on light (`royal-brand-kit --royal-royal-purple`). |
| `--royal-brand` | `color.brand.royalBrand` | `#572E72` | `87, 46, 114` | Workhorse interactive accent: primary CTAs, active mode pills, livery stripes, brand text on white (`10.30:1` with `#FFFFFF`). |
| `--royal-dark` | `color.brand.royalDark` | `#2F193B` | `47, 25, 59` | Dominant Royal Brand Surface canvas, header bands, and deep purple cel shadow. |
| `--royal-light` | `color.brand.royalLight` | `#8260A2` | `130, 96, 162` | Tertiary ribbon highlight, border hover, subtle glows. **NEVER use as body text on white** (fails AA at `3.67:1`). |
| `--royal-accent-bright` | `color.brand.royalAccentBright` | `#A782CA` | `167, 130, 202` | High-contrast active lavender icon/label accent on Obsidian dark surfaces (`6.12:1` on `#0E0F11`). |
| `--royal-accent-soft` | `color.brand.royalAccentSoft` | `#D29EF8` | `210, 158, 248` | Sequential step 300; luminous lavender highlight on Royal `#2F193B` brand bands (`8.94:1`). |
| `--cel-ink-outer` | `color.livery.celInkOuter` | `#181A1E` | `24, 26, 30` | Closed outer silhouette contour pen across all 67 cel-shaded vehicle, event, and equipment cutouts. |
| `--cel-ink-inner` | `color.livery.celInkInner` | `#23232A` | `35, 35, 42` | Interior panel seams, window mullions, and Collective Edge shared neutral primary ink (`15.61:1` on `#FFFFFF`). |
| `--livery-white` | `color.livery.ambulanceWhite` | `#F7F8FA` | `247, 248, 250` | Type III Old Box (Legacy) & UCSF white body base (intentionally below `#FFFFFF` so specular rim highlights remain legible). |
| `--livery-ice-silver` | `color.livery.iceSilver` | `#D8DFE6` | `216, 223, 230` | First cel-shadow plane on white ambulance panels and brushed aluminum Ferno undercarriage. |
| `--livery-charcoal` | `color.livery.matteCharcoal` | `#2A2D33` | `42, 45, 51` | Commercial tires, Ford grilles, step rub rails, and matte cabin trim. |
| `--event-playa-yellow` | `color.eventMedical.playaYellow` | `#FFBF00` | `255, 191, 0` | Royal Event Medical / Burning Man (Black Rock City) high-visibility Playa accent. Pair with `#43205B` or `#23232A` ink (see `spec/07`). |
| `--event-brc-gold` | `color.eventMedical.brcGoldWrap` | `#E8CE44` | `232, 206, 68` | Official 2025 Burning Man — Black Rock City EMS Ambulance (`Unit B-3`) golden-yellow diagonal wrap livery. |
| `--event-sign-red` | `color.eventMedical.fieldSignRed` | `#AF1D1E` | `175, 29, 30` | Royal Event Medical physical `MEDICAL` field tent wayfinding signage (`6.5:1` with `#FFFFFF` bold). |
| `--event-playa-dust` | `color.eventMedical.playaDust` | `#C8B9A2` | `200, 185, 162` | Stylized Black Rock desert horizon dust layer (`14–22%` alpha backdrop only). |

---

## 2. Four Production Surface Themes

All HMI, mobile, and dispatch components style strictly through semantic surface tokens (`--bg-*`, `--text-*`, `--border-*`, `--status-*`) controlled by `data-theme`.

| Semantic Token | `obsidian` *(In-Cab Default)* | `daylight` *(High-Glare Sun)* | `night-shift` *(Dark-Adapted ≤15 cd/m²)* | `royal` *(Brand / Executive)* |
|---|---|---|---|---|
| `--bg-canvas` | `#0E0F11` | `#F6F4F9` | `#070709` | `#2F193B` |
| `--bg-surface-1` | `#15171C` | `#FFFFFF` | `#0D0E12` | `#3B204B` |
| `--bg-surface-2` | `#1C1F26` | `#FAF5FD` | `#13141A` | `#47275B` |
| `--bg-surface-3` | `#242832` | `#F0E1FD` | `#191B23` | `#572E72` |
| `--bg-glass` | `rgba(18, 20, 26, 0.78)` | `rgba(255, 255, 255, 0.86)` | `rgba(10, 11, 15, 0.88)` | `rgba(47, 25, 59, 0.82)` |
| `--border-default` | `rgba(130, 96, 162, 0.26)` | `#D0D0D6` | `rgba(130, 96, 162, 0.22)` | `rgba(240, 225, 253, 0.24)` |
| `--border-subtle` | `rgba(255, 255, 255, 0.08)` | `#E4E4E9` | `rgba(212, 207, 199, 0.08)` | `rgba(255, 255, 255, 0.12)` |
| `--text-primary` | `#F7F8FA` *(17.8:1)* | `#23232A` *(15.6:1)* | `#D4CFC7` *(12.4:1)* | `#FFFFFF` *(15.9:1)* |
| `--text-secondary` | `#C9CBD6` *(11.3:1)* | `#565860` *(6.6:1)* | `#9D9793` *(6.6:1)* | `#DDDDE3` *(10.5:1)* |
| `--text-muted` | `#8E909E` *(5.8:1)* | `#6D6D77` *(4.8:1)* | `#858082` *(4.9:1)* | `#C5B3D6` *(6.8:1)* |
| `--accent-primary` | `#A782CA` | `#572E72` | `#9B7BB8` | `#D29EF8` |
| `--accent-fill` | `#572E72` | `#43205B` | `#43205B` | `#572E72` |
| `--focus-ring` | `#FFFFFF` | `#23232A` | `#D4CFC7` | `#FFFFFF` |
| **Max Panel Luminance** | `180 cd/m²` (nits) | `1000 cd/m²` (direct sun) | **`15 cd/m²` (hard cap)** | `250 cd/m²` (desktop/deck) |
| **Rig Filter (`--rig-filter`)** | `drop-shadow(0 18px 26px rgba(0,0,0,0.52))` | `drop-shadow(0 12px 18px rgba(35,35,42,0.22))` | `brightness(0.76) contrast(0.96) saturate(0.88) drop-shadow(...)` | `drop-shadow(0 18px 26px rgba(16,6,24,0.56))` |

### Theme Switching Triggers (In-Cab Hardware Bus)
- **Daylight Crisp:** Ambient cabin lux sensor `> 600 lux` AND exterior headlights `OFF`.
- **Obsidian Night:** Ambient lux `25–600 lux` OR headlights `ON` in urban Bay Area corridors.
- **Night-Shift Low-Glare:** Ambient lux `< 25 lux` (rural highway / 23:00–05:00 shift) OR manual 1-tap toggle on the driver dock. **Zero pure `#FFFFFF` pixels** are permitted anywhere in Night-Shift mode; white vehicle panels are attenuated via `--rig-filter` (`brightness(0.76)`) to prevent windshield reflections and preserve rod-cell scotopic vision.

---

## 3. Semantic EMS Telemetry & Alert Tokens

Per `royal-brand-kit`, **brand purple is never used for operational alerts**, and every color signal MUST be paired with an explicit icon or text word (never color alone).

| Semantic Role | CSS Token | Daylight (`daylight`) | Obsidian / Royal (`obsidian` / `royal`) | Night-Shift (`night-shift`) | Approved Operational Meanings |
|---|---|---|---|---|---|
| **Code-3 Crimson** | `--status-code3` | `#B0322B` *(white text 6.29:1)* | `#E55353` *(5.3:1 on `#15171C`)* | `#C44848` | Active Code-3 lights/siren, emergency takeover banner, O2 `< 500 PSI`, cot unlatched in Drive, critical OBD fault. |
| **Caution Amber** | `--status-caution` | `#926603` *(text 4.51:1)* / `#B5821A` *(fill + `#23232A` ink)* | `#E9B457` *(text)* / `#F07328` *(lens/halo)* | `#C48A3B` | On Scene status, O2 `500–800 PSI`, fuel `< 25%`, rear door ajar in Park, pending pre-trip item. **Never set white text on `#B5821A`.** |
| **Ready Emerald** | `--status-ready` | `#1E7A4D` *(white text 5.32:1)* | `#56B580` *(8.2:1 on `#15171C`)* | `#469468` | Unit Available, Pre-Trip 100% passed, Ferno cot locked, Zoll daily self-test passed, CAD online. |
| **O2 Cyan** | `--status-o2` | `#0E7490` *(5.36:1 on white)* | `#38BDF8` *(9.5:1 on `#15171C`)* | `#2E90B8` | Main M-cylinder O2 PSI, blended NICU O2/Air flow, SpO2 waveform indicator, cabin HVAC cooling setpoint. |
| **Shore Power Indigo** | `--status-shore` | `#4338CA` *(7.69:1 on white)* | `#818CF8` *(6.4:1 on `#15171C`)* | `#6A73CC` | 120V/20A Kussmaul auto-eject shoreline plugged in, pure-sine medical inverter active, Zoll/Ferno dock charging. |
| **UCSF Blue** | `--status-ucsf` | `#1F4E8C` *(8.42:1 on white)* | `#4F93E8` *(6.1:1 on `#15171C`)* | `#3F76BA` | UCSF Benioff Children’s Hospital pediatric CCT service mode badge, co-branded mode backdrop accent, hospital destination tag. |

---

## 4. Typography System

Grounded directly in Collective Edge Type System v1.0 (`Montserrat` + strict monospace whitelist):

### House Type Rules (Non-Negotiable)
1. **Montserrat everywhere for UI & display.** **Zero italics ever** at any weight (`font-synthesis: none`).
2. **Permitted Weights Only:** `400` (Regular), `600` (SemiBold), `700` (Bold), `800` (ExtraBold — hero/stage titles only). Never use `100`, `200`, `300`, `500`, or `900`.
3. **Dark-Ground Optical Compensation:** On `obsidian`, `night-shift`, and `royal` themes, apply `--tracking-dark-bonus: 0.005em` and step down weight by one rung for body/subhead emphasis (`700 → 600`) where small white strokes would optically bloom.
4. **Monospace Whitelist (`--font-mono`):** Reserved strictly for live numeric telemetry (`O2 PSI`, `°F`, `MPH`, `ETA`, `Battery %`), unit/CAD identifiers (`MEDIC-42`, `CCT-07`, `IFT-114`), color hex codes (`#43205B`), and file paths. All tabular numbers MUST carry `font-variant-numeric: tabular-nums lining-nums` (`.tnum` / `.telemetry-mono`) so live 1 Hz updates never shift layout width.
5. **Uppercase Rule:** Uppercase labels (`--fs-eyebrow`) are always `600`/`700`, tracked `0.08em–0.12em`, and **never longer than 4 words**.

### Automotive & Mobile Type Scale

| Token | CSS Variable | Size | Weight | Line Height | Tracking | Primary Surface Usage |
|---|---|---|---|---|---|---|
| `hmiSpeed` | `--fs-hmi-speed` | `56px` | `700` Mono | `1.00` | `-0.02em` | 12.3" Driver Cluster speed & Code-3 ETA countdown |
| `displayHero` | `--fs-display-hero` | `40px` | `800` Sans | `1.12` | `-0.015em` | Showcase hero & fullscreen mode transition title |
| `h1` | `--fs-h1` | `32px` | `700` Sans | `1.20` | `-0.01em` | In-Cab active unit callsign & service-line stage header |
| `telemetryLg` | `--fs-telemetry-lg` | `28px` | `700` Mono | `1.10` | `-0.01em` | Primary O2 PSI, Bay Temp °F, Zoll Battery %, Diesel % |
| `h2` | `--fs-h2` | `24px` | `700` Sans | `1.28` | `-0.005em` | Drawer header, Mobile Hero Unit Name, Showcase sections |
| `h3` | `--fs-h3` | `20px` | `600` Sans | `1.35` | `0em` | Hotspot popover title, Pre-Trip inspection group heading |
| `hmiControl` | `--fs-hmi-control` | `18px` | `700` Sans | `1.25` | `+0.01em` | **Minimum moving-vehicle in-cab button label** (legible at 70 cm in `< 1.0 s`) |
| `telemetryMd` | `--fs-telemetry-md` | `18px` | `600` Mono | `1.20` | `0em` | Top status bar values, Mobile quick-stat pills |
| `body` | `--fs-body` | `16px` | `400` Sans | `1.55` | `0em` | Parked-only inspection notes, mobile body copy (never <16px in-cab) |
| `bodySm` | `--fs-body-sm` | `14px` | `400` Sans | `1.50` | `+0.005em` | Mobile secondary descriptions, web dispatch table rows |
| `telemetrySm` | `--fs-telemetry-sm` | `13px` | `600` Mono | `1.30` | `+0.02em` | GPS bearing (`035° NE`), CAD IDs, token hex swatches |
| `caption` | `--fs-caption` | `12px` | `600` Sans | `1.40` | `+0.015em` | Mobile quick-pill sub-labels, widget timestamps |
| `eyebrow` | `--fs-eyebrow` | `11px` | `700` Sans | `1.35` | `+0.10em` | Tracked uppercase category tags (max 4 words) |

---

## 5. Spacing, Radii, Elevation & Ergonomic Touch Targets

### 4 / 8 px Spatial Grid
Every padding, margin, and gap is a strict multiple of `4px` (`--space-1: 4px`, `--space-2: 8px`, `--space-3: 12px`, `--space-4: 16px`, `--space-5: 20px`, `--space-6: 24px`, `--space-8: 32px`, `--space-10: 40px`, `--space-12: 48px`, `--space-16: 64px`).

### Ergonomic Touch Targets (EMS Gloved Operation)
| Token | Value | Application |
|---|---|---|
| `--touch-incab-min` | **`64×64 px`** | Absolute floor for any interactive control accessible in an ambulance cab (sized for nitrile + winter extrication gloves on vibrating urban pavement). |
| `--touch-incab-primary` | **`72×72 px`** | Driver-side quick dock icons, Gear/Code-3 toggles, and Bay HVAC `−`/`+` steppers. |
| `--touch-incab-gap` | **`12 px`** | Minimum dead-zone spacing between adjacent in-cab targets to prevent accidental mis-taps. |
| `--touch-mobile-min` | **`48×48 px`** | Minimum interactive hitbox on iOS & Android Crew Companion (exceeds Apple 44 pt HIG and matches Material 48 dp). |
| `--touch-mobile-pill` | **`56×56 px`** | Circular tactile quick-action buttons on the Mobile Companion hero screen. |

### Radii & Glass Elevation
- **Radii:** `--radius-xs: 6px` (tags/status pills), `--radius-sm: 10px` (telemetry sub-tiles), `--radius-md: 14px` (in-cab buttons & mode rail), `--radius-lg: 20px` (cards & drawers), `--radius-xl: 26px` (15.6" console frames & mobile bottom sheets), `--radius-pill: 999px` (tactile pills & status badges).
- **Glass Blur:** Used **exclusively** for floating HUD chrome layered over the cel-shaded vehicle stage or live dispatch map (`--blur-sm: 10px`, `--blur-md: 16px`, `--blur-lg: 24px`). Solid panels inside drawers use flat `--bg-surface-1` / `--bg-surface-2` with crisp `1px` `--border-default` hairlines—never heavy muddy drop shadows.
