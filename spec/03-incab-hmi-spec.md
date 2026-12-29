# 03 — In-Cab Infotainment HMI Specification

> **Target Hardware:** 15.6" Center Infotainment Display (`2560×1440` physical @2x → **`1280×720` logical px**, 16:9 landscape; scales cleanly to `1440×900` & `1280×800` MDT tablets) + 12.3" Driver Cluster Strip (`1920×720` physical @2x → **`960×360` logical px**, 8:3 ultrawide).
> **Governing Safety Standard:** NHTSA Phase 1 Visual-Manual Driver Distraction Guidelines (`≤ 2.0 s` single glance, `≤ 12.0 s` TEORT, moving-vehicle lockouts at `> 5 mph` / non-Park).

---

## 1. 15.6" Center Display Pixel Grid Architecture (`1280×720` Logical / `2560×1440` @2x)

Inspired directly by Rivian Gen-2’s driver-first spatial ergonomics, the vehicle stage owns **65% of the active workspace**, flanked on the left by a persistent driver-reachable quick dock (zero deep menu trees) and on the right by a single contextual clinical/vehicle drawer.

```text
+--------------------------------------------------------------------------------------------------------+
| [ZONE A: TOP TELEMETRY STATUS BAR — 1280 × 56 px]                                                      |
| Unit ID · Shift · Service Mode · Bay Area Temp · O2 PSI · Shore/Batt · Gear (P/R/N/D) · Theme · Clock  |
+--------+----------------------------------------------------------------+------------------------------+
| ZONE B |                                                                | ZONE D                       |
| DRIVER |            ZONE C: LIVE CEL-SHADED VEHICLE STAGE               | CONTEXTUAL CLINICAL &        |
| QUICK  |                       832 × 664 px                             | VEHICLE DRAWER               |
| DOCK   |             (65% width · 92.2% height below bar)               | 360 × 664 px                 |
| 88 px  |                                                                |                              |
| wide   |   [Floating Top-Left: Service-Line / Angle Switcher Pills]     |  Tabs (Park):                |
|        |                                                                |   1. Clinical Loadout        |
| [Rig]  |                 +--------------------------+                   |   2. Bay Climate & Lights    |
| [Door] |                 |   Interactive Cel Rig    |                   |   3. Pre-Trip Inspection     |
| [HVAC] |                 |   + Pixel-Locked Pairs   |                   |   4. Mechanical Telemetry    |
| [O2]   |                 |   + Equipment Hotspots   |                   |                              |
| [Code3]|                 +--------------------------+                   |  Drive (>5 mph):             |
| ------ |                 (====== Ground Shadow =====)                   |   Auto-collapses to          |
| [Theme]|   [Floating Bottom-Center: State Controls / X-Ray Scrubber]    |   Glanceable Telemetry Card  |
+--------+----------------------------------------------------------------+------------------------------+
```

### Exact Zone Geometry & Layout Contract

