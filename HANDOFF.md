# Royal Ambulance — Cel-Shaded Fleet Art & Rivian-Grade Design Kit Handoff

> **Welcome to the Royal Ambulance Shared Fleet Art System.**
> Everything in this kit—**75 verified shippable PNGs** (`42` multi-angle fleet/event cutouts with `14` pixel-locked cutaway pairs, `10` authentic Ferno/Zoll/clinical equipment badges, `15` rotating GPS map pins & roster thumbnails, and `8` three-surface QA proof sheets), Rivian-grade in-cab HMI tokens, mobile companion specs, and interactive browser prototypes—is built from **one single source of truth** so our website (`royal-website`), internal dashboards (`web-royal-internal-dashboards`), mobile apps, in-cab MDTs, Burning Man / Black Rock City EMS decks, and executive presentations all feel like one cohesive **Royal Operating System**.

---

## Quickstart by Role

| If you are… | Start here | What you get |
|---|---|---|
| **Updating `royal-website` (Astro 6)** | [`spec/08-website-and-collateral-cookbook.md`](spec/08-website-and-collateral-cookbook.md) §1 | Copy-paste `.astro` components (`FleetStage.astro`, `VehicleCutaway.astro`, `EquipmentGrid.astro`), exact `royal-website/src/styles/tokens.css` hooks, MapLibre GL rotating fleet pins, and `npm run check` guardrails. |
| **Making Collateral, Decks & Social** | [`spec/08-website-and-collateral-cookbook.md`](spec/08-website-and-collateral-cookbook.md) §2 + `01`–`08` PNG folders | Angle-to-format cheat sheet, Figma/Keynote/Canva ground-contact shadow recipes for Dark/Purple/White canvases, and brand color guardrails. |
| **Building Royal OS HMI & Mobile Apps** | [`showcase.html`](showcase.html) · [`prototypes/incab-hmi.html`](prototypes/incab-hmi.html) · [`prototypes/mobile-app.html`](prototypes/mobile-app.html) · [`spec/01`](spec/01-design-system-tokens.md)–[`06`](spec/06-engineering-handoff.md) | Live 15.6" Rivian-class In-Cab & Mobile simulators, W3C DTCG `tokens.json`, `tokens.css`, `hotspots.json`, and SwiftUI / Jetpack Compose / React integration contracts. |

---

## 1. Here’s Everything We Built

Whether you are browsing the GitHub repository (`royal-fleet-art/`) or the packaged Desktop team kit (`Royal-Fleet-Design-Kit/`), every asset is organized cleanly by fleet family and purpose:

| Kit Folder (`Royal-Fleet-Design-Kit/`) | Repo Source Path | What’s Inside | Best For |
|---|---|---|---|
| **`01-Type-3-Old-Box-Legacy-ALS/`** | `cutouts/hero/RoyalBox*` | **Type III Old Box (Legacy)** — Legacy White & Purple Livery (distinct from current all-purple Type III boxes): Front 3/4, Side Profile, **Side Mechanical X-Ray** *(pixel-locked)*, Rear 3/4 Closed & **Doors Open** *(pixel-locked)*, Top-Down Roof & **Roof-Off Cabin Cutaway** *(pixel-locked)*, Pin & Thumb | Legacy fleet archive, ALS Paramedic views, In-Cab HMI, Pre-Trip inspection |
| **`02-Type-3-CCT-All-Purple-Box/`** | `cutouts/hero/RoyalCCTBox*` | Full-purple flagship CCT E-450 box: Front 3/4, Side, Rear Closed/Open *(pixel-locked)*, Top-Down Roof/Cabin Cutaway *(pixel-locked)*, Pin & Thumb | Critical Care Transport (RN + Vent + IV pumps) marketing & dashboards |
| **`03-Type-3-NICU-Stork-Box/`** | `cutouts/hero/RoyalNICU*` | Full-purple NICU Stork livery box: Front 3/4, Side, Rear Closed/Open *(pixel-locked)*, Top-Down Roof/Isolette Cabin Cutaway *(pixel-locked)*, Pin & Thumb | Neonatal ICU specialty transport & hospital partner decks |
| **`04-Type-2-BLS-Van/`** | `cutouts/hero/RoyalVan*` | Full-purple Ford Transit high-roof van: Front 3/4, Side, **Side Mechanical X-Ray** *(pixel-locked)*, Rear Closed/Open *(pixel-locked)*, Top-Down Roof & **Cabin Cutaway** *(pixel-locked)*, Pin & Thumb | BLS IFT medical transport, urban fleet routing, mobile widgets |
| **`05-UCSF-Peds-CCT-Box/`** | `cutouts/hero/RoyalUCSF*` | Co-branded UCSF Benioff Children’s Hospital white & blue box: Front 3/4, Side, Rear Closed/Open *(pixel-locked)*, Top-Down Roof/Pediatric Cabin Cutaway *(pixel-locked)*, Pin & Thumb | UCSF Benioff Children’s partnership pages, pediatric CCT ops |
| **`06-Event-Medical-and-Playa/`** | `cutouts/hero/RoyalBRC*` & `RoyalEvent*` | **Official Burning Man — Black Rock City EMS Ambulance (`Unit B-3`)** (6 full angles w/ full-width front brow LED lightbar, exclusive `#E8CE44` gold diagonal wrap, pixel-locked Rear Doors Open & Cabin Cutaway + GPS Pin + Thumb) + **Event Medical 6×6 UTV** (Royal Purple `#43205B` + Light Purple `#8260A2` + White, zero yellow stripe; Front 3/4, Side, Top-Down GPS Pin + Thumb) + **Royal Event Medical Field Aid Tent** (full Royal Purple `#43205B` roof & valance, white branding, no yellow stripes) (`15` PNGs total) | Royal Event Medical ("Care anywhere"), Black Rock City / Burning Man, SAP Center, PayPal Park |
| **`07-Equipment-Badges/`** | `cutouts/badges/Badge*.png` | **10 transparent `256×256` RGBA badges:** Ferno POWER X1 Cot, Zoll X Series Monitor, Main O2 Tank, LED Lightbar, V8 Diesel Engine, Heavy-Duty Brakes, NICU Isolette, Transport Ventilator, ALS Trauma Jump Bag, P25 Dispatch Radio | Pre-Trip checklists, website equipment callouts, clinical capability sheets |
| **`08-Map-Pins-and-Thumbs/`** | `cutouts/map-pins/*.png` | Rotating North-up `260 px` rooftop-crown GPS dispatch map pins + `320 px` (~85 KB) lightweight roster/widget thumbnails | Live Bay Area & Playa GPS dispatch maps, iOS Home Screen Widgets |
| **`09-QA-Contact-Sheets/`** | `previews/qa_sheet_*.png` | 3-surface visual QA proof sheets (Obsidian `#0E0F11`, Royal Dark Purple `#2F193B`, Crisp White `#FFFFFF`) | Instant zero-halo visual verification for design reviews |
| **`spec/`** | `spec/00`–`08`, `tokens.json`, `tokens.css`, `hotspots.json` | Complete Rivian-grade Design-Level Specification Suite (9 engineering & cookbook docs + W3C DTCG tokens + CSS variables + normalized hotspot coordinates) | Frontend, iOS, Android, Automotive HMI, Brand & Marketing |
| **`prototypes/` & `showcase.html`** | `prototypes/incab-hmi.html`, `prototypes/mobile-app.html`, `showcase.html` | Zero-dependency interactive **15.6" In-Cab HMI Simulator**, **iOS/Android Mobile Companion + Widget Simulator**, and **Unified Spec & QA Hub** (works over HTTP and `file://`) | Executive demos, engineering handoff, live QA testing |
| **`docs/ASSET-QA-REPORT.md`** | `docs/ASSET-QA-REPORT.md` | Automated pixel audit, halo purity checks, union-bbox registration scores, and ground-plane baselines | Engineering & QA sign-off |

---

## 2. How to Use These Assets Today

### For Designers (Figma, Keynote, PowerPoint & Pitch Decks)
1. **Drop Straight Onto Any Background:** Every PNG in folders `01`–`08` is a zero-halo transparent RGBA cutout with a closed `#181A1E` cel-ink outline—ready to place directly on **Obsidian `#0E0F11`**, **Royal Dark Purple `#2F193B`**, **White `#FFFFFF`**, or **Playa Yellow `#FFBF00`** (Event Medical) with zero white fringing.
2. **Ground Every Vehicle:** Never let a vehicle float. Place a soft elliptical shadow underneath the tires (`#000000` @ `45%` blur on dark slides; `#23232A` @ `18%` blur on light slides) spanning ~80% of the vehicle width.
3. **Keep Brand Tokens Exact:**
   - Royal Primary Logo/Livery: `#43205B` · Workhorse Purple: `#572E72` · Dark Band: `#2F193B` · Tertiary Accent: `#8260A2` *(never body text on white!)*
   - Event Medical Playa Yellow: `#FFBF00` · Official BRC `Unit B-3` Gold Wrap: `#E8CE44` · Field Sign Red: `#AF1D1E`
   - Typeface: **Montserrat** (`400`, `600`, `700`, `800` — **zero italics ever**).

