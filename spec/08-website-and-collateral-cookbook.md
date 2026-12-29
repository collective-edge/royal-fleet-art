# 08 — Royal OS Website & Collateral Cookbook

> **Purpose:** Practical, copy-pasteable playbook for using `royal-fleet-art` to (1) upgrade **`royal-website`** (`Astro 6` + hand-written CSS + `MapLibre GL`) and internal React dashboards with a live **Rivian-OS interactive feel**, and (2) build cohesive, agency-grade **decks, hospital partner one-pagers, recruiting campaigns, Burning Man / festival flyers, and social collateral** in Figma, Keynote, PowerPoint, and Canva.
> **Verified Against:** `/Users/jacob/collective-edge/royal-website/` (`astro@6.3.2`, `src/styles/tokens.css`, `maplibre-gl@6.14.0`, `npm run check` + `npm run design-check`).

---

## 1. Updating `royal-website` (Astro 6 + Hand-Written CSS)

### 1.1 Asset Sync Setup (`public/images/fleet/`)
Copy production cutouts (or CI-converted WebP q88 derivatives) into `royal-website/public/images/fleet/` so Cloudflare Workers serves them from the same origin with zero third-party DNS hops:

```bash
# Run from /Users/jacob/collective-edge/royal-website/
mkdir -p public/images/fleet/{hero,badges,pins}
cp ../royal-fleet-art/cutouts/hero/*.png public/images/fleet/hero/
cp ../royal-fleet-art/cutouts/badges/*.png public/images/fleet/badges/
cp ../royal-fleet-art/cutouts/map-pins/*.png public/images/fleet/pins/
```

> **`royal-website` CI Guardrails (`npm run check`):**
> - **Zero em-dashes** in `.astro` / `.md` prose (`npm run check:dashes` enforces periods, commas, or middots `·`).
> - Add custom acronyms (`Ferno`, `Zoll`, `Isolette`, `SurePower`, `BRC`) to `cspell.json` if flagged by `npm run check:spelling`.
> - Run `npm run check` and `npm run design-check` (must print `clean`) before opening a PR.

### 1.2 Page-to-Module Drop-In Map

| `royal-website` Page | Module to Drop In | Recommended Cutouts |
|---|---|---|
| `src/pages/index.astro` & `src/pages/services.astro` | **Recipe A:** Rivian-OS Fleet Mode Switcher (`FleetStage.astro`) | All 6 `Front34` heroes (`BLS`, `ALS Legacy`, `CCT`, `NICU`, `UCSF`, `BRC B-3`) |
| `src/pages/critical-care-transport.astro`, `paramedic.astro`, `emt.astro` | **Recipe B:** Mechanical X-Ray & Patient Bay Cutaway (`VehicleCutaway.astro`) + **Recipe C:** 10-Badge Equipment Grid | `RoyalBoxSideProfile`/`XRay`, `RoyalVanSideProfile`/`XRay`, `RoyalCCTBoxCabinTopDown`, `RoyalNICUCabinTopDown`, `Badge*.png` |
| `src/pages/burning-man.astro` & `src/pages/events.astro` | **Recipe D:** Burning Man `Unit B-3` & Event Medical Storytelling (`PlayaShowcase.astro`) | `RoyalBRC*` (all 6 angles), `RoyalEventUTV*` (full purple & white), `RoyalEventMedTentFront34` (full `#43205B` purple) |
| `src/components/StationMap.astro` | **Recipe E:** Rotating MapLibre GL Fleet Pins | `RoyalBoxTopDown_pin.png`, `RoyalVanTopDown_pin.png`, `RoyalCCTBoxTopDown_pin.png`, `RoyalBRCTopDown_pin.png`, `RoyalEventUTVTopDown_pin.png` |

---

### Recipe A — Rivian-OS Fleet Mode Switcher (`src/components/FleetStage.astro`)

