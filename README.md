# Royal Ambulance — Royal OS Cel-Shaded Fleet Art, HMI & Design System

Production-ready, GitHub-ready transparent RGBA PNG asset library (**75 verified PNGs**), Rivian Gen-2 design-level specification suite, and interactive **Royal OS** automotive HMI &amp; mobile prototypes for **Royal Ambulance's entire Bay Area &amp; Event Medical fleet** — built so anyone can update `royal-website`, create executive decks &amp; hospital collateral, and ship Rivian-class in-cab &amp; mobile apps using **one unmistakable illustrated fleet language**.

---

## Quickstart: Website · Collateral · Royal OS

- **Updating `royal-website` (Astro 6 / CSS Tokens / MapLibre GL):** Follow [`spec/08-website-and-collateral-cookbook.md`](spec/08-website-and-collateral-cookbook.md) for drop-in `FleetStage.astro`, `VehicleCutaway.astro`, `EquipmentGrid.astro`, `StationMap.astro`, and Burning Man `Unit B-3` storytelling components powered by `spec/tokens.css` and `cutouts/`.
- **Making Collateral (Pitch Decks, Hospital RFPs, Recruiting, Festival Flyers, Social):** Grab zero-halo transparent PNGs organized by fleet family from `dist/Royal-Fleet-Design-Kit/` (or `cutouts/`) and follow the shadow &amp; angle-pairing recipes in [`HANDOFF.md`](HANDOFF.md) and [`spec/08-website-and-collateral-cookbook.md`](spec/08-website-and-collateral-cookbook.md).
- **Building Royal OS (In-Cab HMI &amp; Crew Mobile Apps):** Open [`prototypes/incab-hmi.html`](prototypes/incab-hmi.html) and [`prototypes/mobile-app.html`](prototypes/mobile-app.html), and consume [`spec/tokens.json`](spec/tokens.json), [`spec/tokens.css`](spec/tokens.css), and [`spec/hotspots.json`](spec/hotspots.json) directly.

---

## Interactive Showcase & Live Prototypes

Open any of these directly in a browser (works cleanly over both `http://` and `file://` with zero CORS errors):

| Surface | Entry File | Highlights |
|---|---|---|
| **Design Spec Hub & QA Workbench** | [`showcase.html`](showcase.html) | Multi-angle Fleet Explorer (all 6 fleet families), 4-surface zero-halo QA switcher, Pixel-Lock Registration wipe scrubber, 10 Equipment Badges gallery, Event Medical / Playa preview, and click-to-copy Design Token Matrix. |
| **15.6" In-Cab Infotainment HMI** | [`prototypes/incab-hmi.html`](prototypes/incab-hmi.html) | 16:9 Rivian Gen-2 cockpit (`88px` driver dock, `56px` telemetry bar, `360px` contextual drawer), all 5 service-line modes + Playa mode, Rear Doors open/closed, Mechanical X-Ray sweep slider, Top-Down Patient Bay cutaway with `spec/hotspots.json` pins, Dual-Zone Bay HVAC, Code-3 90 FPM lightbar mode, NHTSA Drive (`>5 mph`) lockouts, and Pre-Trip Shift Check. |
| **Crew Mobile Companion App** | [`prototypes/mobile-app.html`](prototypes/mobile-app.html) | Interactive 390×844 iPhone hardware simulator (+ full-bleed mobile toggle), Bay Area time-of-day cel atmospheres, tactile quick actions, pull-up telemetry & clinical loadout sheet, live rotating Bay Area GPS dispatch map pins, and real-time synced **iOS Dynamic Island Live Activity & Home Screen Widgets**. |

---

## Design-Level Specification Suite (`spec/`) & Team Handoff

Start with [`HANDOFF.md`](HANDOFF.md) for the team/GitHub onboarding guide and Desktop kit (`dist/Royal-Fleet-Design-Kit/`).