### For Web Engineers (`royal-website` & Internal Dashboards)
1. **Import the Single Token Sheet:**
   ```html
   <link rel="stylesheet" href="./spec/tokens.css" />
   ```
   Switch between all 4 production themes with a single attribute on `<html>`:
   `data-theme="obsidian"` | `"daylight"` | `"night-shift"` | `"royal"`.
2. **Pixel-Locked Cross-Dissolves (Zero Layout Shift):** Stack any paired cutout (`RoyalBoxRear34.png` + `RoyalBoxRear34DoorsOpen.png`) inside a `display: grid` container with `grid-area: 1 / 1` and toggle `opacity: 0 ↔ 1` (`320 ms` `--ease-sharp`). For Mechanical X-Ray, animate `clip-path: inset(0 calc(100% - var(--xray-pct)) 0 0)` (`420 ms`).
3. **Rotate Live GPS Map Pins:** Every `*_TopDown_pin.png` faces straight **North (`0°`)**. Rotate directly by AVL GPS bearing: `transform: rotate(${headingDeg}deg)` or Mapbox GL `'icon-rotate': ['get', 'headingDeg']`.
4. **Convert to WebP/AVIF in CI:** Keep lossless PNGs in Git, and serve `WebP (q88)` (~85–140 KB per hero, ~10 KB per badge) or `AVIF` in production builds (see [`spec/06-engineering-handoff.md`](spec/06-engineering-handoff.md)).

### For iOS, Android & Automotive HMI Engineers
1. **Generate Native Theme Structs from `spec/tokens.json`:** `spec/tokens.json` conforms strictly to W3C Design Tokens Community Group (DTCG) format (`$value`, `$type`, `$description`) for direct ingestion by Style Dictionary, SwiftUI `RoyalTokens`, or Jetpack Compose `LocalRoyalTokens`.
2. **Bind Interactive Hotspots & Floor Baselines from `spec/hotspots.json`:** All hotspot `(x, y)` coordinates are normalized `0–100%` (top-left origin), and `groundPlaneBaselines` gives exact per-rig `stageTranslateYPx` so all 5 fleet heroes share one continuous floor plane.
3. **Enforce NHTSA In-Cab Safety Rules (`spec/03-incab-hmi-spec.md`):** Maintain `64×64 px` minimum gloved touch targets, lock out X-Ray/Cutaway/Pre-Trip when `speed > 5 mph` or `gear != PARK`, and cap Night-Shift luminance at `≤ 15 cd/m²` with zero `#FFFFFF` pixels.

---

## 3. How We Build & Extend the Library

Anyone on the team can add a new ambulance livery, specialty vehicle, piece of clinical gear, or festival/Burning Man asset without breaking visual cohesion:

### Step 1 — Author the Raw Cel Master (`raw/<Name>_raw.jpg`)
Lock these exact traits in your art/generation brief (full rules in [`spec/02-cel-shading-art-direction.md`](spec/02-cel-shading-art-direction.md)):
- **Background:** Pure flat studio white `#FFFFFF`, zero baked drop shadow outside tire contact.
- **Linework & Shading:** Uniform closed `#181A1E` technical pen outer silhouette (`3–3.5 px` at 1100 px), crisp `#23232A` panel seams, 2-step flat cel shading from upper front-left key light, cel-slate glass with twin 45° diagonal ice specular slashes.
- **Camera Rig:** Match one of the 4 locked rigs (`Front34` left-facing −38° yaw; `SideProfile` true orthographic cab-left; `Rear34` doors-left +142° yaw; `TopDown` true nadir **facing straight UP / North** with rooftop Royal Crown).
- **Pixel-Locked Pairs:** Always generate `DoorsOpen`, `MechanicalXRay`, and `CabinTopDown` as **direct image-to-image edits** of the closed base master at identical pixel dimensions so chassis outlines never shift.

### Step 2 — Register in `scripts/manifest.json`
Add the asset under `singles`, `pairs` (for union-bbox locking), or `badges` (`size: 256`, `clearHoles: true` for open frames) and list it in the appropriate `sheets` contact sheet.

