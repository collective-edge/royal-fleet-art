# 00 — Overview & System Architecture

> **Royal Ambulance Cel-Shaded Fleet Art & Automotive HMI Design System**
> Version `1.0.0` · Brand Kit Alignment: `royal-brand-kit v2.0` · Type System: `Collective Edge v1.0`
> Scope: 15.6" In-Cab Infotainment HMI · 12.3" Driver Cluster Strip · Crew Mobile Companion App (iOS/Android) · Live Dispatch Web

---

## 1. Executive Summary

Royal Ambulance operates a specialized Bay Area emergency medical services (EMS) and critical care transport (CCT) fleet spanning five distinct clinical service lines—from agile Type II Basic Life Support (BLS) Ford Transit vans to co-branded UCSF Benioff Children’s Hospital pediatric critical care modular boxes. Historically, EMS software interfaces fragment across disconnected vendor consoles (CAD tablets, chassis multiplexers, mobile crew apps, and dispatch maps), each displaying generic clip-art or low-contrast wireframes that fail under 2:00 AM dark-adapted driving conditions and bright California afternoon glare.

This specification defines a **single, Rivian Gen-2–grade cel-shaded fleet art and HMI design system** powered by one unified library of **75 verified shippable PNGs** (**42 multi-angle hero cutouts** across all 5 Bay Area ambulance service lines + Official Burning Man Black Rock City EMS Ambulance `Unit B-3` + Playa 6×6 UTV & Field Aid Tent with **14 pixel-locked state pairs**, **15 rotating GPS map pins & roster thumbnails**, **10 authentic clinical/fleet equipment badges**, and **8 three-surface QA contact sheets**). Rather than pursuing fragile photorealism—which degrades into uncanny artifacts under mixed lighting and fails at 1-second glance distances—every vehicle and piece of clinical hardware is rendered in a closed-contour, 2-step cel-shaded technical illustration style engineered to sit flawlessly on dark obsidian HMI displays, low-glare night-shift cabins, high-glare daylight screens, Royal Purple executive brand surfaces, and Playa Yellow Event Medical surfaces.

---

## 2. Research Foundation & Reference Lock

Following a research-first design methodology, every architectural, visual, and ergonomic decision in this specification is locked to concrete references rather than ad-hoc styling:

### Reference Lock

| Slot | Locked Reference | Preserved Traits & Bounded Role |
|---|---|---|
| **Primary Visual & HMI Direction** | **Rivian Gen-2 / Rivian OS 2.0 Unreal Engine HMI** | Cel-shaded vehicle hero occupying ≥60% of the 15.6" landscape stage; living topographic/sky atmosphere reacting to service mode; persistent driver-side vertical quick dock; deep obsidian canvas (`#0E0F11`) with translucent floating HUD glass and crisp tactile pills; real-time state morphing without hard cuts. |
| **Brand & Identity Authority** | **Royal Ambulance Brand Kit v2.0 (`royal-brand-kit`)** | Exclusive owner of brand purple tokens (`#43205B` logo fill, `#572E72` workhorse accent, `#2F193B` dark band, `#8260A2` tertiary/hover—never text on white), shared OKLCH-280 neutral ladder (`#23232A`..`#E4E4E9`), canonical alert hue meanings, official 5-point crown + 6-arm Star of Life geometry, and **Montserrat** typography rules (zero italics ever, dark-ground `+0.005em` tracking + weight step-down). |
| **Automotive Safety & Emergency Standards** | **NHTSA Visual-Manual Guidelines (Phase 1) & SAE J845 / J595 Class 1** | Exclusive owner of moving-vehicle lockouts (`> 5 mph` / non-Park), ≤2.0 s single-glance / ≤12.0 s Total Eyes-Off-Road Time (TEORT) task budgets, 64×64 px gloved in-cab touch targets, night-shift dark-adapted luminance ceiling (`≤ 15 cd/m²`, zero `#FFFFFF` glare), and 90 FPM (`667 ms`) Class 1 emergency lightbar flash cadence. |

### Decision Ledger