Uses `royal-website/src/styles/tokens.css` variables directly (`--royal-midnight`, `--royal-midnight-raise`, `--royal-purple`, `--royal-light-purple`, `--royal-on-dark`) with zero external JS libraries:

```astro
---
// src/components/FleetStage.astro
const modes = [
  {
    id: 'bls', label: 'BLS', sub: 'Type II Transit Van',
    title: 'Type II Full-Purple Ambulance',
    img: '/images/fleet/hero/RoyalVanFront34.png',
    y: '1px', scale: '0.98', accent: '#A782CA',
    specs: [['Chassis', 'Ford Transit'], ['Crew', '2x EMT-B'], ['Cot', 'Ferno POWER X1'], ['Role', 'Medical / IFT']],
    badges: ['BadgeFernoGurney.png', 'BadgeO2Tank.png', 'BadgeLightbar.png']
  },
  {
    id: 'als', label: 'ALS Legacy', sub: 'Type III Old Box (Legacy)',
    title: 'Type III Old Box (Legacy White & Purple)',
    img: '/images/fleet/hero/RoyalBoxFront34.png',
    y: '0px', scale: '1.00', accent: '#E55353',
    specs: [['Chassis', 'Ford E-450'], ['Crew', 'Paramedic + EMT'], ['Monitor', 'Zoll X Series'], ['Livery', 'Legacy White & Purple']],
    badges: ['BadgeZollMonitor.png', 'BadgeFernoGurney.png', 'BadgeO2Tank.png', 'BadgeLightbar.png']
  },
  {
    id: 'cct', label: 'CCT', sub: 'All-Purple Critical Care',
    title: 'Type III All-Purple CCT Box',
    img: '/images/fleet/hero/RoyalCCTBoxFront34.png',
    y: '0px', scale: '1.00', accent: '#B58CE0',
    specs: [['Chassis', 'Ford E-450'], ['Crew', 'CCT-RN + 2x EMT'], ['Monitor', 'Zoll X Series'], ['ICU', 'Ventilator + IV Pumps']],
    badges: ['BadgeVentilator.png', 'BadgeZollMonitor.png', 'BadgeFernoGurney.png', 'BadgeO2Tank.png']
  },
  {
    id: 'nicu', label: 'NICU', sub: 'Neonatal Stork Box',
    title: 'NICU Specialty Stork Box',
    img: '/images/fleet/hero/RoyalNICUFront34.png',
    y: '2px', scale: '1.06', accent: '#D5B3F5',
    specs: [['Chassis', 'Ford E-450'], ['Crew', 'NICU RN + RT'], ['Deck', 'Transport Isolette'], ['Gases', 'Blended O2 / Air']],
    badges: ['BadgeIsolette.png', 'BadgeVentilator.png', 'BadgeZollMonitor.png', 'BadgeO2Tank.png']
  },
  {
    id: 'ucsf', label: 'UCSF CCT', sub: 'Benioff Pediatric',
    title: 'UCSF Benioff Children’s CCT Box',
    img: '/images/fleet/hero/RoyalUCSFFront34.png',
    y: '-1px', scale: '0.99', accent: '#4F93E8',
    specs: [['Chassis', 'Ford E-450'], ['Partner', 'UCSF Benioff'], ['Monitor', 'Zoll X Series'], ['Mission', 'Pediatric CCT']],
    badges: ['BadgeIsolette.png', 'BadgeZollMonitor.png', 'BadgeFernoGurney.png', 'BadgeLightbar.png']
  },
  {
    id: 'brc', label: 'BRC PLAYA', sub: 'Burning Man Unit B-3',
    title: 'Black Rock City EMS Ambulance (Unit B-3)',
    img: '/images/fleet/hero/RoyalBRCFront34.png',
    y: '1px', scale: '0.99', accent: '#E8CE44',
    specs: [['Unit', 'BRC B-3'], ['Chassis', 'Ford E-350'], ['Event', 'Black Rock City'], ['Bay', 'Saline Cooler + Zoll X']],
    badges: ['BadgeMedBag.png', 'BadgeRadioDispatch.png', 'BadgeZollMonitor.png', 'BadgeFernoGurney.png']
  }
];
---

<section class="royal-os-stage" data-fleet-stage>
  <div class="royal-os-pills" role="tablist" aria-label="Royal Ambulance Fleet Modes">
    {modes.map((m, i) => (
      <button
        type="button"
        role="tab"
        aria-selected={i === 2 ? 'true' : 'false'}
        class={`os-pill ${i === 2 ? 'is-active' : ''}`}
        data-mode-btn={m.id}
        data-mode-json={JSON.stringify(m)}
      >
        <strong>{m.label}</strong>
        <span>{m.sub}</span>
      </button>
    ))}
  </div>

  <div class="royal-os-grid">
    <div class="os-viewport">
      <div class="os-ground-pad" aria-hidden="true"></div>
      <img
        data-stage-img
        src={modes[2].img}
        alt={modes[2].title}
        width="1100"
        height="686"
        loading="eager"
      />
    </div>

    <div class="os-hud">
      <h3 data-stage-title>{modes[2].title}</h3>
      <div class="os-specs" data-stage-specs>
        {modes[2].specs.map(([k, v]) => (
          <div class="os-spec"><small>{k}</small><b>{v}</b></div>
        ))}
      </div>
      <div class="os-badges" data-stage-badges>
        {modes[2].badges.map((b) => (
          <img src={`/images/fleet/badges/${b}`} alt="" width="48" height="48" />
        ))}
      </div>
    </div>
  </div>
</section>

<style>
  .royal-os-stage {
    background: radial-gradient(circle at 46% 26%, rgba(87, 46, 114, 0.42), var(--royal-midnight) 72%);
    border: 1px solid var(--royal-midnight-rule);
    border-radius: 24px;
    padding: var(--space-6, 1.5rem);
    color: var(--royal-white);
  }
  .royal-os-pills { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 20px; }
  .os-pill {
    font: inherit; text-align: left; cursor: pointer;
    padding: 10px 14px; border-radius: 12px;
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(255, 255, 255, 0.12);
    color: var(--royal-on-dark);
    transition: border-color 160ms ease, background 160ms ease;
  }
  .os-pill strong { display: block; font-size: 13px; color: #fff; letter-spacing: 0.04em; }
  .os-pill span { font-size: 11px; color: var(--royal-on-dark-muted); }
  .os-pill.is-active { background: var(--royal-purple); border-color: var(--mode-accent, var(--royal-light-purple)); }
  .royal-os-grid { display: grid; grid-template-columns: 1.45fr 1fr; gap: 24px; align-items: end; }
  @media (max-width: 860px) { .royal-os-grid { grid-template-columns: 1fr; } }
  .os-viewport { position: relative; min-height: 300px; display: flex; align-items: flex-end; justify-content: center; padding-bottom: 20px; }
  .os-ground-pad {
    position: absolute; bottom: 8px; width: 82%; height: 40px;
    background: radial-gradient(ellipse at center, rgba(0, 0, 0, 0.72) 0%, rgba(0, 0, 0, 0) 72%);
  }
  .os-viewport img {
    position: relative; max-width: 100%; max-height: 310px; height: auto;
    filter: drop-shadow(0 16px 24px rgba(0, 0, 0, 0.5));
    transition: transform 420ms cubic-bezier(0.22, 1, 0.36, 1), opacity 180ms ease;
  }
  .os-hud {
    background: rgba(18, 20, 26, 0.65); border: 1px solid var(--royal-midnight-rule);
    border-radius: 18px; padding: 20px; backdrop-filter: blur(12px);
  }
  .os-specs { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin: 14px 0; }
  .os-spec { background: rgba(255, 255, 255, 0.05); border-radius: 10px; padding: 8px 10px; }
  .os-spec small { display: block; font-size: 10px; text-transform: uppercase; letter-spacing: 0.08em; color: var(--royal-on-dark-muted); }
  .os-spec b { font-size: 13px; color: #fff; font-variant-numeric: tabular-nums lining-nums; }
  .os-badges { display: flex; gap: 8px; padding-top: 12px; border-top: 1px solid var(--royal-midnight-rule); }
  .os-badges img { background: rgba(255, 255, 255, 0.06); border-radius: 10px; padding: 4px; }
</style>

<script>
  document.querySelectorAll('[data-fleet-stage]').forEach((stage) => {
    const img = stage.querySelector('[data-stage-img]');
    const title = stage.querySelector('[data-stage-title]');
    const specs = stage.querySelector('[data-stage-specs]');
    const badges = stage.querySelector('[data-stage-badges]');
    const btns = stage.querySelectorAll('[data-mode-btn]');
    btns.forEach((btn) => {
      btn.addEventListener('click', () => {
        const m = JSON.parse(btn.dataset.modeJson || '{}');
        btns.forEach((b) => { b.classList.toggle('is-active', b === btn); b.setAttribute('aria-selected', String(b === btn)); });
        stage.style.setProperty('--mode-accent', m.accent);
        img.style.opacity = '0';
        setTimeout(() => {
          img.src = m.img; img.alt = m.title;
          img.style.transform = `translateY(${m.y}) scale(${m.scale})`;
          title.textContent = m.title;
          specs.innerHTML = m.specs.map(([k, v]) => `<div class="os-spec"><small>${k}</small><b>${v}</b></div>`).join('');
          badges.innerHTML = m.badges.map((b) => `<img src="/images/fleet/badges/${b}" alt="" width="48" height="48" />`).join('');
          img.style.opacity = '1';
        }, 140);
      });
    });
  });
</script>
```

