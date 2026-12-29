# 05 — Motion & Interaction Choreography Specification

> **Engineering Goal:** Deliver Rivian Gen-2’s signature tactile, physically grounded vehicle feel at a locked **60 fps** (16.67 ms frame budget) on embedded in-cab ARM displays, iOS/Android handsets, and desktop browsers—using GPU-composited properties only (`transform`, `opacity`, `clip-path`).
> **Token Source:** [`spec/tokens.json`](tokens.json) (`motion.*`) & [`spec/tokens.css`](tokens.css) (`--dur-*`, `--ease-*`).

---

## 1. Motion Philosophy: Weighted Automotive Precision

An ambulance HMI is not a playful consumer toy; it is a high-trust clinical & automotive instrument. Every animation obeys three rules:
1. **Mass & Grounding:** Vehicle assets carry perceived chassis mass (`mass: 1.15`, zero bouncy overshoot) while UI buttons snap crisply (`120 ms`) to confirm gloved touches immediately.
2. **Spatial Truth (Pixel-Lock):** Paired vehicle cutaways (`Doors Open/Closed`, `Solid/X-Ray`, `Roof-On/Roof-Off`) NEVER scale, bounce, or slide out of alignment—the ambulance stays bolted to its exact pixel coordinates while the cutaway layer dissolves or sweeps cleanly across it.
3. **Zero Blocking Animations:** Rapid taps (e.g., cycling `BLS → ALS → CCT` or toggling `Doors` twice) immediately interrupt and retarget the active animation without queueing lag.

---

## 2. Canonical Timing, Easing & Spring Library

### Cubic-Bezier Curves (CSS / Web / Android)

| Token | CSS Variable | Bezier Values | Role |
|---|---|---|---|
| `standard` | `--ease-standard` | `cubic-bezier(0.2, 0.0, 0.0, 1.0)` | General UI transitions, theme swaps, tab indicators, color fades (`royal-brand-kit` canonical curve). |
| `decelerate` | `--ease-decelerate` | `cubic-bezier(0.22, 1.0, 0.36, 1.0)` | Rivian vehicle stage arrivals, horizon parallax, drawer slides—fast start with silky high-mass settle. |
| `sharp` | `--ease-sharp` | `cubic-bezier(0.4, 0.0, 0.2, 1.0)` | X-Ray clip-path sweep, rear door cross-dissolve, roof cutaway toggle. |
| `linear` | `--ease-linear` | `linear` | Continuous 1 Hz GPS map-pin heading interpolation and scrubbable X-Ray slider drag. |

### Spring Physics Constants (SwiftUI `InterpolatingSpring` / Compose `spring()` / Framer Motion)

| Spring Token | `stiffness` | `damping` | `mass` | Damping Ratio ($\zeta$) | Intended Interaction |
|---|---|---|---|---|---|
| `tactilePress` | `460` | `34` | `0.80` | `0.89` (crisp, zero bounce) | Quick-dock button press (`scale(0.96)`), mobile quick-action pill tap, hotspot selection ring. |
| `rigStance` | `220` | `26` | `1.15` | `0.82` (weighted settle) | Vehicle suspension settle when shifting service-line modes or toggling rear air-ride kneel. |
| `sheetSnap` | `320` | `32` | `1.00` | `0.89` (critically smooth) | Mobile Companion pull-up telemetry sheet snapping between Peek / Half / Full detents. |

---

## 3. Core Interaction Choreographies

### 3.1 Service-Line Mode Transition (`520 ms` Total Budget)
Triggered when switching between `BLS`, `ALS`, `CCT`, `NICU`, `UCSF`, and `EVENT`:

| Phase | Time Window | Target Layer | Exact Transform / Property | Easing |
|---|---|---|---|---|
| **1. Departure** | `0–160 ms` | Outgoing Rig PNG | `opacity: 1 → 0`, `transform: translateX(0 → -18px) translateY(0 → 3px) scale(1 → 0.98)` | `--ease-sharp` |
| **2. Atmosphere Shift** | `0–520 ms` | Sky Backdrop & Rim Glow | Crossfade radial gradient & `--mode-accent` custom property | `--ease-decelerate` |
| **3. Topographic Parallax** | `0–520 ms` | Bay Area Ridge SVG | Back ridge `translateX(delta × 0.5)`, Front ridge `translateX(delta × 1.0)` (distinct per mode: `0px`, `-18px`, `-34px`, `-50px`, `-66px`, `-82px`) | `--ease-decelerate` |
| **4. Arrival & Stance Settle** | `160–520 ms` | Incoming Rig PNG + Ground Shadow | Rig enters from `translateX(+22px) translateY(-4px) scale(0.985)` → `translateX(0) translateY(stageTranslateYPx) scale(1.0)`; Ground Shadow scales width (`78%–84%`) smoothly in sync | `rigStance` spring / `--ease-decelerate` |
| **5. Clinical HUD Refresh** | `140–360 ms` | Zone D Spec Tiles & Badges | `opacity: 0 → 1`, `translateY(6px → 0)` (stagger `24 ms` per equipment badge, capped at `4` items) | `--ease-standard` |