| Decision | Source | Role Rule Preserved | Engineering Rationale |
|---|---|---|---|
| **Closed-contour cel-shaded RGBA cutouts (`#181A1E` ink) over photorealistic 3D** | Rivian Gen-2 HMI | Media role: bespoke stylized vehicle illustration | Guarantees instant silhouette recognition in <0.5 s glances across all 4 lighting themes and runs at 60 fps on low-power ARM MDT/mobile GPUs without WebGL shader overhead. |
| **Obsidian `#0E0F11` default canvas + Night-Shift `#070709` (`#D4CFC7` warm ink)** | Rivian Gen-2 + NHTSA / EMS ergonomics | Surface role: dark-first cabin; brand purple reserved for active controls & livery | Prevents cabin windshield glare during 24-hour Bay Area night shifts while letting Royal’s purple livery and semantic telemetry pop cleanly. |
| **Montserrat sans + strictly whitelisted tabular monospace** | `royal-brand-kit` Type System v1.0 | Mono role: live vitals, O2 PSI, ETA, CAD/Unit IDs, hex tokens, paths only | Prevents `1`/`I`/`l` and `0`/`O` ambiguity on radio readbacks and stops numeric gauges from jittering horizontally during live 1 Hz updates. |
| **Brand purple never used as an operational alert color** | `royal-brand-kit` `tokens.json` | Alert role: canonical Emerald/Amber/Crimson + O2 Cyan & Shore Indigo | Ensures a paramedic never confuses Royal brand chrome with a Code-3 fault, low-O2 warning, or shore-power disconnect. |
| **Pixel-locked union-bbox pairs for Doors, X-Ray, and Roof-Off Cutaway** | `scripts/extract_cutouts.swift` | State transition role: zero spatial drift | Enables GPU-only `opacity` and `clip-path` transitions at 60 fps with 0 px chassis shift between solid and cutaway states. |

---

## 3. Product Surface Matrix

One unified asset and token pipeline feeds all five Royal Ambulance digital surfaces:

| Surface | Target Viewport & Density | Orientation | Primary Operator | Default Theme | Core Vehicle Art Assets Used | Min Touch Target |
|---|---|---|---|---|---|---|
| **1. In-Cab Center HMI** | 15.6" `2560×1440` (logical `1280×720` @2x; responsive down to `1280×800` MDT) | 16:9 Landscape | Driver (left seat) & Attending Medic (right seat) | Obsidian Night (auto-switches to Daylight / Night-Shift via ambient lux + headlight bus) | All 5 Front 3/4 heroes, 4 pixel-locked state pairs, 6 equipment badges | **64×64 px** (72 px dock) |
| **2. Driver Cluster Strip** | 12.3" `1920×720` (logical `960×360` @2x) | 8:3 Ultrawide | Driver (eyes-forward peripheral strip) | Obsidian Night / Night-Shift Low-Glare | Mini top-down unit icon, compact Front 3/4 thumb (`320px`), Code-3 / O2 / Gear / Speed telemetry | Non-touch (steering wheel switches only) |
| **3. Crew Mobile Companion** | iOS `390×844` / `430×932` (`@3x`); Android `412×915` (`xxxhdpi`) | Portrait (primary) | Off-truck Crew, Field Supervisors, Fleet Techs | Follows OS (`Obsidian` / `Daylight`) | All 5 Front 3/4 heroes, Rear Doors & Cabin Cutaway, 6 badges, Top-Down GPS map pins | **48×48 px** (56 px action pills) |
| **4. Mobile Widgets & Live Activity** | iOS Medium (`338×158 pt`), Large (`338×354 pt`), Dynamic Island Compact/Expanded | Portrait / Lock Screen | On-shift Crew | Adaptive (`Obsidian` / `Daylight`) | `*_thumb.png` (`320px`), `BadgeO2Tank`, `BadgeZollMonitor`, `RoyalBoxTopDown_pin` | OS tap deep-link |
| **5. Live Dispatch Web & Dashboards** | `1440×900` to `3840×2160` (`royal-website`, `web-royal-internal-dashboards`) | Desktop Landscape | Bay Area Dispatchers, Ops Leaders, Hospital Partners | Royal Brand Surface / Obsidian / Daylight | Top-Down GPS map pins (`260px`), Roster thumbs (`320px`), Full-res heroes & X-Ray inspector | **36×36 px** (pointer) / **44×44 px** (touch) |