---

### Recipe B — Click / Scrub Mechanical X-Ray & Roof-Off Cutaway (`src/components/VehicleCutaway.astro`)

Works identically for **all 14 pixel-locked pairs** (`Side ↔ X-Ray`, `Rear ↔ Doors Open`, `Top-Down ↔ Cabin Cutaway`). Zero layout shift because both PNGs occupy `grid-area: 1 / 1`:

```astro
---
// src/components/VehicleCutaway.astro
interface Props {
  baseSrc: string;     // e.g. "/images/fleet/hero/RoyalBoxSideProfile.png"
  overlaySrc: string;  // e.g. "/images/fleet/hero/RoyalBoxMechanicalXRay.png"
  mode?: 'wipe' | 'dissolve';
  label: string;
}
const { baseSrc, overlaySrc, mode = 'wipe', label } = Astro.props;
---

<div class="cutaway-card" data-cutaway data-mode={mode} style="--reveal: 55%;">
  <div class="cutaway-stack">
    <img src={baseSrc} alt={label} class="layer-base" />
    <img src={overlaySrc} alt={`${label} cutaway`} class="layer-alt" />
    {mode === 'wipe' && <div class="xray-beam" aria-hidden="true"></div>}
  </div>
  {mode === 'wipe' ? (
    <label class="cutaway-ctrl">
      <span>X-Ray Reveal</span>
      <input type="range" min="0" max="100" value="55" data-wipe-slider />
    </label>
  ) : (
    <button type="button" class="cutaway-toggle" data-dissolve-btn aria-pressed="false">
      Toggle Cutaway
    </button>
  )}
</div>

<style>
  .cutaway-stack { position: relative; display: grid; place-items: center; }
  .cutaway-stack img { grid-area: 1 / 1; width: 100%; height: auto; display: block; }
  [data-mode="wipe"] .layer-alt { clip-path: inset(0 calc(100% - var(--reveal)) 0 0); }
  [data-mode="dissolve"] .layer-alt { opacity: 0; transition: opacity 320ms cubic-bezier(0.4, 0, 0.2, 1); }
  [data-mode="dissolve"].is-open .layer-alt { opacity: 1; }
  .xray-beam {
    position: absolute; top: 4%; bottom: 4%; left: var(--reveal); width: 2px;
    background: #A782CA; box-shadow: 0 0 14px rgba(167, 130, 202, 0.8); pointer-events: none;
  }
</style>

<script>
  document.querySelectorAll('[data-cutaway]').forEach((el) => {
    const slider = el.querySelector('[data-wipe-slider]');
    if (slider) slider.addEventListener('input', (e) => el.style.setProperty('--reveal', `${e.target.value}%`));
    const btn = el.querySelector('[data-dissolve-btn]');
    if (btn) btn.addEventListener('click', () => {
      const open = el.classList.toggle('is-open');
      btn.setAttribute('aria-pressed', String(open));
    });
  });
</script>
```

