# 06 — Engineering Handoff & Integration Contract

> **Target Teams:** Embedded Automotive HMI (React / Qt WebEngine), iOS (SwiftUI / WidgetKit / ActivityKit), Android (Jetpack Compose), Web Dispatch & Marketing (React / Astro / Mapbox GL).
> **Machine-Readable Contracts:** [`spec/tokens.json`](tokens.json) · [`spec/tokens.css`](tokens.css) · [`spec/hotspots.json`](hotspots.json) · [`scripts/manifest.json`](../scripts/manifest.json)

---

## 1. Asset Delivery Matrix, Formats & Byte Budgets

All master cutouts in `cutouts/` ship as lossless 32-bit un-premultiplied RGBA PNGs. Production web and mobile apps SHOULD generate deterministic WebP/AVIF derivatives during CI/build while preserving PNG as the lossless source of truth and `file://` fallback.

### Delivery Tiers & Byte Budgets

| Asset Class | Master Location & Dimensions | `@1x` Target | `@2x` Target | `@3x` Target | PNG Master Budget | WebP (q88, alpha q95) Budget | AVIF (q76) Budget |
|---|---|---|---|---|---|---|---|
| **Hero Vehicles (Front 3/4, Side, Rear, X-Ray, Cutaway)** | `cutouts/hero/*.png` (`1100 px` max edge) | `550 px` | `1100 px` *(master)* | `1100 px` *(upscale-free at 390pt mobile)* | `600–930 KB` | **`85–145 KB`** | **`55–95 KB`** |
| **GPS Dispatch Map Pins** | `cutouts/map-pins/*_pin.png` (`260 px` wide) | `88 px` | `176 px` | `260 px` *(master)* | `165–180 KB` | **`22–34 KB`** | **`14–22 KB`** |
| **Roster / Widget Thumbnails** | `cutouts/map-pins/*_thumb.png` (`320 px` wide) | `160 px` | `320 px` *(master)* | `320 px` | `80–95 KB` | **`14–22 KB`** | **`9–15 KB`** |
| **Equipment Badges (10 Total)** | `cutouts/badges/Badge*.png` (`256×256`) | `64 px` | `128 px` | `256 px` *(master)* | `43–82 KB` | **`8–16 KB`** | **`6–11 KB`** |

### Preloading & Memory Strategy (60 fps Zero-Flash Guarantee)
1. **In-Cab HMI Boot Preload:** On cabin power-on, preload the assigned unit’s **entire multi-angle set** (Front 3/4, Side, X-Ray, Rear Closed/Open, Top-Down Closed/Cutaway + applicable equipment badges) into decoded GPU textures (`img.decode()` on Web; `UIImage.preparingForDisplay()` on iOS; `ImageBitmap` on Android). Total decoded RGBA VRAM per active unit is `< 14 MB`, ensuring **0 ms decode jank** on Doors/X-Ray/Roof-Off cross-dissolves.
2. **Service-Line Switcher Prefetch:** When hovering or focusing a mode pill (or idle 1.5 s after initial paint), prefetch the other 4 hero `Front34` PNGs (`< 650 KB` total in WebP).
3. **Dispatch Map Sprite Atlas:** Pack all `*_pin.png` assets into a single Mapbox GL sprite sheet (`royal-fleet-pins@2x.png` + `royal-fleet-pins@2x.json`) so 200+ simultaneous Bay Area units render in a single WebGL draw call.

---

## 2. Platform Integration Contracts

### 2.1 Web / React / Automotive WebView (`spec/tokens.css` + `spec/hotspots.json`)