| Zone | Logical Dimensions (`1280×720`) | Physical `@2x` (`2560×1440`) | Padding / Internal Grid | Persistence & Ergonomic Notes |
|---|---|---|---|---|
| **Zone A — Top Status Bar** | `1280 × 56 px` | `2560 × 112 px` | `0 20 px`, `16 px` flex gap | Always visible. Houses: Royal Crown mark + Unit ID (`MEDIC-42` mono), Shift (`DAY · 07:00–19:00`), Gear indicator (`P` / `D` pill), live O2 (`2050 PSI` O2 Cyan), Shore/House Batt (`120V SHORE` / `14.1V`), Diesel (`86%`), Bay Area Ambient (`64°F SF`), Theme Switcher (`Obsidian` / `Daylight` / `Night-Shift`), and `24h` tabular clock. |
| **Zone B — Driver Quick Dock** | `88 × 664 px` (pinned **left**, closest to driver’s right hand) | `176 × 1328 px` | `12 px 8 px`, `12 px` vertical gap | Every button is **`72×72 px`** (`--touch-incab-primary`), gloved-hand accessible without leaning across the cab. Contains 5 primary actuators: **Vehicle Stage**, **Rear Doors**, **Bay HVAC**, **Pre-Trip Check**, and **CODE-3** (bottom-anchored crimson actuator with tactile ring), plus a bottom utility toggle for **Night-Shift Dimming**. |
| **Zone C — Live Cel-Shaded Rig Stage** | `832 × 664 px` (`65.0%` width) | `1664 × 1328 px` | `20 px` inset HUD margins | Full-bleed living Bay Area cel-shaded sky + topographic contour horizon SVG reacting to active service mode. Houses the transparent RGBA vehicle cutout anchored to the unified ground plane (`bottomContactPct = 95.92%`), elliptical `--ground-shadow`, floating top-left angle selector (`Front 3/4`, `Side / X-Ray`, `Rear / Doors`, `Top-Down / Bay`), and floating bottom-center state bar (`Open Rear Doors`, `Mechanical X-Ray` + scrub slider, `Roof-Off Cutaway`). |
| **Zone D — Contextual Clinical & Vehicle Drawer** | `360 × 664 px` (`28.1%` width) | `720 × 1328 px` | `20 px` inner padding, `12 px` card gaps | Solid `--bg-surface-1` with `1px` left `--border-default`. Displays active service-line clinical specs, interactive Bay HVAC dual-zone stepper, Pre-Trip shift inspection list (powered by `cutouts/badges/*.png`), or selected Hotspot inspection popover. Never requires tiny scrollbars in Drive. |

---

## 2. Interactive Vehicle Stage & Controls

### 2.1 Service-Line Mode Switcher (`BLS · ALS · CCT · NICU · UCSF · EVENT`)
Accessible via a crisp horizontal segmented bar at the top of Zone C (each pill minimum `64 px` height in-cab or `48 px` compact on 1280×800):
- Switching service lines updates:
  1. **Active Vehicle Cutout** (`cutouts/hero/*Front34.png`) with exact ground-plane `stageTranslateYPx` from [`spec/hotspots.json`](hotspots.json) so tire contact never hops.
  2. **Living Bay Area Cel Atmosphere:** Radial gradient sky wash + multi-layer SVG topographic ridge parallax (`--dur-mode-shift: 520ms`, `--ease-decelerate`).
  3. **Suspension Stance Micro-Motion:** Subtle `3–6 px` pneumatic settle animation mimicking Rivian’s ride-height shift.
  4. **Clinical Loadout Drawer:** Automatically populates the rig’s authentic crew, monitor, cot, gas supply, and equipment badges (`BadgeFernoGurney`, `BadgeZollMonitor`, `BadgeO2Tank`, `BadgeIsolette`, `BadgeVentilator`, etc.).

### 2.2 Multi-Angle & Pixel-Locked Cutaway Controls
Every fleet family supports seamless angle switching on Zone C without leaving the stage:

| View Mode | Paired Assets (Type III Old Box (Legacy) Example) | Interactive Controls | Motion Spec |
|---|---|---|---|
| **Front 3/4 Hero** | `RoyalBoxFront34.png` (and per-fleet `RoyalCCTBox*`, `RoyalNICU*`, `RoyalVan*`, `RoyalUCSF*`, `RoyalEventUTV*`) | Service-line switcher, Code-3 lightbar glow preview, rear kneel suspension toggle | `520 ms` `--ease-decelerate` |
| **Rear 3/4 + Doors** | `RoyalBoxRear34.png` ↔ `RoyalBoxRear34DoorsOpen.png` *(and Van/CCT/NICU/UCSF pairs)* | **`64 px` tall tactile toggle:** `Open Rear Doors` / `Close Rear Doors`. Shows rear auto-flood lighting indicator and clickable rear hotspots (`spec/hotspots.json` `box-rear-doors` / `van-rear-doors`). | `320 ms` pixel-locked opacity dissolve (`0 px` chassis drift) |
| **Side Profile + Mechanical X-Ray** | `RoyalBoxSideProfile.png` ↔ `RoyalBoxMechanicalXRay.png` *(and Type II Van pair)* | **Dual Control:** 1-tap `Mechanical X-Ray` toggle **PLUS** a `64 px`-tall thumb-friendly **X-Ray Sweep Slider (`0%–100%`)** driving CSS `clip-path: inset(0 calc(100% - var(--xray-pct)) 0 0)` with a glowing `#A782CA` vertical scan line! Clickable powertrain/brake/inverter hotspots (`mechanical-xray`). | `420 ms` `--ease-sharp` sweep (instant `0 ms` while dragging slider) |
| **Top-Down + Roof-Off Patient Bay** | `RoyalBoxTopDown.png` ↔ `RoyalBoxCabinTopDown.png` *(and Van/CCT/NICU/UCSF pairs)* | 1-tap `Roof-Off Cutaway` toggle revealing interior bay with 7 numbered interactive hotspots (`cab-mdt`, `med-vault`, `airway-seat`, `zoll-monitor`, `ferno-cot`, `main-o2`, `squad-bench`). Tapping any hotspot opens its live telemetry & shift-check card in Zone D. | `380 ms` pixel-locked opacity dissolve + `120 ms` staggered hotspot pop-in |