---

### Recipe C — 10-Badge Equipment Capability Grid (`src/components/EquipmentGrid.astro`)

Drop straight onto `services.astro`, `critical-care-transport.astro`, `paramedic.astro`, or `burning-man.astro`:

```astro
---
const gear = [
  { img: 'BadgeFernoGurney.png', cat: 'PATIENT LOAD', name: 'Ferno POWER X1 Cot', spec: '700 lb · Hydraulic Lift' },
  { img: 'BadgeZollMonitor.png', cat: 'CARDIAC CARE', name: 'Zoll X Series', spec: '12-Lead · Defib · EtCO2' },
  { img: 'BadgeIsolette.png', cat: 'NICU / PEDS', name: 'Transport Isolette', spec: 'Thermal Canopy · Shock Deck' },
  { img: 'BadgeVentilator.png', cat: 'CRITICAL CARE', name: 'ICU Ventilator', spec: 'Pressure/Volume · Blended O2' },
  { img: 'BadgeO2Tank.png', cat: 'MEDICAL GAS', name: 'Main O2 Manifold', spec: '2,050 PSI · Dual Flowmeters' },
  { img: 'BadgeMedBag.png', cat: 'FIELD RESPONSE', name: 'ALS Trauma Jump Pack', spec: 'Royal Purple MOLLE · Airway' },
  { img: 'BadgeRadioDispatch.png', cat: 'TACTICAL COMMS', name: 'P25 Dispatch Radio', spec: 'Encrypted Bay Area & Playa' },
  { img: 'BadgeLightbar.png', cat: 'EMERGENCY OPTICS', name: 'SAE Class 1 LEDs', spec: '8,100+ cd · 90 FPM · Auto-Dim' },
  { img: 'BadgeDieselEngine.png', cat: 'POWERTRAIN', name: 'Commercial V8', spec: 'Dual 240A Alt · 120V Inverter' },
  { img: 'BadgeBrakeCaliper.png', cat: 'CHASSIS SAFETY', name: 'Heavy-Duty Brakes', spec: 'Vented Rotors · Rear Kneel' }
];
---

<div class="gear-grid">
  {gear.map((g) => (
    <article class="gear-card">
      <div class="gear-icon"><img src={`/images/fleet/badges/${g.img}`} alt={g.name} width="84" height="84" loading="lazy" /></div>
      <p class="gear-eyebrow">{g.cat}</p>
      <h4>{g.name}</h4>
      <p class="gear-spec">{g.spec}</p>
    </article>
  ))}
</div>

<style>
  .gear-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap: 16px; }
  .gear-card {
    background: var(--royal-white); border: 1px solid var(--royal-hairline-tint);
    border-radius: 18px; padding: 18px; box-shadow: var(--shadow-card);
  }
  .gear-icon {
    width: 96px; height: 96px; display: grid; place-items: center;
    background: var(--royal-surface); border-radius: 14px; margin-bottom: 12px;
  }
  .gear-eyebrow { font-size: 11px; font-weight: 700; letter-spacing: 0.1em; color: var(--royal-purple); margin: 0 0 4px; }
  .gear-card h4 { font-size: 16px; font-weight: 700; color: var(--royal-charcoal); margin: 0 0 4px; }
  .gear-spec { font-size: 13px; color: var(--royal-muted); margin: 0; font-variant-numeric: tabular-nums lining-nums; }
</style>
```

