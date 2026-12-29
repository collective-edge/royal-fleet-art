# 04 — Mobile Companion & Crew Handset App Specification

> **Target Devices:** iOS `390×844 pt` (iPhone 14/15/16) & `430×932 pt` (Pro Max) `@3x` · Android `412×915 dp` (`xxxhdpi`)
> **Extensions:** iOS Home Screen Widgets (Medium `338×158 pt`, Large `338×354 pt`) · Dynamic Island & Lock Screen Live Activity · Live Bay Area GPS Dispatch Map
> **Reference Direction:** Rivian Mobile App vertical hero vehicle stage + tactile pill controls + pull-up telemetry sheet, adapted strictly for Royal Ambulance crew workflows.

---

## 1. Information Architecture & Tab Structure

The Crew Companion App operates as a focused **4-tab bottom navigation shell** (`56 pt` tab bar + safe-area inset, `48×48 pt` minimum hitboxes):

| Tab | Icon & Label | Primary Purpose |
|---|---|---|
| **1. Rig** *(Home)* | Crown / Ambulance | Vertical cel-shaded vehicle hero, live unit status, 5-pill quick actions, pull-up telemetry & clinical loadout sheet. |
| **2. Bay** | Cutaway / Heart | Interactive Roof-Off Patient Bay cutaway (`RoyalBoxCabinTopDown.png` / per-fleet cutaway) + Pre-Trip Shift Check with equipment badges. |
| **3. Map** | Pin / Radar | Live Bay Area GPS Dispatch Map using rotating `RoyalBoxTopDown_pin.png` & `RoyalVanTopDown_pin.png` pins, geofences, and hospital ER destination cards. |
| **4. Shift** | Checklist / Bell | Crew roster, shift timer, fleet maintenance tickets, and incident handoff log. |

---

## 2. Screen 1 — Vertical Vehicle Hero Stage (`390×844 pt`)

```text
+------------------------------------------+  <- 44 pt iOS Safe Area / Dynamic Island
|  [MEDIC-42 · ALS]       [● AVAILABLE  v] |  <- 48 pt Compact Header (Unit + Live Status Pill)
+------------------------------------------+
|                                          |
|     Bay Area Cel-Shaded Sky & Hills      |  <- Living Atmosphere (Time-of-Day + Weather + Status)
|       (Topographic SVG Parallax)         |
|                                          |
|          +--------------------+          |
|          | RoyalBoxFront34.png|          |  <- Centered Cel-Shaded Hero Cutout (280–320 pt wide)
|          +--------------------+          |     Anchored to Ground Plane + --ground-shadow
|          (==== Ground Pad ====)          |
|                                          |
|  [Pre-Trip] [Doors] [HVAC] [Shore] [C-3] |  <- 56×56 pt Tactile Quick-Action Pill Bar
+------------------------------------------+
|  ============== (grabber) ============== |  <- Pull-Up Telemetry & Clinical Loadout Sheet
|  O2: 2050 PSI  |  Zoll: 98%  |  Bay: 70° |     (3 Detents: Peek 260pt · Half 480pt · Full 760pt)
|  [Ferno Cot: Locked]   [Shore: 120V AC]  |
|  [Diesel: 86% · 340mi] [Brakes: 84% OK]  |
+------------------------------------------+
|    [Rig]     [Bay]     [Map]    [Shift]  |  <- 56 pt Bottom Tab Bar + 34 pt Home Indicator
+------------------------------------------+
```

### Living Bay Area Cel-Shaded Backdrop States
Just like Rivian’s mobile hero, the vertical sky + coastal ridge SVG behind the transparent ambulance PNG reacts automatically to **Bay Area time-of-day, local weather, and unit status**:

| Condition / Unit Status | Sky & Atmosphere Gradient | Status Pill Token | Micro-Visual Cue |
|---|---|---|---|
| **Available (Day / Clear)** | Soft lavender-slate daylight sky (`#E9E0F3 → #F6F4F9`) with cel-ink Marin/East Bay ridge lines | `--status-ready` (`#1E7A4D` / `#56B580`) | Crisp sunlight ground pad, subtle drifting cel cloud layer. |
| **Available (Night / Fog)** | Deep Obsidian (`#1B1329 → #0E0F11`) with stylized Golden Gate / coastal fog ribbon | `--status-ready` (`#56B580`) | Low-glare silhouette rim glow behind roof crown. |
| **En Route / Transporting** | Energetic Royal Purple wash (`#43205B → #0E0F11`) with subtle forward motion contour lines | `--accent-primary` (`#A782CA`) | Subtle pulsing ETA pill (`ETA 06:40 · UCSF ED`) pinned above rig. |
| **On Scene** | Warm dusk amber-violet horizon (`rgba(240,115,40,0.22) → #0E0F11`) | `--status-caution` (`#E9B457` / `#F07328`) | Rear scene flood glow indicator on vehicle tail. |
| **Shore Power / Charging** | Deep Indigo-Purple station bay wash (`rgba(129,140,248,0.26) → #0E0F11`) | `--status-shore` (`#818CF8`) | Subtle animated shore-power pulse ring along curbside charging port. |
| **Code-3 Active** | High-contrast Crimson/Obsidian wash (`rgba(229,83,83,0.26) → #0E0F11`) | `--status-code3` (`#E55353`) | Synchronized 90 FPM crimson/amber cel lightbar reflection across roof. |

### Tactile Quick-Action Pill Bar (`56×56 pt` Circular Buttons)
Five equal-spaced tactile circles (`--touch-mobile-pill: 56px`, `12 px` gap) directly below the vehicle ground pad with `11 px` bold caption underneath:
1. **Pre-Trip:** Opens interactive shift inspection checklist; shows Emerald check dot when `100%` passed or Amber count badge (`2 left`).
2. **Doors:** Toggles vehicle hero between closed/rear-doors-open state (`RoyalBoxRear34.png` ↔ `RoyalBoxRear34DoorsOpen.png`) or sends remote bay-lock command (with biometric/hold confirmation).
3. **Bay HVAC:** 1-tap pre-conditioning (`70°F` ALS/CCT or `76°F` NICU Isolette Hold) — highlights in O2 Cyan (`--status-o2`) while active.
4. **Shore:** Displays live Kussmaul 120V/20A auto-eject shoreline & pure-sine inverter status (`--status-shore` Indigo when plugged in).
5. **Code-3 Test:** Triggers 5-second parked exterior lightbar walk-around self-test (disabled with toast warning if unit is in Drive or on a public roadway).

---

## 3. Pull-Up Telemetry & Clinical Loadout Sheet

Follows iOS/Android native spring detent physics (`stiffness: 320, damping: 32, mass: 1.0`) across **3 detents**:
- **Detent 1 — Peek (`260 pt`):** Always visible below the quick-action pills. Shows the **3-Column Primary Telemetry Strip** (`Main O2 PSI`, `Zoll X Battery %`, `Bay Temp °F`) plus `Ferno Cot Dock` & `Shore Power` status pills.
- **Detent 2 — Half (`480 pt`):** Reveals the **Authentic Clinical Hardware Cards** (`72 pt` rows with `48×48 pt` transparent badges from `cutouts/badges/`):
  - **Ferno POWER X1 / iN∫X Cot** (`BadgeFernoGurney.png`) — `LOCKED · 96% BATT · Track Verified`
  - **Zoll X Series Cardiac Monitor** (`BadgeZollMonitor.png`) — `SELF-TEST PASS · 98% SurePower II`
  - **Main M-Cylinder Medical O2** (`BadgeO2Tank.png`) — `2,050 PSI · ~6.4 hrs @ 10 L/min`
  - **Service-Specific Gear** (`BadgeIsolette.png` on NICU, `BadgeVentilator.png` on CCT, `BadgeMedBag.png` & `BadgeRadioDispatch.png` on Event Medical)
- **Detent 3 — Full (`760 pt`):** Reveals **Chassis & Fleet Maintenance Telemetry**:
  - **V8 Powertrain** (`BadgeDieselEngine.png`) — Diesel `86%` (`340 mi`), DEF `74%`, Coolant `194°F`, Oil Life `68%`
  - **Heavy-Duty Brakes & Tires** (`BadgeBrakeCaliper.png`) — Front Pads `84%`, Rear Pads `78%`, Tire PSI (`75/75/80/80`)
  - **Emergency Lighting** (`BadgeLightbar.png`) — SAE Class 1 All-Heads OK · Night Dim Relay Armed
  - **Active Maintenance Alerts** (zero-state displays crisp Emerald `No Active Chassis Faults · Next PM in 1,420 mi`).

---

## 4. Live Bay Area Dispatch Map Specification

Powers both the **Map Tab** in the Mobile Companion and the **Live Dispatch Web** map canvas using Mapbox GL / Apple MapKit:

