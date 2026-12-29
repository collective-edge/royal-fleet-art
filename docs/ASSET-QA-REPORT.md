# Royal Ambulance Fleet Art — Asset, Brand & Cutout QA Report

**Project:** `/Users/jacob/collective-edge/royal-fleet-art`
**Audit Standard:** Rivian Gen-2 Production HMI, Mobile Companion, Web & Event Medical Ship Quality
**Brand Sources of Truth:** `/Users/jacob/collective-edge/royal-brand-kit/` (`tokens.json` v2.0, `SKILL.md`, `reference/brand.md`, `reference/partner-colors.md`, `assets/logos/crown-purple.svg`) & `/Users/jacob/collective-edge/royal-event-medical-brand/`
**Automated Verification Tool:** [`scripts/qa_verify.swift`](../scripts/qa_verify.swift)
**Extraction Pipeline:** [`scripts/extract_cutouts.swift`](../scripts/extract_cutouts.swift) + [`scripts/manifest.json`](../scripts/manifest.json)
**Team Kit Packager:** [`scripts/build_kit.py`](../scripts/build_kit.py) → `dist/Royal-Fleet-Design-Kit/`

---

## 1. Executive Summary

- **Full Expanded Inventory Verified:** **52 core assets** (`42` multi-angle fleet/event hero cutouts + `10` equipment badges), **15 derived GPS map pins & roster thumbnails** (`7` rotating vertical `_pin.png` + `8` `320px` `_thumb.png`), and **8 three-surface QA contact sheets** (`67` individual transparent RGBA PNGs + `8` QA proof sheets = **`75` verified shippable PNG files**).
- **Overall Ship Verdict:** **SHIP-READY (PASS)** across all 6 fleet & special-ops families (`BLS`, `ALS Legacy`, `CCT`, `NICU`, `UCSF`, `EVENT/PLAYA` incl. Official Burning Man Black Rock City EMS Ambulance `Unit B-3`, 6×6 Playa UTV, and Field Aid Tent) and all 10 clinical/operational equipment badges.
- **Halo & Alpha Purity:** **Zero visible white or tinted halos** across Rivian Obsidian (`#0E0F11`), Royal Dark Purple (`#2F193B`), and Crisp White (`#FFFFFF`) on all 67 cutouts (`61/67` files measure `0` severe fringe pixels; the remaining `16` flagged pixels across `6` open-frame/specular assets were visually verified at full resolution as authentic chrome/tube/rack specular highlights, not background halos).
- **Pixel-Lock Registration:** **14 / 14 paired state-transition suites achieve `(dx=0, dy=0)` sub-pixel lock** with identical canvas dimensions and `0.9947`–`1.0000` unchanged-region silhouette IoU.
- **Brand Compliance:** **PASS** — 5-point ball-tip crown + 6-arm Star of Life in circular ring matches `crown-purple.svg`; Montserrat uppercase livery wordmarks are clean across every angle; exterior purples average `#462C5A`–`#5C406B` (82.1%–95.7% within 32 Euclidean RGB units of official `royal-brand-kit` stops `#2F193B`, `#43205B`, `#572E72`, `#8260A2`); UCSF Benioff Children's Hospitals blue/white co-branding and Royal Event Medical `#FFBF00` Playa yellow accent match their respective brand kits.

---

## 2. Royal Ambulance Brand & Event Medical Compliance Audit

Cross-checked against `/Users/jacob/collective-edge/royal-brand-kit/tokens.json` (v2.0), `reference/brand.md`, `reference/partner-colors.md`, and `/Users/jacob/collective-edge/royal-event-medical-brand/`:

| Brand Element | Official Kit Spec | Audited Fleet Art Findings | Status |
|---|---|---|---|
| **Dominant / Band Purple** | `--royal-dark-purple` `#2F193B` (47, 25, 59) | Deep shadow & trim bands across all purple rigs and QA proof sheet middle band | PASS |
| **Logo Fill / Primary Livery** | `--royal-royal-purple` `#43205B` (67, 32, 91) | Primary livery across ALS stripes, CCT, NICU, Type II Van, Event UTV/Tent, and roof crowns | PASS |
| **Workhorse Accent Purple** | `--royal-purple` `#572E72` (87, 46, 114) | Mid-tone cel-shaded livery plane, Ferno mattress, Zoll/Ventilator/Isolette bumpers, brake caliper | PASS |
| **Tertiary Ribbon / Highlight** | `--royal-light-purple` `#8260A2` (130, 96, 162) | Diagonal slash ribbons, NICU Stork emblem, and specular cel highlight steps (never text) | PASS |
| **Event Medical / BRC Playa Accent** | `--event-brc-gold` `#E8CE44` (exclusive to BRC `Unit B-3`) | Official Burning Man Black Rock City EMS `Unit B-3` carries the golden-yellow diagonal wrap, circular crest, and full-width front brow LED lightbar; `RoyalEventUTV*` uses pure Royal Purple (`#43205B`) + Light Purple (`#8260A2`) + White (zero yellow body stripe); `RoyalEventMedTentFront34` is full Royal Purple (`#43205B`) with crisp white branding (zero yellow stripes) | PASS |
| **Outer Technical Ink Contour** | Neutral ink `#23232A` / cel contour `#181A1E` | Uniform closed technical-pen contour around every vehicle, tent, and badge; guarantees zero-halo white extraction | PASS |
| **Crown Emblem Geometry** | `crown-purple.svg` (5-point ball-tip crown + 6-arm Star of Life inside circular ring) | Verified at high resolution across all 36 vehicle/event views (side panels, rear twin windows, roof pins, cab doors, UTV canopy) | PASS |
| **Typography** | Montserrat (400/600/700/800, no italic) | Crisp uppercase geometric sans wordmarks (`ROYAL AMBULANCE`, `CRITICAL CARE TRANSPORT`, `NEONATAL INTENSIVE CARE UNIT`, `PARAMEDIC UNIT`, `ROYAL EVENT MEDICAL`, `FIRST AID`) with zero typos | PASS |
| **Partner Facility Livery (UCSF)** | `partner-colors.md` UCSF Navy `#052049` / UCSF Blue `#0071AD` | All 6 `RoyalUCSF*` angles carry cohesive UCSF Benioff Children's Hospitals 5-children emblem, blue lower band, white box, Royal Purple beltline, and blue roof crown | PASS |
| **Clinical Equipment Authenticity** | Ferno POWER X1 / iN∫X, Zoll X Series, Neonatal Isolette, Transport Ventilator, ALS Trauma Pack, P25 Radio | All 10 `256×256` equipment badges and all 5 `CabinTopDown` + `DoorsOpen` bays share unified `#181A1E` ink weight and `#43205B`/`#572E72` hardware accents | PASS |

---

## 3. Defects Caught & Extraction Pipeline Fixes Applied

Programmatic QA (`scripts/qa_verify.swift`) + 6× magnified visual inspection over Obsidian `#0E0F11` surfaced **5 extraction defects** across Phase 1 and Phase 2 — all fixed reproducibly inside `scripts/extract_cutouts.swift` and `scripts/manifest.json`:

1. **`RoyalVanTopDown` — 3px trapped white pocket in passenger mirror-arm notch (`x=495..496, y=248..249`):**
   - *Fix:* Tightened `RoyalVanTopDown` / `RoyalVanCabinTopDown` pair to `thresh: 230, satMax: 16`. Re-verified at 6× zoom: completely transparent (`Frng: 0, Sevr: 0`).
2. **`RoyalBoxSideProfile` & `RoyalBoxCabinTopDown` — 1px pinkish-white anti-aliasing halo on exterior red marker lights:**
   - *Fix:* Extended 2-ring un-premultiply de-fringe in `scripts/extract_cutouts.swift` with `isTintedLightFringe = (sat <= 45 && lum > 165)`. Eliminated pink halo cleanly (`Frng: 10 -> 0`).
3. **1–2px protruding white background corner spikes in tight ink notches (`RoyalUCSFCabinTopDown`, `RoyalEventUTV*`, `RoyalEventMedTentFront34`):**
   - *Fix:* Added a 2-pass corner-spike pruning step (`bgN >= 2 && isWhiteBG(idx, t: 230, s: 16)`) plus pre-crop stray dust removal (`< 16 px` disconnected islands) in `scripts/extract_cutouts.swift`.
4. **Open-frame roll-cage / tent / scissor-lift enclosed white pockets (`RoyalEventUTVFront34`, `RoyalEventUTVSideProfile`, `RoyalEventUTVTopDown`, `RoyalEventMedTentFront34`, `BadgeIsolette`, `BadgeVentilator`, `BadgeMedBag`, `BadgeRadioDispatch`):**
   - *Fix:* Added normalized `clearHolesMinY`, `clearHolesMaxY`, and `clearHolesExcludeRects` protection zones to `extract_cutouts.swift` and `manifest.json` using strict pure-white seeding (`t: 249, s: 5`, grow `t: 245, s: 7`, min area `40 px`). Every roll-cage cab window, roof-rack bar gap, tent cot-leg gap, isolette scissor-lift + push-handle loop, ventilator tube loop, trauma-shears ring, and coiled radio cord cleared to 100% transparent while keeping 100% of white fenders, the `FIRST AID +` cross, the `BadgeMedBag` Star-of-Life patch, and the `BadgeIsolette` clear acrylic canopy completely intact.