---

### Recipe D — Event Medical & Burning Man `Unit B-3` Storytelling Module (`burning-man.astro` / `events.astro`)

Combine all 3 Event Medical heroes on a `--royal-dark-purple` (`#2F193B`) or `--royal-midnight` band:
1. **Primary Vehicle Hero:** `RoyalBRCFront34.png` (Official Burning Man Black Rock City EMS Ambulance `Unit B-3` — the **only** rig with the `#E8CE44` golden-yellow diagonal wrap + full-width front brow LED lightbar), paired with `VehicleCutaway.astro` toggling `RoyalBRCRear34.png` ↔ `RoyalBRCRear34DoorsOpen.png` and `RoyalBRCTopDown.png` ↔ `RoyalBRCCabinTopDown.png`.
2. **Supporting Field Ops Row (2-Up Cards):**
   - **6×6 Event Medical UTV** (`RoyalEventUTVFront34.png` — clean Royal Purple `#43205B` + Light Purple `#8260A2` + White, zero yellow body stripe) for rapid festival/stadium/Playa patient extraction.
   - **Royal Event Medical Field Aid Station** (`RoyalEventMedTentFront34.png` — full Royal Purple `#43205B` roof & valance with crisp white `ROYAL EVENT MEDICAL` branding, zero yellow stripes) paired with the 2025 Black Rock City stat callout (`1,390 patients · 15 days`).