| Document | Purpose |
|---|---|
| [`HANDOFF.md`](HANDOFF.md) | Master GitHub & team handoff guide (Desktop kit folder map, Figma/Web/iOS copy-paste recipes, library extension workflow). |
| [`docs/ASSET-QA-REPORT.md`](docs/ASSET-QA-REPORT.md) | Programmatic & visual QA report: dimensions, zero-halo edge purity across 3 surfaces, pixel-lock alignment metrics, and ground-plane baselines. |
| [`spec/00-overview-and-architecture.md`](spec/00-overview-and-architecture.md) | Executive architecture, product surface matrix, and 6-family fleet taxonomy. |
| [`spec/01-design-system-tokens.md`](spec/01-design-system-tokens.md) | Color palette, 4 surface themes (`obsidian`, `daylight`, `night-shift`, `royal`), semantic EMS telemetry, Montserrat/Mono type scale, and touch target minimums (`64px` in-cab / `48px` mobile). |
| [`spec/tokens.json`](spec/tokens.json) & [`spec/tokens.css`](spec/tokens.css) | Machine-readable W3C DTCG design tokens and 1:1 CSS custom properties consumed directly by the prototypes and showcase. |
| [`spec/02-cel-shading-art-direction.md`](spec/02-cel-shading-art-direction.md) | Rivian Gen-2 cel-shading art bible: camera rigs, `#181A1E` closed ink weights, 2-step cel lighting, ground-contact shadow math, and prompt locks. |
| [`spec/03-incab-hmi-spec.md`](spec/03-incab-hmi-spec.md) | 15.6" Center Display + 12.3" Driver Cluster Strip layout zones, NHTSA `<2s` glanceability & Drive lockout matrix, and `<= 15 cd/m²` Night-Shift rules. |
| [`spec/04-mobile-companion-spec.md`](spec/04-mobile-companion-spec.md) | iOS/Android companion app spec, Bay Area weather/time-of-day hero stage, rotating GPS dispatch pins, WidgetKit, and ActivityKit Live Activity. |
| [`spec/05-motion-and-interaction-spec.md`](spec/05-motion-and-interaction-spec.md) | Spring physics, easing curves, pixel-locked cross-dissolve budgets (`320ms` doors, `380ms` cutaway, `420ms` X-ray, `520ms` mode shift, `667ms` / 90 FPM Code-3), and `prefers-reduced-motion` fallbacks. |
| [`spec/06-engineering-handoff.md`](spec/06-engineering-handoff.md) & [`spec/hotspots.json`](spec/hotspots.json) | Platform contracts (React, SwiftUI, Jetpack Compose, Mapbox/MapKit bearing), byte budgets, WCAG AA/AAA QA checklist, and normalized `0–100%` cutaway hotspot coordinates + rig baselines. |
| [`spec/07-design-language-extensions.md`](spec/07-design-language-extensions.md) | Cohesive design-language extensions for `royal-website`, 10-badge equipment storytelling, UCSF/NICU partner pages, and **Royal Event Medical / Burning Man (Playa)** ops (exclusive `#E8CE44` wrap on `Unit B-3`; full-purple `#43205B`/`#8260A2` UTV &amp; Field Aid Tent). |
| [`spec/08-website-and-collateral-cookbook.md`](spec/08-website-and-collateral-cookbook.md) | Copy-paste **Royal OS Website &amp; Collateral Cookbook**: drop-in `royal-website` components plus Figma, Keynote, Canva, hospital RFP, and Burning Man collateral composition guides. |

---

## Core Brand & Art-Style Tokens