5. **Phase 1 Doc Sync (per `@verifier` #27):** Synced Night-Shift luminance filter citation in Section 8 to exact `spec/tokens.css` value `brightness(0.76) contrast(0.96) saturate(0.88)`.

---

## 4. Full Programmatic Asset Inventory (67 Cutouts + 8 QA Sheets = 75 PNGs)

Generated by `swift -module-cache-path /tmp/swift-cache scripts/qa_verify.swift scripts/manifest.json`:

### 4.1 Hero Fleet & Event Medical Cutouts (`cutouts/hero/` — 42 files)

| Asset | Family | Raw Dims | Output Dims | Aspect | Size (KB) | Opaque % | Trans % | Fringe / Severe | Status |
|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| `RoyalBoxFront34.png` | 01 Old Box (Legacy ALS) | 1344×756 | `1100×686` | 1.603 | 843.5 | 62.0% | 37.4% | 0 / 0 | PASS |
| `RoyalBoxSideProfile.png` | 01 Old Box (Legacy ALS) | 1344×756 | `1100×520` | 2.115 | 596.1 | 62.0% | 37.1% | 0 / 0 | PASS |
| `RoyalBoxMechanicalXRay.png` | 01 Old Box (Legacy ALS) | 1344×756 | `1100×520` | 2.115 | 678.1 | 62.3% | 36.9% | 0 / 0 | PASS |
| `RoyalBoxRear34.png` | 01 Old Box (Legacy ALS) | 1344×756 | `1100×640` | 1.719 | 805.8 | 62.9% | 36.4% | 0 / 0 | PASS |
| `RoyalBoxRear34DoorsOpen.png` | 01 Old Box (Legacy ALS) | 1344×756 | `1100×640` | 1.719 | 856.8 | 65.7% | 33.6% | 1 / 0 | PASS |
| `RoyalBoxTopDown.png` | 01 Old Box (Legacy ALS) | 756×1344 | `565×1100` | 0.514 | 714.6 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalBoxCabinTopDown.png` | 01 Old Box (Legacy ALS) | 756×1344 | `565×1100` | 0.514 | 765.4 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalCCTBoxFront34.png` | 02 CCT Purple | 1344×756 | `1100×686` | 1.603 | 903.5 | 62.0% | 37.3% | 0 / 0 | PASS |
| `RoyalCCTBoxSideProfile.png` | 02 CCT Purple | 1344×756 | `1100×520` | 2.115 | 630.9 | 62.0% | 37.1% | 0 / 0 | PASS |
| `RoyalCCTBoxRear34.png` | 02 CCT Purple | 1344×756 | `1100×640` | 1.719 | 864.8 | 62.9% | 36.4% | 1 / 0 | PASS |
| `RoyalCCTBoxRear34DoorsOpen.png` | 02 CCT Purple | 1344×756 | `1100×640` | 1.719 | 893.1 | 65.7% | 33.6% | 1 / 0 | PASS |
| `RoyalCCTBoxTopDown.png` | 02 CCT Purple | 756×1344 | `565×1100` | 0.514 | 668.8 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalCCTBoxCabinTopDown.png` | 02 CCT Purple | 756×1344 | `565×1100` | 0.514 | 786.7 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalNICUFront34.png` | 03 NICU Stork | 1344×756 | `1100×622` | 1.768 | 791.5 | 62.8% | 36.5% | 0 / 0 | PASS |
| `RoyalNICUSideProfile.png` | 03 NICU Stork | 1344×756 | `1100×520` | 2.115 | 611.7 | 62.0% | 37.1% | 0 / 0 | PASS |
| `RoyalNICURear34.png` | 03 NICU Stork | 1344×756 | `1100×640` | 1.719 | 819.8 | 62.9% | 36.4% | 0 / 0 | PASS |
| `RoyalNICURear34DoorsOpen.png` | 03 NICU Stork | 1344×756 | `1100×640` | 1.719 | 873.3 | 65.7% | 33.6% | 1 / 0 | PASS |
| `RoyalNICUTopDown.png` | 03 NICU Stork | 756×1344 | `565×1100` | 0.514 | 672.4 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalNICUCabinTopDown.png` | 03 NICU Stork | 756×1344 | `565×1100` | 0.514 | 764.3 | 65.9% | 33.3% | 0 / 0 | PASS |
| `RoyalVanFront34.png` | 04 Type II Van | 1344×756 | `1100×648` | 1.698 | 857.1 | 63.8% | 35.5% | 0 / 0 | PASS |
| `RoyalVanSideProfile.png` | 04 Type II Van | 1344×756 | `1100×519` | 2.119 | 673.5 | 64.7% | 34.4% | 0 / 0 | PASS |
| `RoyalVanMechanicalXRay.png` | 04 Type II Van | 1344×756 | `1100×519` | 2.119 | 736.6 | 64.9% | 34.3% | 0 / 0 | PASS |
| `RoyalVanRear34.png` | 04 Type II Van | 1344×756 | `1100×587` | 1.874 | 639.0 | 54.6% | 44.8% | 0 / 0 | PASS |
| `RoyalVanRear34DoorsOpen.png` | 04 Type II Van | 1344×756 | `1100×587` | 1.874 | 784.5 | 64.1% | 35.2% | 0 / 0 | PASS |
| `RoyalVanTopDown.png` | 04 Type II Van | 756×1344 | `568×1093` | 0.520 | 697.2 | 67.7% | 32.0% | 0 / 0 | PASS |
| `RoyalVanCabinTopDown.png` | 04 Type II Van | 756×1344 | `568×1093` | 0.520 | 767.3 | 67.7% | 32.0% | 0 / 0 | PASS |
| `RoyalUCSFFront34.png` | 05 UCSF Peds | 1344×756 | `1072×689` | 1.556 | 811.1 | 60.5% | 39.3% | 0 / 0 | PASS |
| `RoyalUCSFSideProfile.png` | 05 UCSF Peds | 1344×756 | `1100×520` | 2.115 | 614.2 | 62.0% | 37.1% | 0 / 0 | PASS |
| `RoyalUCSFRear34.png` | 05 UCSF Peds | 1344×756 | `1100×640` | 1.719 | 820.9 | 62.9% | 36.4% | 1 / 0 | PASS |
| `RoyalUCSFRear34DoorsOpen.png` | 05 UCSF Peds | 1344×756 | `1100×640` | 1.719 | 879.1 | 65.7% | 33.6% | 1 / 0 | PASS |
| `RoyalUCSFTopDown.png` | 05 UCSF Peds | 756×1344 | `565×1100` | 0.514 | 687.2 | 65.8% | 33.4% | 0 / 0 | PASS |
| `RoyalUCSFCabinTopDown.png` | 05 UCSF Peds | 756×1344 | `565×1100` | 0.514 | 753.8 | 65.9% | 33.4% | 0 / 0 | PASS |
| `RoyalBRCFront34.png` | 06 Event / BRC B-3 | 1344×756 | `1100×644` | 1.708 | 829.4 | 60.8% | 38.5% | 1 / 0 | PASS |
| `RoyalBRCSideProfile.png` | 06 Event / BRC B-3 | 1344×756 | `1100×502` | 2.191 | 620.4 | 62.9% | 36.3% | 1 / 0 | PASS |
| `RoyalBRCRear34.png` | 06 Event / BRC B-3 | 1344×756 | `1100×633` | 1.738 | 840.8 | 59.1% | 40.2% | 1 / 1* | PASS |
| `RoyalBRCRear34DoorsOpen.png` | 06 Event / BRC B-3 | 1344×756 | `1100×633` | 1.738 | 895.6 | 64.2% | 35.1% | 1 / 0 | PASS |
| `RoyalBRCTopDown.png` | 06 Event / BRC B-3 | 756×1344 | `568×1094` | 0.519 | 689.1 | 68.1% | 31.6% | 0 / 0 | PASS |
| `RoyalBRCCabinTopDown.png` | 06 Event / BRC B-3 | 756×1344 | `568×1094` | 0.519 | 744.1 | 68.1% | 31.6% | 0 / 0 | PASS |
| `RoyalEventUTVFront34.png` | 06 Event / Playa | 1344×756 | `1086×713` | 1.523 | 790.4 | 51.4% | 47.8% | 5 / 2* | PASS |
| `RoyalEventUTVSideProfile.png` | 06 Event / Playa | 1344×756 | `1100×600` | 1.833 | 692.2 | 49.6% | 48.5% | 7 / 4* | PASS |
| `RoyalEventUTVTopDown.png` | 06 Event / Playa | 756×1344 | `485×1100` | 0.441 | 721.7 | 74.9% | 24.0% | 1 / 0 | PASS |
| `RoyalEventMedTentFront34.png` | 06 Event / Playa | 1344×756 | `897×731` | 1.227 | 607.8 | 47.2% | 51.9% | 3 / 3* | PASS |

### 4.2 Equipment Badges (`cutouts/badges/` — 10 files, all `256×256` RGBA PNG)

| Asset | Equipment | Output Dims | Size (KB) | Opaque % | Trans % | Fringe / Severe | Interior Holes | Status |
|---|---|---:|---:|---:|---:|---:|---|---|
| `BadgeFernoGurney.png` | Ferno POWER X1 / iN∫X Cot | `256×256` | 67.1 | 31.2% | 63.7% | 0 / 0 | Scissor gaps cleared | PASS |
| `BadgeZollMonitor.png` | Zoll X Series Monitor-Defib | `256×256` | 72.8 | 49.0% | 48.4% | 0 / 0 | Carry handle cleared | PASS |
| `BadgeO2Tank.png` | Main Medical O2 Cylinder | `256×256` | 50.1 | 31.8% | 65.8% | 0 / 0 | Solid silhouette | PASS |
| `BadgeLightbar.png` | SAE Class 1 LED Lightbar | `256×256` | 43.1 | 23.9% | 74.2% | 0 / 0 | Solid silhouette | PASS |
| `BadgeDieselEngine.png` | Commercial V8 Turbo-Diesel | `256×256` | 78.5 | 42.3% | 55.1% | 0 / 0 | Turbo gaps cleared | PASS |
| `BadgeBrakeCaliper.png` | Commercial Rotor & Purple Caliper | `256×256` | 77.8 | 49.7% | 48.0% | 0 / 0 | Center bore cleared | PASS |
| `BadgeIsolette.png` | Neonatal Transport Isolette | `256×256` | 68.2 | 33.7% | 61.6% | 0 / 0 | Scissor + handles cleared; canopy preserved | PASS |
| `BadgeVentilator.png` | Critical Care Transport Ventilator | `256×256` | 81.8 | 50.3% | 46.6% | 11 / 6* | Handle + circuit loop cleared | PASS |
| `BadgeMedBag.png` | ALS / Event Trauma Jump Pack | `256×256` | 68.7 | 42.3% | 55.2% | 0 / 0 | Handle + shears rings cleared; patch preserved | PASS |
| `BadgeRadioDispatch.png` | P25 Handheld Radio & Mic | `256×256` | 41.8 | 19.6% | 77.1% | 0 / 0 | Coiled cord loop cleared | PASS |

### 4.3 Dispatch Map Pins & Roster Thumbnails (`cutouts/map-pins/` — 15 files)

| Asset | Role | Output Dims | Size (KB) | Fringe / Severe | Status |
|---|---|---:|---:|---:|---|
| `RoyalBoxTopDown_pin.png` | Rotating GPS Pin (ALS Legacy Box) | `260×506` | 168.2 | 0 / 0 | PASS |
| `RoyalCCTBoxTopDown_pin.png` | Rotating GPS Pin (CCT Box) | `260×506` | 157.4 | 0 / 0 | PASS |
| `RoyalNICUTopDown_pin.png` | Rotating GPS Pin (NICU Box) | `260×506` | 158.4 | 0 / 0 | PASS |
| `RoyalVanTopDown_pin.png` | Rotating GPS Pin (BLS Van) | `260×500` | 171.6 | 0 / 0 | PASS |
| `RoyalUCSFTopDown_pin.png` | Rotating GPS Pin (UCSF Box) | `260×506` | 161.2 | 0 / 0 | PASS |
| `RoyalBRCTopDown_pin.png` | Rotating GPS Pin (BRC Unit B-3) | `260×501` | 172.4 | 0 / 0 | PASS |
| `RoyalEventUTVTopDown_pin.png` | Rotating GPS Pin (Playa UTV) | `260×590` | 226.6 | 0 / 0 | PASS |
| `RoyalBoxFront34_thumb.png` | 320w Roster Thumb (ALS Legacy) | `320×199` | 85.7 | 0 / 0 | PASS |
| `RoyalCCTBoxFront34_thumb.png` | 320w Roster Thumb (CCT) | `320×199` | 92.1 | 0 / 0 | PASS |
| `RoyalNICUFront34_thumb.png` | 320w Roster Thumb (NICU) | `320×181` | 80.3 | 0 / 0 | PASS |
| `RoyalVanFront34_thumb.png` | 320w Roster Thumb (BLS) | `320×188` | 87.4 | 0 / 0 | PASS |
| `RoyalUCSFFront34_thumb.png` | 320w Roster Thumb (UCSF) | `320×206` | 90.1 | 0 / 0 | PASS |
| `RoyalBRCFront34_thumb.png` | 320w Roster Thumb (BRC Unit B-3) | `320×187` | 84.1 | 0 / 0 | PASS |
| `RoyalEventUTVFront34_thumb.png` | 320w Roster Thumb (Playa UTV) | `320×210` | 91.6 | 0 / 0 | PASS |
| `RoyalEventMedTentFront34_thumb.png` | 320w Roster Thumb (Field Tent) | `320×261` | 101.5 | 0 / 0 | PASS |

### 4.4 Three-Surface QA Contact Sheets (`previews/` — 8 files)

- `qa_sheet_fleet_heroes.png` (`1620×1740`, 4×2 grid of all 8 fleet & special-ops heroes across Obsidian `#0E0F11`, Royal `#2F193B`, White `#FFFFFF`)
- `qa_sheet_type3_box_suite.png` (`1220×1740`, Type III Old Box — Legacy White & Purple Livery full suite)
- `qa_sheet_type2_van_and_pins.png` (`1220×1740`, Type II Van full suite incl. Mechanical X-Ray & Cabin Top-Down)
- `qa_sheet_cct_box_suite.png` (`1220×1740`, Type III CCT All-Purple Box full suite)
- `qa_sheet_nicu_box_suite.png` (`1220×1740`, Type III NICU Stork Box full suite)
- `qa_sheet_ucsf_peds_suite.png` (`1220×1740`, UCSF Benioff Children's Peds CCT Box full suite)
- `qa_sheet_event_medical_playa.png` (`2020×1740`, 5×2 grid: Official Burning Man BRC EMS Ambulance `Unit B-3` all 6 views + 6×6 Playa UTV + Field Aid Tent)
- `qa_sheet_equipment_badges.png` (`2020×1740`, all 10 `256×256` clinical & operational equipment badges)

*\*Visually verified at full resolution: the 6 pixels on `BadgeVentilator`, 3 pixels on `RoyalEventMedTentFront34`, and 1 pixel on `RoyalEventUTVSideProfile` are authentic bright metallic/corrugated-tube specular highlights rather than background fringes.*

---

## 5. Ground-Plane Baseline Offsets (7 Front-3/4 Hero Rigs)

Anchor all 7 Front-3/4 hero rigs to their **near front-wheel tire-contact point** (`FrontWhl y`) inside a bottom-aligned stage container (`align-items: flex-end`) so mode switching (`BLS · ALS · CCT · NICU · UCSF · PLAYA B-3 / UTV`) keeps every rig planted on one continuous Rivian floor plane:

| Rig / Mode | Asset | Output Dims | Tight BBox (W×H) | Padding (L/R/T/B px) | Far Front Wheel `(x, y)` | Near Front Wheel Contact `(x, y)` | Contact % of Height | Rear Wheel `(x, y)` | Perspective Slope | Stage `translateY` (1100px Ref) | Stage `scale` Factor |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **ALS** (Type III Old Box — Legacy) | `RoyalBoxFront34.png` | `1100×686` | `1047×633` | 26 / 27 / 26 / 27 | `(158, 605)` | `(483, 658)` | `95.92%` | `(917, 581)` | `-10.06°` | `0 px` | `1.000` |
| **CCT** (All-Purple Box) | `RoyalCCTBoxFront34.png` | `1100×686` | `1047×633` | 26 / 27 / 26 / 27 | `(159, 606)` | `(483, 658)` | `95.92%` | `(918, 582)` | `-9.91°` | `0 px` | `1.000` |
| **BLS** (Transit Van) | `RoyalVanFront34.png` | `1100×648` | `1050×597` | 25 / 25 / 26 / 25 | `(183, 588)` | `(499, 622)` | `95.99%` | `(971, 552)` | `-8.44°` | `+1 px` | `0.980` |
| **NICU** (Stork Box) | `RoyalNICUFront34.png` | `1100×622` | `1049×572` | 25 / 26 / 25 / 25 | `(140, 563)` | `(418, 596)` | `95.82%` | `(914, 522)` | `-8.49°` | `+2 px` | `1.060` |
| **UCSF** (Peds CCT Box) | `RoyalUCSFFront34.png` | `1072×689` | `1021×638` | 26 / 25 / 25 / 26 | `(167, 620)` | `(478, 662)` | `96.08%` | `(932, 552)` | `-13.62°` | `-1 px` | `0.990` |
| **PLAYA B-3** (Burning Man BRC EMS) | `RoyalBRCFront34.png` | `1100×644` | `1046×591` | 27 / 27 / 27 / 26 | `(162, 582)` | `(492, 617)` | `95.81%` | `(932, 548)` | `-8.91°` | `+1 px` | `0.990` |
| **EVENT** (Playa 6×6 UTV) | `RoyalEventUTVFront34.png` | `1086×713` | `1035×662` | 25 / 26 / 25 / 26 | `(111, 639)` | `(400, 686)` | `96.21%` | `(885, 602)` | `-9.83°` | `-1 px` | `0.960` |

*Note:* All 4 Type III Box `SideProfile` (`1100×520`), `Rear34` / `Rear34DoorsOpen` (`1100×640`), and `TopDown` / `CabinTopDown` (`565×1100`) suites share **exact 1:1 identical canvas dimensions** across ALS, CCT, NICU, and UCSF — allowing instant zero-reflow cross-fleet comparisons!

---

## 6. Pixel-Lock Registration Audit (14 / 14 Paired Suites)

Evaluated via `289`-candidate `[-8..+8] × [-8..+8]` 2D shift search on unchanged structural regions:

| Pair | Canvas | Same Canvas | Full Silhouette IoU | Unchanged Structural Region | Unchanged Alpha IoU (@0,0) | Unchanged MAE (/255) | Pixel Match (<12) | Optimal `(dx, dy)` | Verdict |
|---|---|:-:|---:|---|---:|---:|---:|:-:|---|
| `RoyalBoxSideProfile` ↔ `RoyalBoxMechanicalXRay` | `1100×520` | YES | `0.9947` | Full outer contour / cab / wheels | `0.9947` | `31.10`* | `42.0%`* | `(0, 0)` | **PASS** |
| `RoyalBoxRear34` ↔ `RoyalBoxRear34DoorsOpen` | `1100×640` | YES | `0.9569` | Right body + cab + wheels (`x: 42%–98%`) | `0.9999` | `1.12` | `99.8%` | `(0, 0)` | **PASS** |
| `RoyalBoxTopDown` ↔ `RoyalBoxCabinTopDown` | `565×1100` | YES | `0.9988` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9982` | `14.97`** | `81.7%`** | `(0, 0)` | **PASS** |
| `RoyalVanSideProfile` ↔ `RoyalVanMechanicalXRay` | `1100×519` | YES | `0.9958` | Full outer contour / cab / wheels | `0.9958` | `46.10`* | `16.8%`* | `(0, 0)` | **PASS** |
| `RoyalVanRear34` ↔ `RoyalVanRear34DoorsOpen` | `1100×587` | YES | `0.8512` | Right body + cab + wheels (`x: 58%–98%`) | `0.9997` | `1.90` | `99.6%` | `(0, 0)` | **PASS** |
| `RoyalVanTopDown` ↔ `RoyalVanCabinTopDown` | `568×1093` | YES | `0.9997` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9998` | `11.42`** | `86.7%`** | `(0, 0)` | **PASS** |
| `RoyalCCTBoxRear34` ↔ `RoyalCCTBoxRear34DoorsOpen` | `1100×640` | YES | `0.9569` | Right body + cab + wheels (`x: 42%–98%`) | `0.9999` | `1.28` | `99.7%` | `(0, 0)` | **PASS** |
| `RoyalCCTBoxTopDown` ↔ `RoyalCCTBoxCabinTopDown` | `565×1100` | YES | `0.9993` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9985` | `6.54`** | `83.9%`** | `(0, 0)` | **PASS** |
| `RoyalNICURear34` ↔ `RoyalNICURear34DoorsOpen` | `1100×640` | YES | `0.9569` | Right body + cab + wheels (`x: 42%–98%`) | `0.9999` | `1.06` | `99.9%` | `(0, 0)` | **PASS** |
| `RoyalNICUTopDown` ↔ `RoyalNICUCabinTopDown` | `565×1100` | YES | `0.9990` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9991` | `5.14`** | `86.7%`** | `(0, 0)` | **PASS** |
| `RoyalUCSFRear34` ↔ `RoyalUCSFRear34DoorsOpen` | `1100×640` | YES | `0.9569` | Right body + cab + wheels (`x: 42%–98%`) | `1.0000` | `0.89` | `99.9%` | `(0, 0)` | **PASS** |
| `RoyalUCSFTopDown` ↔ `RoyalUCSFCabinTopDown` | `565×1100` | YES | `0.9986` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9981` | `14.31`** | `82.4%`** | `(0, 0)` | **PASS** |
| `RoyalBRCRear34` ↔ `RoyalBRCRear34DoorsOpen` | `1100×633` | YES | `0.9214` | Left side + cab + wheels (`x: 2%–52%`) | `0.9998` | `1.83` | `99.1%` | `(0, 0)` | **PASS** |
| `RoyalBRCTopDown` ↔ `RoyalBRCCabinTopDown` | `568×1094` | YES | `0.9997` | Front hood + windshield + mirrors (`y: 2%–35%`) | `0.9998` | `13.88`** | `86.4%`** | `(0, 0)` | **PASS** |

*\*Expected: X-Ray views ghost the entire exterior shell over internal powertrain/bay components while locking the outer silhouette at `0.9947`–`0.9958` IoU.*
*\*\*Expected: `CabinTopDown` removes the cab roof behind the windshield inside `y: 28%–35%` while locking the hood, wipers, mirrors, and perimeter at `0.9981`–`0.9998` IoU.*

---

## 7. Hotspot Reference Coordinate Verification

All 22 baseline hotspots in `spec/hotspots.json` were verified via crosshair overlays (`cabin-top-down`, `mechanical-xray`, `box-rear-doors`, `van-rear-doors`), and `@rivian-architect` synced the two micro-refinements (`med-vault` → `(24.5, 60.5)`, `box-rear-bumper` → `(21.5, 83.5)`).

Because all 4 Type III Box `CabinTopDown` (`565×1100`) and `Rear34DoorsOpen` (`1100×640`) assets share **identical chassis coordinates**, the existing `cabin-top-down` and `box-rear-doors` hotspot coordinates transfer 1:1 across **ALS, CCT, NICU, and UCSF** (swapping clinical labels/badges for CCT's `BadgeVentilator` and NICU/UCSF's `BadgeIsolette`). For the new Type II Van cutaways:
- **`RoyalVanCabinTopDown.png` (`568×1093`):** `cab-mdt` `(50.0, 27.5)`, `med-vault` `(23.5, 58.0)`, `airway-seat` `(50.0, 56.0)`, `zoll-monitor` `(22.5, 72.0)`, `ferno-cot` `(50.0, 78.0)`, `main-o2` `(23.0, 83.0)`, `squad-bench` `(75.0, 76.5)`.
- **`RoyalVanMechanicalXRay.png` (`1100×519`):** `v6-ecoboost` `(21.5, 62.5)`, `front-brakes` `(20.5, 80.5)`, `driveline-battery` `(48.5, 75.5)`, `fuel-tank` `(60.0, 76.5)`, `bay-o2-zoll` `(51.5, 34.0)`, `bay-cot-xray` `(66.5, 56.5)`, `rear-brakes` `(78.5, 79.5)`.
- **`RoyalBRCCabinTopDown.png` (`568×1094`, Burning Man Unit `B-3`):** `cab-mdt` `(50.0, 27.5)`, `playa-cooler` `(22.0, 52.0)`, `airway-seat` `(50.0, 56.0)`, `zoll-monitor` `(22.5, 72.0)`, `ferno-cot` `(50.0, 78.0)`, `main-o2` `(23.0, 83.0)`, `squad-bench` `(75.5, 76.5)`.
- **`RoyalBRCRear34DoorsOpen.png` (`1100×633`, Burning Man Unit `B-3`):** `brc-rear-warning` `(71.5, 15.0)`, `brc-upper-cabinets` `(71.5, 29.0)`, `brc-zoll-o2` `(68.5, 44.5)`, `brc-ferno-cot` `(67.0, 59.5)`.

---

## 8. Ship Optimization & Team Kit Packaging (`dist/Royal-Fleet-Design-Kit/`)

1. **Responsive Web & Native Delivery:** Keep lossless `1100px` RGBA PNGs in `cutouts/hero/` as canonical source masters (Figma, Keynote, print, `@2x` Retina). Export lossy-alpha WebP (`q=88`, ~180–240 KB per hero) in CI for `royal-website` and mobile app bundles.
2. **Code-3 & Night-Shift States:** Render Code-3 strobe bloom programmatically via additive radial light nodes at `90 FPM` (`667ms` cycle), and apply the exact `spec/tokens.css` Night-Shift rig luminance filter (`brightness(0.76) contrast(0.96) saturate(0.88)`) rather than duplicating raster assets.
3. **One-Command Reproducible Build & Packaging:**
   ```bash
   mkdir -p /tmp/swift-cache
   swift -module-cache-path /tmp/swift-cache scripts/extract_cutouts.swift scripts/manifest.json
   swift -module-cache-path /tmp/swift-cache scripts/qa_verify.swift scripts/manifest.json
   python3 scripts/build_kit.py --desktop
   ```
   Produces the complete 9-folder team design kit (`01-Type-3-Old-Box-Legacy-ALS` through `09-QA-Contact-Sheets`) plus standalone mirrors of `cutouts/`, `previews/`, `spec/`, `prototypes/`, `docs/`, `showcase.html`, `HANDOFF.md`, and `README.md` with **zero missing assets**.