---

## 4. Fleet Taxonomy & Service-Line Architecture

Royal Ambulance’s fleet is organized into **five canonical service-line modes**. Just like Rivian’s drive modes, selecting a service line reconfigures the vehicle hero cutout, Bay Area ambient atmosphere, suspension stance, clinical loadout badges, and available telemetry channels:

| Mode Key | Service Line | Chassis & Livery | Hero Cutout (`cutouts/hero/`) | Thumb (`cutouts/map-pins/`) | Map Pin | Crew Configuration | Signature Clinical Loadout | Mode Accent (Dark) |
|---|---|---|---|---|---|---|---|---|
| `bls` | **BLS** · Basic Life Support | Type II Full Royal Purple Ford Transit High-Roof Van | `RoyalVanFront34.png` (`1100×648`) | `RoyalVanFront34_thumb.png` | `RoyalVanTopDown_pin.png` | 2× EMT-B | Ferno Powered Cot, Main O2 Manifold, BLS Airway & AED | `#A782CA` |
| `als` | **ALS** · Advanced Life Support | Type III Old Box — Legacy White & Purple Livery (Ford E-450; legacy box distinct from current all-purple Type III boxes) | `RoyalBoxFront34.png` (`1100×686`) | `RoyalBoxFront34_thumb.png` | `RoyalBoxTopDown_pin.png` | Paramedic + EMT | Zoll X Series 12-Lead/Defib, Ferno POWER X1, ALS Med Vault, O2 | `#E55353` |
| `cct` | **CCT** · Critical Care Transport | Type III All-Purple Flagship Ford E-450 Modular Box | `RoyalCCTBoxFront34.png` (`1100×686`) | `RoyalCCTBoxFront34_thumb.png` | `RoyalCCTBoxTopDown_pin.png` | CCT-RN + 2× EMT | Zoll X Series, Transport Ventilator, Multi-Channel IV Pumps, Ferno POWER X1 | `#B58CE0` |
| `nicu` | **NICU** · Neonatal Intensive Care | Type III All-Purple Specialty Box + Stork Livery | `RoyalNICUFront34.png` (`1100×622`) | `RoyalNICUFront34_thumb.png` | `RoyalNICUTopDown_pin.png` | NICU-RN + RT + EMT | Climate-Controlled Transport Isolette Deck, Blended O2/Medical Air, Zoll X | `#D5B3F5` |
| `ucsf` | **UCSF CCT** · Pediatric Specialty | Type III Co-Branded White & Royal Blue Ford E-450 Box | `RoyalUCSFFront34.png` (`1072×689`) | `RoyalUCSFFront34_thumb.png` | `RoyalUCSFTopDown_pin.png` | UCSF Benioff Pediatric Team + Royal EMTs | Pediatric Critical Care Deck, Zoll X Series, Ferno Cot, UCSF Co-Brand | `#4F93E8` |
| `event` | **EVENT / PLAYA (BRC B-3)** · Royal Event Medical | Official **Black Rock City EMS Ambulance (`Unit B-3`)** (White & `#E8CE44` Gold Ford E-350 Type II) + Playa 6×6 UTV + Field Aid Tent | `RoyalBRCFront34.png` (`1100×644`), `RoyalEventUTVFront34.png` (`1086×713`), `RoyalEventMedTentFront34.png` (`897×730`) | `RoyalBRCFront34_thumb.png`, `RoyalEventUTVFront34_thumb.png`, `RoyalEventMedTentFront34_thumb.png` | `RoyalBRCTopDown_pin.png`, `RoyalEventUTVTopDown_pin.png` | REM EMT / RN / Paramedic / Ops | Ferno Cot, Zoll X Series, Chilled Saline Cooler, Trauma Jump Bag, P25 Radio | `#FFBF00` / `#E8CE44` |

### Supported Multi-Angle & Pixel-Locked Interactive Views