### 2.3 Patient-Bay HVAC & Cabin Lighting Controls
- **Dual-Zone Independent Setpoints:** Front Cab (`68°F`) and Rear Patient Bay (`70°F`, or `76°F` NICU Isolette Thermal Hold).
- **Gloved Stepper Geometry:** Oversized `64×64 px` `−` and `+` buttons flanking a `28 px` tabular monospace temperature readout (`--fs-telemetry-lg`).
- **One-Tap Bay Lighting Presets:** `TRAUMA FULL` (100% overhead LED), `EXAM DIM` (50% neutral), `NIGHT BLUE` (low-glare tactical blue for night transport), and `EXT SCENE` (curbside & rear load floodlights).

### 2.4 Emergency Code-3 Lightbar & Siren Takeover State
When the driver taps the bottom-left **CODE-3** actuator (or activates the hardware Whelen/Federal Signal console switch):
1. **Glanceable Emergency Takeover Banner:** A `48 px` high-contrast Code-3 Crimson strip (`--status-code3` with white `700` Montserrat uppercase text) locks cleanly below Zone A displaying: `CODE-3 ACTIVE · LIGHTBAR 90 FPM · SIREN: WAIL · PRIORITY ROUTE` with a single `64 px` `CANCEL` / `SIREN MODE` (`WAIL` / `YELP` / `PHASER` / `SILENT`) selector.
2. **Cel-Shaded Lightbar Stage Glow:** Synchronized dual-lobe Crimson (`#E55353`) and Amber/White (`#F07328`) radial cel bloom pulses across the vehicle’s rooftop lightbar and horizon floor at **90 FPM (`667 ms` cycle)**—strictly compliant with SAE J845/J595 Class 1 (`60–120 FPM`) and safe against photosensitive seizure triggers.
3. **Distraction Suppression:** All non-essential inspection panels dim automatically so the driver sees only Speed/ETA, Bay O2, Code-3 siren mode, and Bay HVAC.

### 2.5 Pre-Trip Shift Inspection Flow (Park-Only)
- Displays a 6-point (or 10-point expanded) visual checklist powered by `cutouts/badges/*.png` (`BadgeFernoGurney`, `BadgeZollMonitor`, `BadgeO2Tank`, `BadgeLightbar`, `BadgeDieselEngine`, `BadgeBrakeCaliper`, plus `BadgeIsolette`/`BadgeVentilator` on NICU/CCT).
- Each row is `72 px` tall with `48×48 px` badge thumbnail, live sensor readout (`2050 PSI`, `98% BATT`), and a `64×64 px` single-tap `PASS` / `FLAG` toggle.
- Completing all items stamps the shift readiness header `PRE-TRIP VERIFIED · 07:12` in Ready Emerald (`--status-ready`) and syncs immediately to the Crew Mobile Companion and Live Dispatch Web.

---

## 3. 12.3" Driver Cluster Strip Specification (`960×360` Logical / `1920×720` @2x)

Positioned directly behind the steering wheel (eyes-forward peripheral zone, non-touch). Uses **Obsidian Night** or **Night-Shift Low-Glare** exclusively (never Daylight white behind the wheel at night).