### 3.2 Pixel-Locked Rear Patient Doors (`320 ms` — `--dur-doors`)
- **DOM / Layer Structure:** Base `<img>` (`RoyalBoxRear34.png` or `RoyalVanRear34.png`) and Overlay `<img>` (`*DoorsOpen.png`) stacked in identical `grid-area: 1 / 1` container with `object-fit: contain`.
- **Transition:** Overlay transitions `opacity: 0 ↔ 1` over **`320 ms`** with `--ease-sharp`. Base remains at `opacity: 1` underneath so semi-transparent transition frames never reveal background bleed through the chassis!
- **Hotspot Reveal:** Rear-door hotspots fade in (`opacity: 0 → 1`, `scale(0.85 → 1)`) starting at `180 ms` (`140 ms` duration) once doors are optically open.

### 3.3 Mechanical & Electrical X-Ray Cutaway (`420 ms` Toggle / `0 ms` Scrub — `--dur-xray`)
- **Layer Structure:** Base `RoyalBoxSideProfile.png` (`opacity: 1`), Overlay `RoyalBoxMechanicalXRay.png` clipped via `clip-path: inset(0 calc(100% - var(--xray-pct, 0%)) 0 0)`, plus a `2 px` vertical luminous scan divider line (`#A782CA` with `0 0 14px rgba(167,130,202,0.75)`) anchored at `left: var(--xray-pct)`.
- **1-Tap Toggle Mode:** Animates `--xray-pct` from `0% → 100%` (or `100% → 0%`) over **`420 ms`** using `--ease-sharp`. The scan line glows during the sweep and fades out cleanly (`120 ms`) at `0%` and `100%`.
- **Interactive Scrubber Mode:** Dragging the X-Ray slider updates `--xray-pct` directly on `input` with **`0 ms` transition** so the reveal tracks the user’s gloved finger at 60 fps. Hotspots whose normalized `x` coordinate is `<= xrayPct` become active (`opacity: 1`, pointer-events enabled); hotspots to the right of the scan line dim to `opacity: 0.15`.

### 3.4 Roof-Off Patient Bay Cutaway (`380 ms` — `--dur-cutaway`)
- **Layer Structure:** Base `RoyalBoxCabinTopDown.png` (`opacity: 1`), Overlay `RoyalBoxTopDown.png` (Roof-On) toggled `opacity: 1 → 0` over **`380 ms`** (`--ease-sharp`).
- **Hotspot Stagger:** When Roof lifts (`opacity → 0`), the 7 numbered hotspots from `spec/hotspots.json` reveal sequentially from Cab to Rear (`index 1..7`, `25 ms` stagger, `160 ms` scale/opacity pop). Selecting a hotspot pulses a crisp `2 px` white ring + `--status-*` halo (`120 ms` `tactilePress`) and crossfades the inspection card in Zone D (`180 ms`).

### 3.5 Code-3 Emergency Lightbar Flash Cadence (`667 ms` Cycle — 90 FPM SAE Class 1)
Grounded in **SAE J845 / J595 Class 1** (`60–120 FPM` certified legal window, safe below photosensitive seizure thresholds):
- **Frequency:** **`1.5 Hz` = `90 FPM` (`667 ms` full cycle)**.
- **Alternating Dual-Phase Visual Rhythm:**
  - `0%–45%` (`0–300 ms`): Driver-side Crimson lobe (`#E55353`) peaks at `opacity: 0.85` (capped at `0.45` in Night-Shift mode) while passenger-side Amber/White lobe (`#F07328`) rests at `0.10`.
  - `45%–50%` (`300–333 ms`): Sharp crossover (`33 ms`).
  - `50%–95%` (`333–633 ms`): Passenger-side Amber/Crimson lobe peaks while driver-side rests.
  - `95%–100%` (`633–667 ms`): Crossover back to driver-side.
- **UI Safety Rule:** Never flash text or full-screen backgrounds! Only the rooftop cel-lightbar glow overlay and a small `10 px` status beacon dot inside the Code-3 banner animate at 90 FPM; the Code-3 takeover banner itself remains **rock-steady solid** for immediate `< 0.5 s` readability.

### 3.6 Live Dispatch Map Pin Heading Interpolation
- GPS AVL feeds arrive at `1 Hz` (`1000 ms` intervals).
- Compute shortest angular delta: `delta = ((nextDeg - prevDeg + 540) % 360) - 180`.
- Interpolate `rotate(currentDeg + delta)` over **`300 ms linear`** (`--ease-linear`) and translate `(lat, lng)` smoothly over `950 ms linear` so ambulances glide seamlessly along Bay Area corridors without snapping or spinning 350° across North.

---

## 4. `prefers-reduced-motion` & In-Motion Accessibility Fallbacks

When OS/HMI `prefers-reduced-motion: reduce` is enabled (or when a driver selects "Static Cabin Mode"):
- All translation, parallax, suspension bounce, and staggered reveals collapse to **`0 ms`** (`--dur-*: 0ms` in `spec/tokens.css`).
- Pixel-locked state pairs (`Doors`, `X-Ray`, `Roof-Off`) switch cleanly via an instant swap or subtle `120 ms` opacity crossfade with **zero spatial movement**.
- **Code-3 Lightbar Fallback:** The 90 FPM alternating flash stops and replaces with a **static dual-color Crimson/Amber roof glow** + solid `CODE-3 ACTIVE` badge so emergency state remains 100% unmistakable without flashing stimuli.