| Fleet Family | Front 3/4 | Side Profile | Side Mechanical X-Ray | Rear 3/4 Closed ↔ Doors Open *(locked)* | Top-Down Roof ↔ Cabin Cutaway *(locked)* |
|---|---|---|---|---|---|
| **Type III Old Box (Legacy)** (`als`) | `RoyalBoxFront34.png` | `RoyalBoxSideProfile.png` | `RoyalBoxMechanicalXRay.png` *(locked)* | `RoyalBoxRear34.png` ↔ `DoorsOpen` | `RoyalBoxTopDown.png` ↔ `RoyalBoxCabinTopDown.png` |
| **Type III CCT All-Purple Box** (`cct`) | `RoyalCCTBoxFront34.png` | `RoyalCCTBoxSideProfile.png` | *(Uses Type III E-450 X-Ray architecture)* | `RoyalCCTBoxRear34.png` ↔ `DoorsOpen` | `RoyalCCTBoxTopDown.png` ↔ `RoyalCCTBoxCabinTopDown.png` |
| **Type III NICU Stork Box** (`nicu`) | `RoyalNICUFront34.png` | `RoyalNICUSideProfile.png` | *(Uses Type III E-450 X-Ray architecture)* | `RoyalNICURear34.png` ↔ `DoorsOpen` | `RoyalNICUTopDown.png` ↔ `RoyalNICUCabinTopDown.png` |
| **Type II BLS Transit Van** (`bls`) | `RoyalVanFront34.png` | `RoyalVanSideProfile.png` | `RoyalVanMechanicalXRay.png` *(locked)* | `RoyalVanRear34.png` ↔ `DoorsOpen` | `RoyalVanTopDown.png` ↔ `RoyalVanCabinTopDown.png` |
| **UCSF Benioff Peds CCT Box** (`ucsf`) | `RoyalUCSFFront34.png` | `RoyalUCSFSideProfile.png` | *(Uses Type III E-450 X-Ray architecture)* | `RoyalUCSFRear34.png` ↔ `DoorsOpen` | `RoyalUCSFTopDown.png` ↔ `RoyalUCSFCabinTopDown.png` |
| **Event Medical / Burning Man — BRC EMS `Unit B-3`** (`event`) | `RoyalBRCFront34.png` | `RoyalBRCSideProfile.png` | *(Type II E-350 chassis)* | `RoyalBRCRear34.png` ↔ `DoorsOpen` | `RoyalBRCTopDown.png` ↔ `RoyalBRCCabinTopDown.png` |
| **Event Medical / Playa — 6×6 UTV & Field Aid Tent** (`event`) | `RoyalEventUTVFront34.png` + `RoyalEventMedTentFront34.png` | `RoyalEventUTVSideProfile.png` | *Open roll-cage UTV* | *Open rear litter deck* | `RoyalEventUTVTopDown.png` (`_pin.png` for Playa GPS) |

---

## 5. Shared Asset & Token Pipeline Architecture

```mermaid
flowchart LR
    BK["royal-brand-kit v2.0\n(Palette, Crown/Star SVGs, Montserrat)"] --> RAW["raw/*_raw.jpg\n(52 Natively Branded Cel Masters)"]
    BK --> TOK["spec/tokens.json (W3C DTCG)\nspec/tokens.css"]
    RAW --> EXT["scripts/extract_cutouts.swift\n(BFS Alpha + 2-Ring Defringe + Union-BBox Lock)"]
    EXT --> CUT["cutouts/\n42 Hero · 15 Pins/Thumbs · 10 Badges"]
    EXT --> QA["previews/qa_sheet_*.png\n(8 Three-Surface QA Proof Sheets)"]
    CUT --> HS["spec/hotspots.json\n(Normalized % Coords + Ground Baselines)"]
    TOK --> HMI["15.6 in In-Cab HMI\n& 12.3 in Cluster"]
    TOK --> MOB["iOS / Android\nMobile Companion & Widgets"]
    TOK --> WEB["Live Dispatch Web\n& Showcase Hub"]
    CUT --> HMI
    CUT --> MOB
    CUT --> WEB
    HS --> HMI
    HS --> MOB
    HS --> WEB
```