- **Outer Cel-Ink Contour:** `#181A1E` / `#23232A` (uniform closed technical pen weight)
- **Royal Purple (Primary Livery / Logos):** `#43205B` (`--royal-primary`)
- **Brand Purple (Workhorse Accent):** `#572E72` (`--royal-brand`)
- **Dark Purple (Band / Hero Ground):** `#2F193B` (`--royal-dark`)
- **Light Purple (Tertiary / Hover Only):** `#8260A2` (`--royal-light`)
- **Ambulance White / Ice Silver:** `#F7F8FA` / `#D8DFE6`
- **EMS Telemetry:** Code-3 Crimson `#E55353` · Caution Amber `#F07328` · Ready Emerald `#1E7A4D`/`#56B580` · Medical O2 Cyan `#38BDF8` · Shore Power Indigo `#818CF8` · UCSF Blue `#1F4E8C`
- **Event Medical / Playa Extensions:** Playa Yellow `#FFBF00` (`--event-playa-yellow`) · Field Sign Red `#AF1D1E` (`--event-sign-red`)

---

## Complete Asset Inventory (75 Verified Transparent PNGs)

- **42 Multi-Angle Hero & Cutaway Cutouts** (`cutouts/hero/`, 14/14 pixel-locked pairs at `dx=0, dy=0`)
- **10 Clinical & Field Equipment Badges** (`cutouts/badges/`, `256×256` RGBA PNGs)
- **15 Dispatch Map Pins & Roster Thumbnails** (`cutouts/map-pins/`, 7 rotating GPS pins + 8 `320px` roster thumbs)
- **8 Three-Surface QA Proof Sheets** (`previews/`, Obsidian `#0E0F11` / Royal `#2F193B` / White `#FFFFFF`)

### 1. Multi-Angle Fleet Cutouts (`cutouts/hero/`) — 42 Transparent RGBA PNGs (1100px max edge)

| Fleet Family | Service Line / Mission | Angles & Pixel-Locked Cutaways |
|---|---|---|
| **Type III Old Box (Legacy)** (`RoyalBox*`, kit `01-Type-3-Old-Box-Legacy-ALS`) | ALS · Type III Old Box — Legacy White & Purple Livery (distinct from current all-purple Type III boxes) | `Front34`, `SideProfile` ↔ `MechanicalXRay`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (7 assets) |
| **Type III All-Purple CCT Box** (`RoyalCCTBox*`) | CCT · Critical Care RN ICU Box (All-Purple E-450) | `Front34`, `SideProfile`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (6 assets) |
| **Type III NICU Stork Box** (`RoyalNICU*`) | NICU · Neonatal Isolette Specialty Box (Stork Livery) | `Front34`, `SideProfile`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (6 assets) |
| **Type II BLS Ambulance Van** (`RoyalVan*`) | BLS · High-Roof Full-Purple Ford Transit | `Front34`, `SideProfile` ↔ `MechanicalXRay`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (7 assets) |
| **UCSF Benioff Children's CCT** (`RoyalUCSF*`) | Pediatric CCT · White & UCSF Blue Co-Brand E-450 | `Front34`, `SideProfile`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (6 assets) |
| **Black Rock City EMS — Burning Man (`RoyalBRC*`, Unit B-3)** | Official 2025 Burning Man EMS · White & Golden-Yellow (`#E8CE44`) Ford E-350 Type II Raised-Roof Van (kit `06-Event-Medical-and-Playa`) | `Front34`, `SideProfile`, `Rear34` ↔ `Rear34DoorsOpen`, `TopDown` ↔ `CabinTopDown` (6 assets) |
| **Event Medical / Playa Support (`RoyalEvent*`)** | Special Ops · 6×6 Playa Medical UTV & Deployable Field Aid Station Tent ("Care anywhere") | `RoyalEventUTVFront34`, `RoyalEventUTVSideProfile`, `RoyalEventUTVTopDown`, `RoyalEventMedTentFront34` (4 assets) |

### 2. Dispatch Map Pins & Roster Thumbnails (`cutouts/map-pins/`) — 15 PNGs

