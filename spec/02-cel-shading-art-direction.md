# 02 — Cel-Shaded Fleet Art Direction Bible

> **Rivian Gen-2 / Unreal Engine Cel-Shaded Visual Language for Royal Ambulance**
> Covers all **75 verified shippable PNGs** (`42` multi-angle fleet/event heroes with `14` pixel-locked pairs, `15` map-pins/thumbs, `10` equipment badges, and `8` three-surface QA proof sheets) and establishes the repeatable authoring contract for future Royal rigs.

---

## 1. Visual Thesis: Why Stylized Cel-Shading Beats Photorealism in EMS HMI

Rivian’s Gen-2 Unreal Engine HMI proved that a bespoke, storybook-crisp cel-shaded digital twin outperforms photorealistic 3D renders inside a moving vehicle:
1. **Instant Silhouette Legibility (< 0.5 s):** Closed `#181A1E` outer ink contours and clean 2-step value planes separate immediately against dark obsidian, night-shift low-glare, royal purple, and bright daylight canvases without muddy reflections.
2. **Authentic Brand Fidelity:** Royal Ambulance’s legacy white-and-purple Type III Old Box (Legacy), current all-purple Type III CCT/NICU & Type II BLS rigs, NICU Stork graphics, and UCSF Benioff Children’s co-branded blue boxes read unmistakably at both `1100 px` hero scale and `260 px` GPS map-pin scale.
3. **Zero Uncanny Valley & Low GPU Cost:** Pre-extracted transparent RGBA cutouts with pixel-locked state overlays deliver 60 fps transitions on embedded MDT tablets, iOS/Android handsets, and web browsers without multi-megabyte WebGL mesh downloads.

---

## 2. Camera Rig & Projection Standards

Every Royal Ambulance asset conforms to one of **four locked virtual camera rigs** so every vehicle in the fleet shares identical perspective convergence, elevation, and floor-plane grounding:

| Camera Rig | Projection | Azimuth / Pitch | Framing & Facing Rule | Canonical Output Size | Assets Using Rig |
|---|---|---|---|---|---|
| **1. Hero Front 3/4** | Mild telephoto perspective (`70–85 mm` equiv., minimal foreshortening) | `−38°` yaw (front-left driver side forward), `+11°` slight downward eye-level pitch | Front grille faces **left**, full flank visible on right; tires grounded cleanly near `95.9%` vertical height | `1100 px` max width (`1072×689` to `1086×713`) | `RoyalBoxFront34`, `RoyalCCTBoxFront34`, `RoyalVanFront34`, `RoyalNICUFront34`, `RoyalUCSFFront34`, `RoyalBRCFront34`, `RoyalEventUTVFront34` |
| **2. Orthographic Side Profile** | True orthographic (`0°` perspective distortion) | `−90°` yaw (driver-side broadside), `0°` pitch | Cab faces **left**; wheel centers collinear on horizontal ground axis; identical union bbox for X-Ray pairs | `1100×520` (4 Type III Boxes) · `1100×519` (Van) · `1100×502` (BRC B-3) · `1100×600` (UTV) | `RoyalBoxSideProfile` ↔ `XRay`, `RoyalVanSideProfile` ↔ `XRay`, `RoyalCCTBox*`, `RoyalNICU*`, `RoyalUCSF*`, `RoyalBRC*`, `RoyalEventUTV*` |
| **3. Hero Rear 3/4** | Mild telephoto perspective (`75 mm` equiv.) | `+142°` yaw (rear double doors + flank), `+12°` pitch | Union-bbox padded so 270° open doors never clip or shift chassis (`RoyalBRC*` uses driver-side rear 3/4 matching 2025 BRC reference) | `1100×640` (4 Type III Boxes) · `1100×587` (Van) · `1100×633` (BRC B-3) | All **6** Ambulance `Rear34` ↔ `Rear34DoorsOpen` locked pairs |
| **4. Vertical Top-Down (Nadir)** | True orthographic nadir | `0°` yaw (**front hood pointing strictly North / `0°` up**), `+90°` top-down | Centerline bisects `x = 50.0%`; allows direct CSS/Mapbox `rotate(headingDeg)` without angular offset correction | `565×1100` (4 Type III Boxes) · `568×1093` (Van) · `568×1094` (BRC B-3) · `485×1100` (UTV) · `260 px` pins | All **6** Ambulance `TopDown` ↔ `CabinTopDown` locked pairs + `RoyalEventUTVTopDown` + **7** `*_pin.png` |