```tsx
// RoyalVehicleStage.tsx — Pixel-Locked X-Ray & Rear Door Cutaway Contract
import hotspotsSpec from '../spec/hotspots.json';

interface PixelLockedStageProps {
  baseSrc: string;          // e.g. "cutouts/hero/RoyalBoxSideProfile.png"
  overlaySrc: string;       // e.g. "cutouts/hero/RoyalBoxMechanicalXRay.png"
  mode: 'crossfade' | 'xray-sweep';
  active: boolean;
  xrayPct?: number;         // 0..100
  isDriving: boolean;       // CAN-bus > 5 mph NHTSA lockout
  viewKey: keyof typeof hotspotsSpec.views;
  onSelectHotspot: (id: string) => void;
}

export function RoyalVehicleStage({
  baseSrc, overlaySrc, mode, active, xrayPct = 0, isDriving, viewKey, onSelectHotspot
}: PixelLockedStageProps) {
  const view = hotspotsSpec.views[viewKey];
  const locked = isDriving && view.driveLockout;
  const pct = locked ? 0 : (mode === 'xray-sweep' ? xrayPct : (active ? 100 : 0));

  return (
    <div className="royal-stage-frame" style={{ position: 'relative', display: 'grid', placeItems: 'center' }}>
      <img src={baseSrc} alt={view.title} style={{ gridArea: '1 / 1', width: '100%', height: 'auto' }} />
      <img
        src={overlaySrc}
        alt={`${view.title} cutaway`}
        style={{
          gridArea: '1 / 1',
          width: '100%',
          height: 'auto',
          opacity: mode === 'crossfade' ? (active && !locked ? 1 : 0) : 1,
          clipPath: mode === 'xray-sweep' ? `inset(0 ${100 - pct}% 0 0)` : undefined,
          transition: mode === 'crossfade'
            ? 'opacity var(--dur-doors) var(--ease-sharp)'
            : 'none'
        }}
      />
      {!locked && pct > 10 && view.hotspots.map(hs => (
        <button
          key={hs.id}
          type="button"
          aria-label={`${hs.title}: ${hs.telemetryValue} ${hs.telemetryUnit}`}
          onClick={() => onSelectHotspot(hs.id)}
          style={{
            position: 'absolute',
            left: `${hs.x}%`,
            top: `${hs.y}%`,
            transform: 'translate(-50%, -50%)',
            minWidth: '48px',
            minHeight: '48px', // Expand hit area around 28px visual ring
            opacity: mode === 'xray-sweep' && hs.x > pct ? 0.15 : 1
          }}
        >
          {hs.index}
        </button>
      ))}
    </div>
  );
}
```

### 2.2 iOS SwiftUI (`tokens.json` → `RoyalTokens` + Pixel-Locked Cutaway)

```swift
import SwiftUI

enum RoyalTheme: String { case obsidian, daylight, nightShift, royal }

struct RoyalTokens {
    let canvas: Color
    let surface1: Color
    let textPrimary: Color
    let accentPrimary: Color
    let statusCode3: Color
    let statusO2: Color
    let statusReady: Color
    let statusShore: Color

    static let obsidian = RoyalTokens(
        canvas: Color(hex: 0x0E0F11),
        surface1: Color(hex: 0x15171C),
        textPrimary: Color(hex: 0xF7F8FA),
        accentPrimary: Color(hex: 0xA782CA),
        statusCode3: Color(hex: 0xE55353),
        statusO2: Color(hex: 0x38BDF8),
        statusReady: Color(hex: 0x56B580),
        statusShore: Color(hex: 0x818CF8)
    )

    static let rigStanceSpring = Animation.interpolatingSpring(stiffness: 220, damping: 26)
    static let sheetSnapSpring = Animation.interpolatingSpring(stiffness: 320, damping: 32)
}

struct RoyalCabinCutawayView: View {
    @Binding var roofOff: Bool
    let hotspots: [RoyalHotspot] // Decoded from spec/hotspots.json
    var onSelect: (RoyalHotspot) -> Void

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Image("RoyalBoxCabinTopDown").resizable().scaledToFit()
                Image("RoyalBoxTopDown").resizable().scaledToFit()
                    .opacity(roofOff ? 0 : 1)
                    .animation(.timingCurve(0.4, 0, 0.2, 1, duration: 0.38), value: roofOff)

                if roofOff {
                    ForEach(hotspots) { hs in
                        Button(action: { onSelect(hs) }) {
                            Text("\(hs.index)")
                                .font(.custom("Montserrat-Bold", size: 12))
                                .frame(width: 28, height: 28)
                                .background(Color(hex: 0x572E72))
                                .foregroundColor(.white)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 2))
                                .frame(minWidth: 48, minHeight: 48) // 48pt hit area
                        }
                        .position(x: geo.size.width * hs.x / 100, y: geo.size.height * hs.y / 100)
                        .accessibilityLabel("\(hs.title), \(hs.telemetryValue) \(hs.telemetryUnit)")
                    }
                }
            }
        }
        .aspectRatio(565.0 / 1100.0, contentMode: .fit)
    }
}
```

