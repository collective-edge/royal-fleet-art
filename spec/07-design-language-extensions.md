# 07 — Design Language Extensions: Website, Equipment Showcases & Event Medical / Burning Man

> **Purpose:** Lock how Royal Ambulance’s Rivian Gen-2 cel-shaded fleet art system extends cohesively beyond the in-cab HMI and Crew Companion App into **marketing websites (`royal-website`), clinical equipment storytelling, hospital partnership pages (UCSF/NICU), and Royal Event Medical / Burning Man (Black Rock City) special operations**—so every Royal surface feels unmistakably crafted by one design house.
> **Upstream Brand Authorities:** `royal-brand-kit v2.0` · `royal-event-medical-brand` ("Care anywhere" poster book)

---

## 1. The Cohesion Contract (What Never Changes Across Any Extension)

Whether a user is looking at an in-cab 15.6" HMI, the `royal-website` fleet comparison page, a clinical capability one-pager, or a Black Rock City Playa field medical deck, **five immutable traits** lock the visual language together:

1. **Uniform Closed Outer Ink (`#181A1E`) & Interior Seams (`#23232A`):** Every vehicle, UTV, field tent, and clinical equipment badge uses the exact same closed technical pen weight (`3.0–3.5 px` outer silhouette at `1100 px` master). Never mix photorealistic product cutouts or flat-fill stock vectors on the same stage as cel-shaded assets.
2. **Two-Step Cel Shading & Studio Key Light:** Upper front-left directional key (`−35°` azimuth, `+52°` elevation), flat brand fills + single hard shadow step + crisp specular rim highlights.
3. **Royal Purple Identity Spine:** `#43205B` (primary logo/livery), `#572E72` (workhorse accent), `#2F193B` (dark band), `#8260A2` (tertiary highlight). Special-ops accents (**UCSF Blue `#1F4E8C`**, **Playa Yellow `#FFBF00`**, **Field Sign Red `#AF1D1E`**) occupy strictly bounded partner/event roles and never replace Royal Purple as the core brand spine.
4. **Montserrat Typography (Zero Italics Ever):** `400 / 600 / 700 / 800`, tabular numerals (`.tnum`) for telemetry and impact stats (`1,390 patients · 15 days`, `180+ nights/year`), uppercase eyebrows tracked `0.10em` (≤ 4 words).
5. **Grounded Stage Presentation:** Transparent RGBA cutouts sit on a dynamic two-layer contact shadow (`--ground-shadow` + `--rig-filter`), never floating awkwardly in mid-air and never trapping white studio rectangles.

---

## 2. Website & Marketing Storytelling (`royal-website` & Partner Pages)

### 2.1 Interactive Fleet Comparison Stage
Replace static fleet photos with an interactive **Rivian-style Service-Line Showcase** using the full multi-angle cutouts:
- **Canvas Options:** `Royal Brand Surface (#2F193B)` for executive hero bands or `Daylight Crisp (#F6F4F9 / #FFFFFF)` for clinical partner specification sections.
- **Full 6-Family Fleet Roster:**
  1. **Type III Old Box (Legacy)** (`RoyalBox*`) — Legacy White & Purple Livery (distinct from current all-purple Type III boxes) · Paramedic 911 & ALS Inter-Facility
  2. **Type III All-Purple CCT Box** (`RoyalCCTBox*`) — Flagship ICU-on-Wheels (RN + Vent + IV Pumps)
  3. **Type III NICU Stork Box** (`RoyalNICU*`) — Neonatal Transport Isolette Specialty Unit
  4. **Type II BLS Transit Van** (`RoyalVan*`) — High-Agility Urban Medical Transport
  5. **UCSF Benioff Children’s CCT Box** (`RoyalUCSF*`) — Co-Branded Pediatric Critical Care Partnership
  6. **Royal Event Medical / Playa Special Ops** (`RoyalBRC*` Official Black Rock City EMS Ambulance `Unit B-3` + `RoyalEventUTV*` + `RoyalEventMedTentFront34`) — Black Rock City / Burning Man, Festivals & Stadiums
- **Interactive Angle Explorer Pattern:** Every fleet detail page exposes the same 4-button pill bar (`Front 3/4 · Side Profile · Rear Doors · Top-Down Bay`) with pixel-locked `Doors Open` and `Roof-Off Cutaway` toggles—giving hospital discharge planners, fire chiefs, and prospective paramedics an instant virtual walk-around.