- **7 Rotating GPS Dispatch Pins (`260px` wide, North-up rooftop Royal Crown / BRC Crest):** `RoyalBoxTopDown_pin.png`, `RoyalCCTBoxTopDown_pin.png`, `RoyalNICUTopDown_pin.png`, `RoyalVanTopDown_pin.png`, `RoyalUCSFTopDown_pin.png`, `RoyalBRCTopDown_pin.png`, and `RoyalEventUTVTopDown_pin.png` — rotate cleanly via `transform: rotate(<heading>deg)` or Mapbox/MapKit bearing.
- **8 Roster Thumbnails (`320px` wide):** `RoyalBoxFront34_thumb.png`, `RoyalCCTBoxFront34_thumb.png`, `RoyalNICUFront34_thumb.png`, `RoyalVanFront34_thumb.png`, `RoyalUCSFFront34_thumb.png`, `RoyalBRCFront34_thumb.png`, `RoyalEventUTVFront34_thumb.png`, and `RoyalEventMedTentFront34_thumb.png`.

### 3. Clinical & Field Equipment Badges (`cutouts/badges/`) — `256×256` Transparent RGBA PNGs (10 Assets)

| Badge File | Authentic Hardware |
|---|---|
| `BadgeFernoGurney.png` | **Ferno POWER X1 / iN∫X** Powered Ambulance Cot |
| `BadgeZollMonitor.png` | **Zoll X Series** Cardiac Monitor-Defibrillator |
| `BadgeO2Tank.png` | Main M-Cylinder Medical Oxygen (O2) & Brass Regulator |
| `BadgeLightbar.png` | SAE Class 1 Emergency LED Roof Lightbar (90 FPM) |
| `BadgeDieselEngine.png` | Commercial V8 Heavy-Duty Turbo-Diesel Powertrain |
| `BadgeBrakeCaliper.png` | Heavy-Duty Commercial Brake Rotor & Royal Purple Caliper |
| `BadgeIsolette.png` | Neonatal / Pediatric Critical Care Transport Isolette Incubator |
| `BadgeVentilator.png` | Portable Critical Care Transport Ventilator (ICU Waveforms) |
| `BadgeMedBag.png` | Royal Purple ALS Trauma & Event Medical MOLLE Jump Pack |
| `BadgeRadioDispatch.png` | Rugged EMS P25 Handheld Dispatch Radio & Lapel Mic |

---

## Reproducible Extraction & Kit Packaging Pipeline (`scripts/`)

```bash
mkdir -p /tmp/swift-cache
# 1. Extract all zero-halo transparent PNGs, GPS map pins, thumbnails, and 3-surface QA sheets from raw/
swift -module-cache-path /tmp/swift-cache scripts/extract_cutouts.swift scripts/manifest.json

# 2. Run programmatic halo, alpha, baseline, and pixel-lock QA verification
swift -module-cache-path /tmp/swift-cache scripts/qa_verify.swift scripts/manifest.json

# 3. Build the clean team-ready Desktop / GitHub distribution kit
python3 scripts/build_kit.py
```

---

## GitHub Pages & Native Binary Storage

- **GitHub Pages (Live Royal OS Hub):** Root [`index.html`](index.html) immediately redirects to [`showcase.html`](showcase.html) with clean relative links (`prototypes/`, `cutouts/`, `spec/`), and [`.nojekyll`](.nojekyll) ensures GitHub Pages serves every folder and asset directly without Jekyll processing. Enable **Settings → Pages → Deploy from branch (`main` / `/root`)** to publish the interactive Royal OS Showcase Hub &amp; both live prototypes with zero build step.
- **Native Git Binaries (Zero Tooling Required):** All 75 PNG cutouts/QA sheets and raw JPGs (~75 MB total, every file &lt;2 MB) are tracked natively as standard Git binaries in [`.gitattributes`](.gitattributes) (no Git LFS required) so GitHub web previews, `git clone`, and GitHub Pages render every image immediately out of the box. [`.gitignore`](.gitignore) keeps local `.DS_Store`, `/tmp/`, and generated `dist/` builds out of commits.