### Recipe E — Rotating Fleet Pins in `StationMap.astro` (MapLibre GL 6)

```ts
// Drop inside StationMap.astro's map.on('load', ...) callback
const pinUrl = '/images/fleet/pins/RoyalCCTBoxTopDown_pin.png';
const image = await map.loadImage(pinUrl);
map.addImage('royal-cct-pin', image.data);

map.addLayer({
  id: 'royal-station-units',
  type: 'symbol',
  source: 'royal-stations',
  layout: {
    'icon-image': 'royal-cct-pin',
    'icon-size': 0.16,                 // ~42px wide on Retina
    'icon-rotate': ['get', 'heading'], // 0 deg = North, matches vertical top-down masters
    'icon-rotation-alignment': 'map',
    'icon-allow-overlap': true
  }
});
```

> **Note for React / Tailwind Internal Dashboards (`web-royal-internal-dashboards`):** Import `spec/tokens.css` in your root stylesheet and reuse the exact React `RoyalVehicleStage.tsx` contract in [`spec/06-engineering-handoff.md`](06-engineering-handoff.md) §2.1 alongside Tailwind `grid` + `[grid-area:1/1]` stacking.

---

## 2. Making Agency-Grade Collateral (Figma, Keynote, PowerPoint & Canva)

Every PNG in `dist/Royal-Fleet-Design-Kit/` (`01`–`08`) is pre-extracted with closed `#181A1E` cel-ink contours and zero halos, ready to drop straight onto dark, purple, or white layouts.

### 2.1 Angle-to-Format Pairing Cheat Sheet