> **Critical Map-Bearing Convention:** Because all Top-Down assets point straight **North (12 o’clock = `0°`)**, a GPS bearing of `035° NE` rotates the asset by `+35°` clockwise (`transform: rotate(35deg)`). Never mirror or rotate top-down masters horizontally, as that breaks driver-side vs. curbside medical equipment orientation (Zoll monitor and Main O2 cylinder sit on the **driver-side left action wall**; squad bench and side stepwell sit on the **curbside right wall**).

---

## 3. Linework & Stroke Weight Hierarchy

All illustrations emulate a crisp technical drafting pen with closed shapes (zero sketchy/broken lines):

| Stroke Tier | Color | Relative Weight (at 1100 px Master) | Usage |
|---|---|---|---|
| **Tier 1 — Outer Silhouette Ink** | `#181A1E` | `3.0–3.5 px` uniform closed contour | Full exterior silhouette of body, mirrors, lightbar, tires, and bumpers. Provides contrast armor on `#FFFFFF` Daylight surfaces. |
| **Tier 2 — Major Structural Seams** | `#181A1E` / `#23232A` | `2.0–2.5 px` | Cab-to-module gap, door outlines, wheel well arches, rear chevron bumper perimeter, interior Ferno cot frame. |
| **Tier 3 — Interior Panel & Equipment Detail** | `#23232A` | `1.25–1.75 px` | Compartment latches, Ford grille slats, stepwell diamond-plate crosshatching, Zoll X Series buttons, X-Ray driveline bolts. |
| **Tier 4 — Cutaway Ghost Shell (X-Ray Only)** | `#23232A` @ `35–45%` alpha | `1.5 px` | Semi-translucent exterior livery shell layered over full-ink opaque mechanicals (V8 engine, transmission, driveshaft, Ferno cot, dually axle). |

---

## 4. Two-Step Cel Shading, Rim Lighting & Material Treatment

### Lighting Rig
- **Key Light:** Soft directional studio key from upper front-left (`azimuth −35°`, `elevation +52°`), casting clean hard-edged cel terminator planes—never airbrushed muddy gradients.
- **Step 1 (Base Fill):** True flat brand/livery color (`#43205B` Royal Purple, `#F7F8FA` Ambulance White, `#1F4E8C` UCSF Blue).
- **Step 2 (Cel Shadow Plane):** Single hard-stepped value shift downward (`#2F193B` on Royal Purple, `#D8DFE6` Ice Silver on Ambulance White, `#143563` on UCSF Blue) applied to lower body skirts, recessed wheel wells, and away-facing cab flanks.
- **Step 3 (Specular Rim / Diagonal Sheen):** Clean `1–2 px` hard-edge highlight along roof brows, hood creases, and purple body chamfers (`#FFFFFF` @ `75%` on white panels; `#8260A2` / `#A782CA` on purple panels).

### Glass, Chrome & Emergency Lens Rules
- **Windshields & Windows:** Dark slate-tinted cel glass (`#363C47` base, `#232730` lower shadow) with **two parallel 45° diagonal white-ice specular slash bands** (`#E8EEF5` @ `18–26%` alpha). Interior cab silhouettes (steering wheel, seats) read subtly behind the tint.
- **Chrome & Diamond Plate (Bumpers, Grilles, Wheels):** Hard-banded 3-tone metallic cel steps (`#F7F8FA` → `#BCC5D0` → `#5E6672`) with crisp `#23232A` ink facets. Never use photorealistic environment-map reflections.
- **Emergency Lenses:** Crimson `#E55353` and Amber `#F07328` are **strictly confined** to SAE Class 1 rooftop lightbars, perimeter flashers, clearance markers, and rear brake clusters. Each lens carries a tiny crisp white inner core highlight so it reads as backlit polycarbonate even when idle; active Code-3 glow is composited dynamically in the UI layer (see [`spec/05-motion-and-interaction-spec.md`](05-motion-and-interaction-spec.md)).

---

## 5. Ground-Plane Baseline Alignment Math

Because the 5 Front 3/4 hero rigs have slightly different aspect ratios (Ford Transit high-roof van vs. Ford E-450 modular boxes with lightbar variations), naïve vertical centering causes vehicles to "hop" up and down when switching service-line modes.

Every hero PNG in `cutouts/hero/` is extracted with a uniform `2.5%` outer padding (`25–26 px`). UI stages **MUST** anchor all vehicles to a single shared floor line (`bottomContactPct = 95.92%` reference floor, measured from top of canvas to the near-front tire contact center per `docs/ASSET-QA-REPORT.md`):