### 2.3 Android Jetpack Compose (`CompositionLocal` Theme & X-Ray Reveal)

```kotlin
val LocalRoyalTokens = staticCompositionLocalOf { RoyalObsidianTokens }

@Composable
fun RoyalXRayStage(
    xrayFraction: Float, // 0f..1f
    isDriving: Boolean,
    modifier: Modifier = Modifier
) {
    val effectiveFraction = if (isDriving) 0f else xrayFraction.coerceIn(0f, 1f)
    Box(modifier = modifier.aspectRatio(1100f / 520f)) {
        Image(
            painter = painterResource(R.drawable.royal_box_side_profile),
            contentDescription = "Type III Old Box (Legacy) side profile",
            modifier = Modifier.fillMaxSize()
        )
        Image(
            painter = painterResource(R.drawable.royal_box_mechanical_xray),
            contentDescription = "Mechanical and bay X-ray cutaway",
            modifier = Modifier
                .fillMaxSize()
                .drawWithContent {
                    clipRect(right = size.width * effectiveFraction) {
                        this@drawWithContent.drawContent()
                    }
                }
        )
    }
}
```

### 2.4 Mapbox GL / Apple MapKit Rotating Dispatch Pins

```ts
// Mapbox GL layer contract for RoyalBoxTopDown_pin.png & RoyalVanTopDown_pin.png
map.addLayer({
  id: 'royal-fleet-units',
  type: 'symbol',
  source: 'royal-avl-feed',
  filter: ['!', ['has', 'point_count']], // Non-clustered + elevated Code-3 units
  layout: {
    'icon-image': [
      'match', ['get', 'chassis'],
      'type2-van', 'royal-van-pin',
      'brc-ambulance', 'royal-brc-pin',
      'event-utv', 'royal-utv-pin',
      'royal-box-pin'
    ],
    'icon-size': ['interpolate', ['linear'], ['zoom'], 10, 0.14, 14, 0.24, 17, 0.34],
    'icon-rotate': ['get', 'headingDeg'], // 0 deg = North, matches vertical top-down masters
    'icon-rotation-alignment': 'map',
    'icon-allow-overlap': true,
    'icon-ignore-placement': true
  }
});
```

---

## 3. Normalized Hotspot Schema (`spec/hotspots.json`)

Every interactive cutaway view in [`spec/hotspots.json`](hotspots.json) obeys this strict JSON schema:
- **`coordinateSpace`**: `"normalized-percent-0-to-100"` relative to the image’s full pixel-locked canvas (`origin: "top-left"`).
- **`groundPlaneBaselines`**: Per-rig `bottomContactPx`, `tireContactX`, `bottomContactPct`, `stageTranslateYPx`, `stageScale`, and `shadowWidthPct` across all **7 Front 3/4 heroes** (`bls`, `als`, `cct`, `nicu`, `ucsf`, `event`, `brc`) so every rig sits flush on one floor plane.
- **`views.<viewKey>`** (**11 interactive views**: `cabin-top-down`, `mechanical-xray`, `box-rear-doors`, `van-rear-doors`, `van-cabin-top-down`, `van-mechanical-xray`, `cct-cabin-top-down`, `nicu-cabin-top-down`, `ucsf-cabin-top-down`, `brc-cabin-top-down`, `brc-rear-doors`):
  - `baseAsset` & `pairedAsset`: Verified relative paths under `cutouts/hero/`.
  - `dimensions`: Exact `{ width, height }` matching the extracted PNGs.
  - `driveLockout`: Boolean enforcing NHTSA moving-vehicle lockouts (`true` for `cabin-top-down` and `mechanical-xray`).
  - `hotspots[]`: `{ id, index, x, y, category, title, subtitle, status, telemetryValue, telemetryUnit, badgeAsset, inspectionChecklist }`.

> **Offline `file://` Resilience Rule:** Standalone HTML prototypes (`prototypes/*.html`, `showcase.html`) MUST fetch `../spec/hotspots.json` when served over HTTP AND include a synchronized inline JS fallback object so opening any HTML file directly via `file://` produces zero CORS errors or broken hotspots.