| Collateral Format | Recommended Folder & Angle | Why It Works |
|---|---|---|
| **Executive Deck Covers & Recruiting Hero Slides** | `Front34` (`RoyalCCTBoxFront34`, `RoyalVanFront34`, `RoyalNICUFront34`, `RoyalUCSFFront34`) | Dynamic −38° 3/4 stance reads unmistakably as an automotive hero in < 0.5 s. |
| **Fleet Comparison Tables & RFP Spec Sheets** | `SideProfile` (all 4 Type III boxes share identical `1100×520` framing!) | True orthographic broadside lets hospital partners compare chassis length and livery side-by-side with zero perspective distortion. |
| **Clinical Capability Spreads & Shift Check One-Pagers** | `Rear34DoorsOpen` + `CabinTopDown` + `07-Equipment-Badges/` | Shows real Ferno POWER X1 cots, Zoll X Series monitors, isolettes, and ventilators inside the bay rather than generic stock icons. |
| **Hospital Partner Pitches (UCSF Benioff / NICU)** | `05-UCSF-Peds-CCT-Box/` + `03-Type-3-NICU-Stork-Box/` + `BadgeIsolette` + `BadgeVentilator` | Co-branded UCSF blue/white and NICU Stork art demonstrates dedicated clinical investment immediately. |
| **Burning Man, Festival & Stadium Proposals** | `06-Event-Medical-and-Playa/` (`RoyalBRCFront34` + full-purple `RoyalEventMedTentFront34` + purple/white `RoyalEventUTVFront34`) + `BadgeMedBag` + `BadgeRadioDispatch` | Authentic Black Rock City `Unit B-3` + clean full-purple Event Medical field assets communicate *"Care anywhere"* instantly. |
| **Social Posts & Mobile Recruiting Ads (`1080×1350` / `1080×1920`)** | `Front34` centered over Royal Dark Purple `#2F193B` or Obsidian `#0E0F11` + subtle diagonal Event Slash (`8%` opacity) | Bold cel-shaded silhouette pops dramatically in fast-scrolling Instagram/LinkedIn feeds. |

### 2.2 Ground-Contact Shadow Recipes (Figma / Keynote / Canva)
**Never let a vehicle float in mid-air.** Place an elliptical soft shadow centered directly beneath the tires spanning **80% of the vehicle width** and **8–10% of the vehicle height**:

| Slide / Canvas Background | Shadow Fill Color | Opacity | Gaussian Blur | Layer Order |
|---|---|---|---|---|
| **Obsidian Dark (`#0E0F11`)** | `#000000` | `72%` | `28 px` | Directly behind vehicle PNG |
| **Royal Dark Purple (`#2F193B`)** | `#100618` | `76%` | `28 px` | Directly behind vehicle PNG |
| **Crisp White / Light (`#FFFFFF` / `#FAF5FD`)** | `#23232A` | `22%` | `20 px` | Directly behind vehicle PNG |

### 2.3 Six Quick Collateral Rules (Keep the "Royal OS" Feel Cohesive)
1. **Align Multi-Rig Lineups by Tires, Never by Image Center:** When lining up multiple Front 3/4 rigs on one slide, align their **near front-wheel tire contact point** onto one shared horizontal guide (`spec/02` §5).
2. **Keep Equipment Badges Crisp:** Place `256×256` badges at `48–96 px` inside a rounded tile (`14 px` radius) with `8 px` padding. Never distort aspect ratio or add harsh bevels.
3. **Preserve Strict Brand-Color Roles:** Use Royal Purple (`#43205B` / `#572E72` / `#2F193B`) as the backbone everywhere. Reserve `#E8CE44` / `#FFBF00` strictly for Black Rock City / Burning Man Event Medical callouts, and `#1F4E8C` strictly for UCSF Benioff Children’s partnership pieces.
4. **Montserrat Only, Zero Italics:** Set display headlines in `Montserrat Bold/ExtraBold`, eyebrows in `Montserrat SemiBold` uppercase (`+10%` letter-spacing, max 4 words), and stats (`1,390 patients · 15 days`, `2,050 PSI`) with tabular numerals enabled.
5. **Pair Cutouts with Real Numbers:** Follow Royal’s house rule (*"a label, a value, and nothing between them"*) — let the cel-shaded rig and 3–4 crisp telemetry metrics tell the story instead of walls of body copy.
6. **One Collective Edge Lockup Max:** When adding `Powered by Collective Edge`, place it once in the footer separated by a `1 px` hairline (`royal-brand-kit/brands.json`).