| Service Line | Asset (`cutouts/hero/`) | Canvas (`W×H`) | Aspect Ratio | Near-Front Tire Contact `(x, y)` | `bottomContactPct` | Stage CSS Offset (`translateY`) | Stage Scale | Ground Shadow Width |
|---|---|---|---|---|---|---|---|---|
| **BLS** | `RoyalVanFront34.png` | `1100×648` | `1.698` | `(499, 622)` | `95.99%` | `+1 px` | `0.98` | `78%` |
| **ALS** *(ref)* | `RoyalBoxFront34.png` | `1100×686` | `1.603` | `(483, 658)` | `95.92%` | `0 px` | `1.00` | `82%` |
| **CCT** | `RoyalCCTBoxFront34.png` | `1100×686` | `1.603` | `(483, 658)` | `95.92%` | `0 px` | `1.00` | `82%` |
| **NICU** | `RoyalNICUFront34.png` | `1100×622` | `1.768` | `(418, 596)` | `95.82%` | `+2 px` | `1.06` | `84%` |
| **UCSF CCT** | `RoyalUCSFFront34.png` | `1072×689` | `1.556` | `(478, 662)` | `96.08%` | `−1 px` | `0.99` | `82%` |
| **EVENT / PLAYA (UTV)** | `RoyalEventUTVFront34.png` | `1086×713` | `1.523` | `(400, 686)` | `96.21%` | `−1 px` | `0.96` | `80%` |
| **EVENT / PLAYA (BRC B-3)** | `RoyalBRCFront34.png` | `1100×644` | `1.708` | `(492, 617)` | `95.81%` | `+1 px` | `0.99` | `80%` |

### Ground Contact Shadow Formula
Never bake shadows into transparent vehicle PNGs (baked shadows break across Obsidian, Royal, and Daylight themes). Instead, render a **two-layer UI contact shadow** directly beneath the vehicle floor plane:
1. **Ambient Floor Pad:** Elliptical CSS radial gradient (`--ground-shadow`) centered at `bottom: 6%`, height `14%` of stage, width per table above (`78%–84%`).
2. **Tight Tire-Contact Shadow:** `filter: var(--rig-filter)` (`drop-shadow(0 18px 26px rgba(0,0,0,0.52))` on Obsidian; `rgba(35,35,42,0.22)` on Daylight) grounding the tires without creating a glowing halo around white roof edges.

---

## 6. Royal Ambulance Livery & Authentic Equipment Rules

### Official Brand Mark & Livery Zones (Zero AI-Garbled Typography)
1. **5-Point Royal Crown + 6-Arm Star of Life:** Must match `royal-brand-kit/assets/logos/crown-*.svg` geometry—five rounded points with pearls, circular ring enclosure, crisp Star of Life centered inside the crown base.
2. **Wordmarks:** Official `Montserrat` uppercase `ROYAL AMBULANCE` (plus service sub-line `PARAMEDIC UNIT`, `CRITICAL CARE TRANSPORT NURSE UNIT`, `NEONATAL INTENSIVE CARE UNIT`, or co-branded `UCSF Benioff Children’s Hospitals`).
3. **Mandatory Placement Zones:**
   - **Front Box Brow:** `ROYAL AMBULANCE` centered above windshield between upper crimson/clear Class 1 flashers.
   - **Side Module / Van Flank:** Enclosed Royal Crown mark left of stacked `ROYAL AMBULANCE` wordmark; diagonal purple/white chamfer stripe flowing into lower body beltline.
   - **Rear Double Windows:** Twin centered circular Royal Crown emblems (one on each rear window) + rear NFPA diagonal purple-and-white reflective bumper chevrons on Type III boxes.
   - **Rooftop (Top-Down Map Pins):** Oversized high-contrast Royal Crown centered on the rear roof deck (purple `#43205B` crown on white Type III box roof; `#FFFFFF` white crown on full-purple Type II van roof) for instant dispatch map brand recognition.

### Authentic Clinical Hardware Accuracy (`cutouts/badges/` & Cutaways)
Royal Ambulance deploys **Ferno** and **Zoll** clinical hardware—generic red-cross clip art or competitor yellow cots are strictly forbidden:
- **Ferno POWER X1 / iN∫X Powered Cot (`BadgeFernoGurney.png`, `RoyalBoxCabinTopDown.png`, `RoyalBoxMechanicalXRay.png`, Rear Doors Open):** Brushed ice-silver aluminum X-frame hydraulic undercarriage, matte charcoal locking casters, **Royal Purple `#572E72` / `#8260A2` contoured mattress**, and black 5-point patient restraint harness with metallic buckles.
- **Zoll X Series Cardiac Monitor-Defibrillator (`BadgeZollMonitor.png`, `RoyalBoxCabinTopDown.png`):** Compact ruggedized charcoal chassis with **Royal Purple corner impact bumpers**, top carry handle, green/cyan/amber 3-trace live ECG + SpO2 + EtCO2 screen, and tactile orange/gray function keys on the right bezel.
- **Main M-Cylinder Medical O2 (`BadgeO2Tank.png`):** Standard US medical oxygen brushed aluminum cylinder with **Emerald Green `#1E7A4D` shoulder**, brass/chrome CGA-540 regulator dial, and Royal Purple retention collar.
- **Expanded Specialty & Event Medical Hardware (`spec/07`):** Neonatal Transport Isolette (`BadgeIsolette.png` — clear thermal canopy + vital display + Royal Purple bumpers), Portable Critical Care Ventilator (`BadgeVentilator.png` — live pressure/flow waveforms), Royal Purple ALS/Event Jump Pack (`BadgeMedBag.png` — Star of Life patch + MOLLE), and P25 Encrypted Handheld Dispatch Radio (`BadgeRadioDispatch.png` — Motorola APX-class with shoulder mic).