---

## 4. WCAG AA/AAA & EMS Night-Vision Accessibility Checklist

| Audit Area | Requirement | Verification Method |
|---|---|---|
| **Contrast — Obsidian & Royal** | Primary text `≥ 15:1` (AAA), secondary `≥ 7:1` (AAA), muted metadata `≥ 4.5:1` (AA) across every surface tier. | Automated contrast check on `tokens.json` pairs (`#F7F8FA/#0E0F11 = 17.8:1`, `#8E909E/#15171C = 5.8:1`). |
| **Contrast — Daylight Crisp** | Primary ink `#23232A` (`15.6:1`), brand accent `#572E72` (`10.3:1`), warning text `#926603` (`4.51:1`). Zero `#8260A2` text on white; zero white text on `#B5821A`. | Automated token linter + visual inspection in direct-sun simulation. |
| **EMS Night-Shift Luminance** | Canvas `#070709`, zero pure `#FFFFFF` text (`#D4CFC7` warm cap), vehicle luminance attenuated via `--rig-filter: brightness(0.76)`, hardware backlight `≤ 15 cd/m²`. | Photometer spot check in dark cabin + CSS token audit. |
| **Color-Blindness Safety (Deuteranopia / Protanopia)** | Every operational status (`Code-3`, `Caution`, `Ready`, `O2`, `Shore`) pairs hue with a **text label AND distinct icon/shape** (never color alone). | Simulated deuteranopia & monochrome visual pass. |
| **Gloved Touch Targets** | `≥ 64×64 px` (`12 px` gap) in-cab moving-vehicle controls; `≥ 48×48 px` on Mobile Companion (expanding invisible hit area around `26–28 px` hotspot dots). | DOM bounding-box assertion script in Playwright/XCTest. |
| **Focus & Keyboard / Rotary Navigation** | Crisp `2 px` solid `--focus-ring` with `2 px` offset on all interactive elements (supports in-cab steering-wheel D-pad & desktop keyboard). | Full Tab/Enter/Arrow walkthrough with zero focus traps. |
| **Motion & Photosensitivity** | Code-3 emergency glow locked at `90 FPM` (`1.5 Hz`, well below `3 Hz` WCAG 2.3.1 flash threshold) and stops completely under `prefers-reduced-motion: reduce`. | Toggle OS Reduced Motion and verify static Code-3 indicator + `0 ms` transitions. |

---

## 5. Definition of Done (Release Sign-Off Table)

| # | Gate | Owner | Acceptance Criterion |
|---|---|---|---|
| 1 | **Zero-Halo Asset Extraction** | `@art-auditor` | All PNGs in `cutouts/` pass 3-surface QA (`#0E0F11`, `#2F193B`, `#FFFFFF`) with zero white fringe, crisp `#181A1E` contours, and accurate Royal branding. |
| 2 | **Pixel-Lock Registration** | `@art-auditor` | Every paired view (`Side/XRay`, `Rear/RearOpen`, `TopDown/CabinTopDown`) shares identical `W×H` dimensions and `0 px` structural chassis drift. |
| 3 | **Token & Schema Parity** | `@rivian-architect` | `spec/tokens.json` (valid W3C DTCG JSON), `spec/tokens.css` (1:1 CSS mirror), and `spec/hotspots.json` (100% valid existing paths, `0–100%` coords). |
| 4 | **Spec Completeness** | `@rivian-architect` | `spec/00`–`spec/07` and `HANDOFF.md` contain zero TBDs/placeholders and match `royal-brand-kit v2.0` + `manifest.json` 100%. |
| 5 | **Live Prototype Verification** | `@hmi-builder` + `@verifier` | `prototypes/incab-hmi.html`, `prototypes/mobile-app.html`, and `showcase.html` render with 0 console errors, 0 broken `<img>` tags (`naturalWidth > 0`), 0 horizontal overflow, and verified Drive lockouts across HTTP and `file://`. |
| 6 | **Team Kit Distribution** | `@art-auditor` + `@verifier` | `dist/Royal-Fleet-Design-Kit/` (and Desktop mirror) packages folders `01`–`09`, `HANDOFF.md`, `spec/`, `prototypes/`, and `showcase.html` with working relative paths. |