### 2.2 Hospital Partnership Pages (UCSF Benioff Children’s & NICU)
- **UCSF Co-Brand Discipline:** When featuring `RoyalUCSFFront34.png` (and its full multi-angle suite `RoyalUCSFSideProfile`, `RoyalUCSFRear34`/`DoorsOpen`, `RoyalUCSFTopDown`/`CabinTopDown`), shift the stage ambient rim glow to **UCSF Blue (`--status-ucsf`: `#1F4E8C` / `#4F93E8`)** while keeping navigation chrome and CTAs in Royal Brand Purple (`#572E72`) so both partners retain clear visual equity.
- **NICU Thermal & Isolette Storytelling:** Pair `RoyalNICU*` cutouts directly with `BadgeIsolette.png` and `BadgeO2Tank.png` to highlight blended O2/Air medical gas supply and 76°F thermal stability.
- **Collective Edge Co-Brand Rule (`brands.json`):** Place `Powered by Collective Edge` strictly once per page in the site footer or dashboard sidebar (`204×34 px` lockup separated by a `1 px` hairline), never inside clinical safety instructions or on top of vehicle cutouts.

---

## 3. Equipment & Clinical Capability Showcases (All 10 Badges)

All **10 authentic clinical and fleet equipment badges** (`cutouts/badges/Badge*.png`, `256×256` transparent RGBA PNGs) share identical isometric 3/4 projection, `#181A1E` closed ink contours, and Royal Purple hardware accents.

### Canonical 10-Badge Inventory & Storytelling Matrix

| Badge Asset (`cutouts/badges/`) | Hardware Represented | Primary Service Lines | Standardized Spec Card Callout |
|---|---|---|---|
| `BadgeFernoGurney.png` | **Ferno POWER X1 / iN∫X Powered Cot** | BLS, ALS, CCT, UCSF | `700 lb capacity · Hydraulic lift · Royal Purple mattress & 5-pt harness` |
| `BadgeZollMonitor.png` | **Zoll X Series Cardiac Monitor-Defib** | ALS, CCT, NICU, UCSF, Event | `12-lead ECG · SpO2 · EtCO2 · Biphasic defib · SurePower II` |
| `BadgeO2Tank.png` | **Main M-Cylinder Medical O2 Manifold** | All Ambulance Fleets | `2,050 PSI capacity · Dual wall flowmeters · Blended NICU air` |
| `BadgeLightbar.png` | **SAE J845/J595 Class 1 LED Lightbar** | All Fleets + Event UTV | `8,100+ cd peak · 90 FPM flash · Auto night-dim relay` |
| `BadgeDieselEngine.png` | **Commercial V8 Heavy-Duty Powertrain** | Type III Boxes & Transit | `Dual 240A alternators · Pure-sine medical inverter · OBD-II live` |
| `BadgeBrakeCaliper.png` | **Heavy-Duty Commercial Brakes & Air Ride** | Type III Boxes & Transit | `Vented commercial rotors · Rear dump-valve kneel for cot loading` |
| `BadgeIsolette.png` | **Neonatal / Pediatric Transport Isolette** | NICU, UCSF Peds CCT | `Double-wall thermal canopy · Integrated vital display · Shock-isolated deck` |
| `BadgeVentilator.png` | **Portable Critical Care Transport Ventilator** | CCT, NICU, UCSF | `Hamilton/Zoll-class ICU modes · Live pressure/flow waveforms · O2 circuit` |
| `BadgeMedBag.png` | **Royal ALS Trauma & Event Jump Pack** | ALS, Event Medical / Playa | `Royal Purple MOLLE pack · Star of Life patch · Rapid airway/trauma modules` |
| `BadgeRadioDispatch.png` | **P25 Encrypted EMS Handheld Radio** | All Crews & Event Ops | `Motorola APX-class · Shoulder speaker mic · Bay Area & Playa tactical channels` |

### Standardized Equipment Spec Card Anatomy (Web, Mobile & Print Decks)
- **Container:** `--bg-surface-1`, `1 px` `--border-default`, `--radius-lg` (`20 px`), `20 px` padding.
- **Visual Slot:** `96×96 px` (Web/Deck) or `56×56 px` (Mobile Sheet) badge centered inside a `--bg-surface-2` rounded tile (`--radius-md: 14px`) with subtle radial halo—never stretch or crop the `6%` internal safety margin.
- **Copy Hierarchy (Max 3 Elements, per `royal-brand-kit`):**
  1. Eyebrow (`--fs-eyebrow` uppercase, ≤ 3 words, e.g. `CARDIAC CARE`)
  2. Hardware Title (`--fs-h3` `600/700`, e.g. `Zoll X Series`)
  3. 1-line tabular spec readout (`--fs-telemetry-sm` mono, e.g. `12-LEAD · DEFIB · 98% BATT`)