### Rotating Branded GPS Map Pins
- **Assets:** `cutouts/map-pins/RoyalBoxTopDown_pin.png` (`260×506` → rendered at `32×62 pt` zoom 14+, `24×46 pt` zoom 11–13) and `cutouts/map-pins/RoyalVanTopDown_pin.png` (`260×500` → rendered at `30×58 pt` zoom 14+). Expanded suites also support `RoyalEventUTVTopDown_pin.png` for festival/Playa deployments.
- **Heading Rotation:** Because top-down masters face strictly **North (`0°`)**, apply direct bearing rotation (`transform: rotate(${headingDeg}deg)` / Mapbox `icon-rotate`). Interpolate GPS heading updates over `300 ms` linear along the shortest angular arc (wrapping across `359° ↔ 0°` cleanly without spinning backward!).
- **Status Halo Rings:** Render a circular `48 pt` halo ring centered beneath the vehicle pin (`z-index` below PNG):
  - `Available`: Ready Emerald `#56B580` (solid `2 px` ring)
  - `En Route`: Royal Lavender `#A782CA` (soft `2 px` ring + forward cone)
  - `On Scene`: Caution Amber `#F07328` (steady glow)
  - `Code-3`: Code-3 Crimson `#E55353` (pulsing `667 ms` radar ripple)
  - `Shore Power / Station`: Shore Indigo `#818CF8` (dashed ring)
- **Clustering Rule (Zoom < 11):** When `≥ 3` Royal units overlap within `44 pt` screen distance, collapse into a crisp **Royal Dark Purple `#2F193B` cluster pill** bordered in `#A782CA` displaying the white Royal Crown mark + tabular count (`5`). If any unit inside the cluster is **Code-3**, elevate that unit **out of the cluster** as a standalone top-layer pin so emergency units are never hidden!
- **Geofence States:** Hospital ED receiving bays (UCSF Parnassus, UCSF Benioff Oakland, Stanford, SFGH) render as subtle `1.5 px` dashed `--status-ucsf` / `--accent-primary` polygon zones; crossing a geofence triggers an automatic 1-tap `ARRIVED AT ED` confirmation pill in the bottom map drawer.

---

## 5. iOS Home Screen Widgets & Dynamic Island Live Activity

### 5.1 Medium Widget (`338×158 pt` — `systemMedium`)
- **Left Half (`160 pt`):** Active assigned unit (`RoyalBoxFront34_thumb.png` `320px` crisp `@2x` cutout) over subtle Obsidian/Royal cel gradient + status dot (`AVAILABLE` / `SHORE`).
- **Right Half (`178 pt`):** Unit callsign (`MEDIC-42` `16 pt` bold Montserrat), Shift countdown (`06h 14m left`), and 2 stacked tabular mono telemetry pills: `O2 2050 PSI` (`--status-o2`) and `ZOLL 98%` (`--status-ready`).
- **Tap Deep-Link:** `royalcrew://unit/MEDIC-42/stage`

### 5.2 Large Widget (`338×354 pt` — `systemLarge`)
- **Top Band (`180 pt`):** Full-width hero cel-shaded vehicle cutout with Bay Area horizon tint, unit ID, and live status badge.
- **Middle Band (`96 pt`):** 2×2 telemetry grid (`O2 PSI`, `Bay Temp`, `Cot Dock`, `Diesel Range`).
- **Bottom Band (`78 pt`):** 3 interactive AppIntent quick buttons (`Pre-Trip`, `Bay HVAC`, `Open Map`) — iOS 17+ interactive widget buttons (`48 pt` tall).

### 5.3 Dynamic Island & Lock Screen Live Activity (Active Transport & Pre-Trip)
- **Compact Leading:** Crisp `20×20 pt` Royal Crown mark (or mini pulsing Crimson dot in Code-3).
- **Compact Trailing:** Live tabular ETA (`06:40` mono) or Pre-Trip progress (`5/6`).
- **Expanded Dynamic Island (`~360×160 pt`):**
  - Top row: `MEDIC-42 · CODE-3` (Crimson pill) + Destination `UCSF Benioff ED`
  - Middle row: Horizontal cel progress track showing a tiny `RoyalBoxSideProfile` icon advancing toward the hospital badge + live ETA `06:40` (`28 pt` mono)
  - Bottom row: Glanceable `O2 1980 PSI` · `BAY 70°F` · `1-Tap Arrived` button.
- **Lock Screen Live Activity Card:** Uses `--bg-surface-1` (`#15171C`) with `1 px` `--border-default` so it never blinds the crew on a 3:00 AM Lock Screen glance.