---

## 7. Alpha Extraction, Pixel-Lock & Zero-Halo QA Gates

Every new or regenerated asset MUST pass the automated pipeline (`scripts/extract_cutouts.swift`) and all five release gates before merging into `cutouts/`:

| Gate | Requirement | Verification Method |
|---|---|---|
| **Gate 1 — White-Ambulance-Safe Extraction** | Strict exterior border BFS flood-fill (`thresh: 240–242`, `satMax: 12–14`) so white Type III roof and body panels inside `#181A1E` closed contours are **100% opaque (`alpha = 255`)**. | Automated interior alpha hole check + visual inspection on Obsidian `#0E0F11` & Royal `#2F193B`. |
| **Gate 2 — 2-Ring Anti-Aliased Edge De-Fringing** | Un-premultiply and de-matte 2-pixel border rings against `#FFFFFF` so zero bright white/gray fringe appears on dark grounds. | Inspect 3-surface contact sheets (`previews/qa_sheet_*.png`) at 200% zoom across `#0E0F11`, `#2F193B`, and `#FFFFFF`. |
| **Gate 3 — Union-BBox Pixel-Lock Registration** | Paired state assets (`Side/XRay`, `Rear/RearOpen`, `TopDown/CabinTopDown`) MUST share identical pixel dimensions (`W×H`) via `resA.bbox.union(resB.bbox)`. | Toggle opacity `0 ↔ 1` at 200% zoom: chassis silhouette, wheels, mirrors, and side logos must show **0.0 px drift**. |
| **Gate 4 — Open-Frame Badge Hole Clearing** | Badges with open structural geometry (`BadgeFernoGurney`, `BadgeZollMonitor`, `BadgeDieselEngine`, `BadgeBrakeCaliper`) run `clearHoles: true` (`comp.count >= 40`) to clear interior white cutouts cleanly. | Verify interior transparency inside gurney X-frame and brake caliper slots on Royal `#2F193B`. |
| **Gate 5 — Brand & Spelling Integrity** | 100% legible Montserrat wordmarks, 5-point crown, 6-arm Star of Life, accurate Ferno/Zoll colors, zero garbled text. | Human/verifier visual sign-off on high-res cutouts before publishing. |

---

## 8. Repeatable Art-Generation Guide for Future Royal Rigs

When Royal Ambulance adds a new fleet platform (e.g., Sprinter Type II, Electric e-Transit BLS, Mobile Stroke Unit, or Pediatric Helicopter/Supervisor SUV):
1. **Generate Raw Master on Pure `#FFFFFF`:** Author in `raw/<AssetName>_raw.jpg` using the exact camera rig azimuth/pitch from Section 2, specifying `#181A1E` closed outer ink contour, 2-step cel shading, zero baked ground shadow, and official Royal Purple `#43205B`/`#572E72` livery.
2. **Chain State Pairs from the Locked Master:** Generate state variants (`DoorsOpen`, `MechanicalXRay`, `CabinTopDown`) strictly as image-to-image edits of the locked master at identical pixel resolution so unchanged body panels remain pixel-registered.
3. **Register in `scripts/manifest.json`:** Add under `singles`, `pairs`, or `badges` with `maxWidth: 1100` (or `maxHeight: 1100` for top-down, `size: 256` for badges), `thresh: 242` / `satMax: 12` for white-dominant rigs or `thresh: 240` / `satMax: 14` for full-purple rigs.
4. **Run Deterministic 1-Step Extraction:**
   ```bash
   mkdir -p /tmp/swift-cache
   swift -module-cache-path /tmp/swift-cache scripts/extract_cutouts.swift scripts/manifest.json
   ```
5. **Measure & Register Baselines:** Record `bottomContactPx` and normalized hotspot coordinates in [`spec/hotspots.json`](hotspots.json) and verify all 8 QA sheets in `previews/`.