### Single-Source-of-Truth Contract Rules
1. **Zero Asset Forking:** Every downstream client (In-Cab Qt/WebView/React HMI, iOS SwiftUI, Android Jetpack Compose, Next.js/Astro Dispatch Web) MUST consume the exact PNG masters (or deterministic build-time WebP/AVIF transcodes generated from `cutouts/`) without re-cropping, re-coloring, or CSS-inverting Royal logos.
2. **Token Parity:** `spec/tokens.json` is the canonical W3C Design Tokens Community Group (DTCG) source; `spec/tokens.css` is its exact 1:1 CSS custom property projection; SwiftUI `Color`/`Font` structs and Jetpack Compose `CompositionLocal` themes generate directly from `spec/tokens.json` (see [`spec/06-engineering-handoff.md`](06-engineering-handoff.md)).
3. **Coordinate Independence:** All interactive equipment hotspots and floor-plane offsets live in [`spec/hotspots.json`](hotspots.json) using normalized `0–100%` coordinates relative to the asset’s locked bounding box—ensuring identical pin placement on a `2560×1440` in-cab screen and a `390×844` iPhone viewport.

---

## 6. Specification Suite Index

| Document | Contents | Primary Consumers |
|---|---|---|
| [`00-overview-and-architecture.md`](00-overview-and-architecture.md) | Executive summary, Refero research lock, surface matrix, fleet taxonomy, pipeline architecture | Product, Design Leadership, All Engineers |
| [`01-design-system-tokens.md`](01-design-system-tokens.md) + [`tokens.json`](tokens.json) + [`tokens.css`](tokens.css) | Complete color, 4-theme surface matrix, EMS telemetry semantics, Montserrat/mono type scale, spacing, radii, glass blur, touch targets | Design Systems, Frontend, iOS, Android, HMI |
| [`02-cel-shading-art-direction.md`](02-cel-shading-art-direction.md) | Rivian Gen-2 cel-shaded art bible: camera rigs, ink weights, 2-step shading, ground-plane math, livery zones, Ferno/Zoll accuracy, QA gates | Illustrators, 3D/AI Art Pipeline, QA |
| [`03-incab-hmi-spec.md`](03-incab-hmi-spec.md) | 15.6" Center Display + 12.3" Driver Cluster pixel layouts, interactive vehicle stage, Code-3 takeover, NHTSA moving-vehicle lockout matrix | Automotive HMI & Embedded Engineers |
| [`04-mobile-companion-spec.md`](04-mobile-companion-spec.md) | iOS/Android Crew App hero stage, quick-action pill bar, telemetry sheet, live GPS dispatch map, Home Screen Widgets & Dynamic Island Live Activity | iOS (SwiftUI) & Android (Compose) Engineers |
| [`05-motion-and-interaction-spec.md`](05-motion-and-interaction-spec.md) | Spring physics (`stiffness/damping/mass`), cubic-beziers, pixel-locked cross-dissolve timings, SAE Class 1 90 FPM flash rhythm, reduced-motion fallbacks | Motion Designers, HMI/Mobile/Web Engineers |
| [`06-engineering-handoff.md`](06-engineering-handoff.md) + [`hotspots.json`](hotspots.json) | WebP/AVIF/PNG delivery & byte budgets, React/SwiftUI/Compose/Mapbox code contracts, hotspot schema, WCAG AA/AAA & EMS night-vision DoD checklist | Engineering Leads, QA, Release Verification |
| [`07-design-language-extensions.md`](07-design-language-extensions.md) | Website & marketing storytelling, all 10 equipment capability cards, UCSF/NICU partner co-branding, and Royal Event Medical / Burning Man (Black Rock City) extensions | Brand Designers, Marketing Web, Event Medical Ops |
| [`08-website-and-collateral-cookbook.md`](08-website-and-collateral-cookbook.md) | Copy-paste Astro 6 (`royal-website`) + MapLibre GL components for Rivian-OS fleet switcher, X-Ray/cutaway reveal, 10-badge grid, Burning Man storytelling, plus Figma/Keynote/Canva collateral recipes | Web Engineers, Designers, Marketing & Recruiting |
| [`../HANDOFF.md`](../HANDOFF.md) | Master GitHub & Desktop Team Kit (`Royal-Fleet-Design-Kit/`) handoff guide, quickstart by role, build workflow, and GitHub Pages release checklist | All Teams, Executives, External Partners |