---

## 4. Royal Event Medical, Festivals & Burning Man (Black Rock City / Playa)

Royal Event Medical (*"Care anywhere"*) delivers field hospitals and rapid-response EMS across **Black Rock City (Burning Man — 1,390 patients treated over 15 days in 2025)**, **SAP Center (180+ nights/year)**, **PayPal Park (San Jose Earthquakes)**, and **Bay Area endurance runs (Presidio Half Marathon)**.

### 4.1 Event Medical & Playa Color Extension Rules
Grounded directly in `royal-event-medical-brand/book.css` and mirrored in [`spec/tokens.json`](tokens.json) (`color.eventMedical.*`):

| Extension Token | CSS Variable | Hex | Strict Role & Guardrails |
|---|---|---|---|
| **Playa Yellow** | `--event-playa-yellow` | `#FFBF00` | High-visibility Burning Man / Black Rock City desert signal, dimensional callouts, Event Mode HUD trim, and Playa map geofences. **NEVER set light gray or thin white body text on `#FFBF00`**—pair with `#43205B` Royal Purple or `#23232A` Charcoal ink (or `#FFFFFF` extra-bold display lockups on oversized field signage only, per REM brand book). |
| **BRC Gold Wrap** | `--event-brc-gold` | `#E8CE44` | Photo-authentic golden-yellow diagonal wrap livery **exclusive to Royal’s official Burning Man — Black Rock City EMS Ambulance (`Unit B-3`)** (`RoyalBRC*`, white Ford E-350 Type II raised-roof van with full-width front brow Whelen-style LED lightbar). Standard Event Medical tents and UTVs do NOT carry yellow body stripes. |
| **Field Sign Red** | `--event-sign-red` | `#AF1D1E` | Physical `MEDICAL` aid-station wayfinding signage and high-contrast canopy flags (`#FFFFFF` bold uppercase text on `#AF1D1E` clears `6.5:1`). |
| **Playa Dust Slate** | `--event-playa-dust` | `#C8B9A2` | Subtle atmospheric cel-horizon dust band (`14–22%` alpha over Obsidian `#0E0F11` or Dark Purple `#2F193B`) strictly for Burning Man / desert backdrops—never a full UI background canvas. |

### 4.2 Brand Marks & The Event Slash Device
- **Dual Marks (`royal-event-medical-brand`):** Use the horizontal `ROYAL EVENT MEDICAL` lockup (min width `160 px`, clear space `X = crown height`) on wide banners/headers, and the **Royal Event Medical Crest** (Crown in ring over folded `EVENT MEDICAL` ribbon with optional role tags `EMT`, `RN`, `MEDIC`, `OPS`) on crew avatars, UTV badges, and uniform/patch mockups.
- **The Diagonal Slash:** Royal Event Medical’s signature diagonal field slash may appear at **most once per surface** as a crisp `7–12%` ambient backdrop signal (never directly behind small body copy).

### 4.3 Playa & Festival Cel-Shaded Asset Suite