| Cluster Zone | Logical Width | Contents | Typography & Color Rules |
|---|---|---|---|
| **Left Telemetry Pod** | `260 px` | Active Service Mode pill (`ALS · MEDIC-42`), Main O2 bar (`2050 PSI` `--status-o2`), Diesel Range (`340 mi`), House Battery (`14.1 V`), Shore Power warning (`UNPLUGGED` / `SHORE CONNECTED` lockout if in Drive!). | `--fs-telemetry-md` (`18 px` mono), zero prose sentences. |
| **Center Driving & Cel-Rig Pod** | `440 px` | Primary Speedometer (`56 px` `--fs-hmi-speed` mono) + Gear (`P R N D`) at top; crisp miniature cel-shaded vehicle status silhouette (`RoyalBoxFront34_thumb.png` or `RoyalBoxTopDown_pin.png`) showing live open-door / rear-kneel / Code-3 lightbar glow alerts directly on the rig graphic. | High-contrast `#F7F8FA` (or `#D4CFC7` in Night-Shift). |
| **Right Mission & Turn Pod** | `260 px` | Next maneuver arrow (`0.4 mi · Right on Parnassus Ave`), Destination (`UCSF Benioff ED`), Live ETA (`06:40` mono), and Code-3 Siren state (`WAIL` / `STANDBY`). | Single-glance `< 1.0 s` parsing. |

---

## 4. Moving-Vehicle Safety & NHTSA Lockout Matrix

Per NHTSA Phase 1 Visual-Manual Driver Distraction Guidelines, the HMI monitors CAN-bus vehicle speed and transmission gear continuously (`PARK` vs `DRIVE > 5 mph`):

| HMI Function | In `PARK` (`0 mph`) | In `DRIVE` (`> 5 mph`) | Lockout UX & Safety Rationale |
|---|---|---|---|
| **Code-3 Lightbar & Siren Toggle** | Full Access | **Full Access (1-Tap `72 px`)** | Mission-critical primary emergency control (`< 0.5 s` glance). |
| **Patient-Bay HVAC `−`/`+` Steppers** | Full Access | **Full Access (`64 px` Steppers)** | Single-tap tactile increment with audio chirp (`< 1.0 s` glance). |
| **Rear Door Status & Ajar Alert** | Interactive Open/Close | **Read-Only Glance Alert** | Prevents inadvertent door actuation while moving; flashes Crimson warning if ajar in Drive. |
| **Service-Line / Fleet Mode Switcher** | Full Access | **Locked (Active Unit Pinned)** | Unit chassis cannot change mid-transport; prevents unnecessary stage animation distraction. |
| **Mechanical X-Ray & Sweep Slider** | Full Access | **LOCKED OUT** | Fine scrubbing & multi-hotspot reading exceeds 2.0 s glance ceiling. Displays subtle lock pill: `PARK TO INSPECT X-RAY`. |
| **Roof-Off Patient Bay Cutaway & Hotspots** | Full Access | **LOCKED OUT** | Multi-point clinical inspection requires parked focus (`> 2.0 s` TEORT). |
| **Pre-Trip Shift Inspection Checklist** | Full Access | **LOCKED OUT** | Scrolling/verifying checklist rows prohibited while moving. |
| **Night-Shift Low-Glare Toggle** | Full Access | **Full Access (1-Tap `72 px`)** | Immediate driver vision safety control when entering unlit highway corridors. |
| **Manual Text / CAD Notes Entry** | Full Access | **LOCKED OUT (Voice / 1-Tap Canned Status Only)** | NHTSA mandatory prohibition on moving manual keyboard entry. |

### Glanceability & Luminance Compliance Rules
1. **No text smaller than `16 px`** (`--fs-body`) anywhere in-cab; moving-vehicle interactive buttons MUST be **`≥ 18 px` bold** (`--fs-hmi-control`).
2. **Maximum 3 data points per glanceable card** in Drive mode (Label + Tabular Value + Status Color/Icon).
3. **Night-Shift Luminance Ceiling:** Hardware PWM backlight caps canvas luminance at `≤ 15 cd/m²`; UI switches to `[data-theme="night-shift"]` (`#070709` canvas, `#D4CFC7` warm primary text, `--rig-filter` brightness `0.76`) eliminating blue-spectrum glare on the windshield.