### Step 3 — Run the 1-Step Extractor & Kit Packager
```bash
mkdir -p /tmp/swift-cache

# 1. Extract zero-halo RGBA PNGs, map pins, thumbs, and 3-surface QA contact sheets
swift -module-cache-path /tmp/swift-cache scripts/extract_cutouts.swift scripts/manifest.json

# 2. Run automated alpha/halo/pixel-lock QA verification
swift -module-cache-path /tmp/swift-cache scripts/qa_verify.swift scripts/manifest.json

# 3. Rebuild the packaged team kit in dist/Royal-Fleet-Design-Kit/ (add --desktop to mirror to ~/Desktop)
python3 scripts/build_kit.py --desktop
```

### Step 4 — Verify & Update Specs
1. Visually inspect the generated 3-surface proof sheet in `previews/qa_sheet_*.png` across Obsidian `#0E0F11`, Royal `#2F193B`, and White `#FFFFFF`.
2. Add any new cutaway hotspot coordinates or ground-plane baseline offsets to `spec/hotspots.json`.
3. Open `showcase.html`, `prototypes/incab-hmi.html`, and `prototypes/mobile-app.html` in a browser to confirm zero broken images and crisp alignment.

---

## 4. Adding This to Our GitHub Design Repo

To publish and maintain this system inside the Collective Edge / Royal GitHub organization (e.g., `collective-edge/royal-fleet-art`):

### Recommended Repository Layout
```text
royal-fleet-art/
├── HANDOFF.md                 # Start here — team guide & quickstart by role
├── README.md                  # Quick technical overview & GitHub Pages setup
├── index.html                 # GitHub Pages instant redirect to showcase.html
├── showcase.html              # Interactive Design Spec Hub & 3-Surface QA Workbench
├── .gitignore                 # Ignores dist/, .DS_Store, local caches
├── .gitattributes             # Native Git binary rules for PNG/JPG + LF text endings
├── .nojekyll                  # Direct static serving on GitHub Pages (zero Jekyll processing)
├── spec/                      # Engineering specs (00–08) + tokens.json/css + hotspots.json
├── prototypes/                # Live 15.6" In-Cab HMI & Mobile Companion simulators
├── cutouts/                   # Production transparent RGBA PNGs (hero/, badges/, map-pins/)
├── previews/                  # 3-surface QA contact sheets
├── docs/                      # ASSET-QA-REPORT.md programmatic verification metrics
├── raw/                       # Source cel masters (native Git binaries, all <2 MB)
└── scripts/                   # manifest.json, extract_cutouts.swift, qa_verify.swift, build_kit.py
```

### Git Storage & GitHub Pages Guidance
1. **Native Git Binary Storage (Zero LFS Required):** All 75 PNGs and source JPGs are committed natively as standard Git binaries (~75 MB total repo size, every individual file `< 2 MB`), with `.gitattributes` marking `*.png`, `*.jpg`, `*.jpeg`, and `*.webp` as `binary` and `.nojekyll` disabling Jekyll processing. This guarantees `git clone`, GitHub web image previews, jsDelivr CDN URLs, and **GitHub Pages** render every cutout and prototype immediately out of the box with zero extra tooling:
   ```gitattributes
   * text=auto eol=lf
   *.png binary
   *.jpg binary
   *.jpeg binary
   *.webp binary
   ```
2. **Exclude `dist/` from Git** (`.gitignore` `dist/`), and publish `Royal-Fleet-Design-Kit.zip` as an attached binary on tagged GitHub Releases (`v1.0.0`, `v1.1.0`) for non-technical designers and executive partners.
3. **Semantic Versioning Rule:**
   - **Patch (`1.0.x`):** Cutout edge cleanup, halo fixes, doc clarifications.
   - **Minor (`1.x.0`):** New fleet vehicles, angles, equipment badges, or Event Medical assets (non-breaking).
   - **Major (`x.0.0`):** Breaking renames in `tokens.json`, `tokens.css`, `hotspots.json`, or `cutouts/` filenames.

### Release Checklist Before Tagging
- [ ] `swift scripts/extract_cutouts.swift scripts/manifest.json` completes with zero errors.
- [ ] All 3-surface QA sheets in `previews/` show zero white halos, crisp `#181A1E` contours, and accurate Royal branding.
- [ ] `spec/tokens.json` and `spec/hotspots.json` parse as valid JSON and every referenced asset path exists on disk.
- [ ] `showcase.html`, `prototypes/incab-hmi.html`, and `prototypes/mobile-app.html` render with zero console errors and zero broken `<img>` tags over both `http://` and `file://`.
- [ ] `dist/Royal-Fleet-Design-Kit/` rebuilt cleanly via `scripts/build_kit.py`.