| Asset (`cutouts/hero/` & `map-pins/`) | Subject | Primary Digital & Print Uses |
|---|---|---|
| `RoyalBRCFront34.png`, `RoyalBRCSideProfile.png`, `RoyalBRCRear34.png` ↔ `DoorsOpen.png`, `RoyalBRCTopDown.png` ↔ `CabinTopDown.png` + `RoyalBRCTopDown_pin.png` (`260×501`) + `RoyalBRCFront34_thumb.png` | **Official Burning Man — Black Rock City EMS Ambulance (`Unit B-3`)** — White Ford E-350 Type II raised-roof van with **exclusive `#E8CE44` golden-yellow diagonal wrap**, full-width edge-to-edge front brow red/clear LED lightbar, `BLACK ROCK CITY EMS` & `ROYAL AMBULANCE` wordmarks, circular black-and-yellow `BLACK ROCK CITY / ROYAL AMBULANCE` crest, Red-White-White-Amber rear roof lights, and dust-sealed Playa patient bay (Ferno cot, Zoll X, chilled saline/hydration cooler) | **Flagship `PLAYA` HMI mode hero** (all 6 angles + 2 pixel-locked cutaways), Black Rock City field hospital storytelling, live Playa GPS dispatch map pin, executive & ESD partner decks. |
| `RoyalEventUTVFront34.png` | **Event Medical 6×6 All-Terrain Medical UTV** (Front 3/4 — **clean Royal Purple `#43205B` + Light Purple `#8260A2` door slash + White; zero yellow body stripe**) | Rapid-extraction festival/stadium/Playa companion rig, Event Medical website hero, sponsor/festival proposals. |
| `RoyalEventUTVSideProfile.png` | **Event Medical 6×6 UTV** (Orthographic Side Profile — **Royal Purple `#43205B` + Light Purple `#8260A2` + White; no yellow stripe**) | Fleet spec comparisons alongside BRC `Unit B-3`, Type II Van & Type III Box, rear litter-deck diagrams. |
| `RoyalEventUTVTopDown.png` + `RoyalEventUTVTopDown_pin.png` | **Event Medical 6×6 UTV** (Vertical Top-Down, North-up, Rooftop Crown) | Live Black Rock City / festival GPS dispatch map pin (rotates via `headingDeg`, pairs with `--event-playa-yellow` `#FFBF00` sector rings). |
| `RoyalEventMedTentFront34.png` + `RoyalEventMedTentFront34_thumb.png` | **Royal Event Medical Field Aid Station / Canopy Tent** (3/4 Hero — **full Royal Purple `#43205B` roof & valance with crisp white `ROYAL EVENT MEDICAL` branding; no yellow stripes**) | "Care anywhere" web storytelling, festival site-map anchor markers (fixed non-rotating POI pin), Black Rock City field hospital impact cards (`1,390 patients · 15 days`). |

### 4.4 Event-Mode Atmosphere & HUD Recipe (In-Cab, Mobile & Web)
When switching the HMI or Showcase to **`EVENT / PLAYA`** mode:
- **Sky & Horizon Backdrop:** Deep twilight desert purple-obsidian gradient (`radial-gradient(circle at 52% 28%, rgba(255, 191, 0, 0.20), rgba(67, 32, 91, 0.72) 48%, rgba(14, 15, 17, 0.98) 80%)`) with stylized cel-shaded Black Rock Range mesa contour lines in the SVG horizon.
- **Mode Accent:** `--event-playa-yellow` (`#FFBF00`) for active mode dot, border glow, and tactical sector tag (`BRC · SECTOR 3:00 & ESPLANADE`).
- **Paired Equipment Badges:** `BadgeMedBag.png`, `BadgeRadioDispatch.png`, `BadgeZollMonitor.png`, and `BadgeLightbar.png`.

---

## 5. Repeatable Recipe for Future Royal Initiatives

Any future Royal Ambulance initiative (e.g., **Electric e-Transit BLS**, **Mobile Stroke Unit**, **Supervisor Command SUV**, **Community Paramedicine Van**, or **Airport / Stadium Med Cart**) MUST follow this 5-step cohesion lock:
1. **Lock the Spine First:** Keep `#43205B` / `#572E72` Royal Purple + `#181A1E` outer cel ink + Montserrat + 2-step cel lighting unchanged.
2. **Assign At Most One Bounded Initiative Accent:** Like UCSF Blue (`#1F4E8C`) or Playa Yellow (`#FFBF00`), register any partner/initiative hue in `spec/tokens.json` with verified WCAG contrast pairs for both light and dark grounds.
3. **Render All Required Camera Rigs on Pure `#FFFFFF`:** Minimum `Front34` + `SideProfile` + `TopDown` (North-up with rooftop Royal Crown for GPS dispatch); add pixel-locked `Rear34/DoorsOpen` and `CabinTopDown` if the rig carries a patient bay.
4. **Extract Through `scripts/extract_cutouts.swift`:** Never hand-erase backgrounds in Photoshop; run `manifest.json` so 2-ring de-fringing, `2.5%` bounding padding, and union-bbox locking stay identical across the entire library.
5. **Pass the 3-Surface QA Sheet Gate:** Visually inspect on Obsidian `#0E0F11`, Royal `#2F193B`, and Daylight `#FFFFFF` before adding to `dist/Royal-Fleet-Design-Kit/`.
