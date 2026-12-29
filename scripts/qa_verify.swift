import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

// Royal Ambulance Fleet Art — Automated Programmatic QA Verifier
// Checks dimensions, file size, RGBA alpha coverage, tight bboxes, edge/halo purity,
// floating speckles, ground-plane wheel baselines across the 5 Front-3/4 heroes,
// and pixel-lock registration across all 4 paired assets.

struct Img {
    let width: Int
    let height: Int
    let bytes: [UInt8] // un-premultiplied RGBA
}

func loadImg(_ path: String) -> Img? {
    let url = URL(fileURLWithPath: path)
    guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
          let cg = CGImageSourceCreateImageAtIndex(src, 0, nil) else {
        fputs("ERROR: Failed to load \(path)\n", stderr)
        return nil
    }
    let w = cg.width
    let h = cg.height
    var data = [UInt8](repeating: 0, count: w * h * 4)
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: &data, width: w, height: h,
        bitsPerComponent: 8, bytesPerRow: w * 4, space: cs,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return nil }
    ctx.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
    for i in stride(from: 0, to: data.count, by: 4) {
        let a = Int(data[i + 3])
        if a > 0 && a < 255 {
            data[i] = UInt8(min(255, Int(data[i]) * 255 / a))
            data[i + 1] = UInt8(min(255, Int(data[i + 1]) * 255 / a))
            data[i + 2] = UInt8(min(255, Int(data[i + 2]) * 255 / a))
        }
    }
    return Img(width: w, height: h, bytes: data)
}

func savePNG(_ width: Int, _ height: Int, _ rgba: [UInt8], to path: String) {
    var premul = rgba
    for i in stride(from: 0, to: premul.count, by: 4) {
        let a = Int(premul[i + 3])
        if a < 255 {
            premul[i] = UInt8(Int(premul[i]) * a / 255)
            premul[i + 1] = UInt8(Int(premul[i + 1]) * a / 255)
            premul[i + 2] = UInt8(Int(premul[i + 2]) * a / 255)
        }
    }
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let provider = CGDataProvider(data: Data(premul) as CFData),
          let cg = CGImage(
            width: width, height: height, bitsPerComponent: 8, bitsPerPixel: 32,
            bytesPerRow: width * 4, space: cs,
            bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
            provider: provider, decode: nil, shouldInterpolate: true, intent: .defaultIntent
          ),
          let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: path) as CFURL, UTType.png.identifier as CFString, 1, nil)
    else { return }
    CGImageDestinationAddImage(dest, cg, nil)
    CGImageDestinationFinalize(dest)
}

func padR(_ s: String, _ n: Int) -> String {
    s.count >= n ? s : s + String(repeating: " ", count: n - s.count)
}
func padL(_ s: String, _ n: Int) -> String {
    s.count >= n ? s : String(repeating: " ", count: n - s.count) + s
}
func f1(_ v: Double) -> String { String(format: "%.1f", v) }
func f2(_ v: Double) -> String { String(format: "%.2f", v) }
func f3(_ v: Double) -> String { String(format: "%.3f", v) }
func f4(_ v: Double) -> String { String(format: "%.4f", v) }

func fileSize(_ path: String) -> Int {
    ((try? FileManager.default.attributesOfItem(atPath: path)[.size]) as? Int) ?? 0
}

struct AssetMetrics {
    let name: String
    let category: String
    let path: String
    let rawPath: String?
    let rawW: Int
    let rawH: Int
    let width: Int
    let height: Int
    let bytes: Int
    let opaquePct: Double
    let semiPct: Double
    let transPct: Double
    let minX: Int
    let minY: Int
    let maxX: Int
    let maxY: Int
    let borderCount: Int
    let brightFringeCount: Int      // semi-transparent or edge pixels with lum > 180 & sat <= 25
    let severeFringeCount: Int      // edge pixels with lum > 210 & sat <= 20 & a >= 40
    let maxHaloDeltaOnObsidian: Double
    let floatingIslands: Int        // disconnected opaque components < 30 px
    let floatingPixels: Int
}

func analyzeAsset(name: String, category: String, path: String, rawPath: String?) -> AssetMetrics? {
    guard let img = loadImg(path) else { return nil }
    var rawW = 0, rawH = 0
    if let rp = rawPath, let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: rp) as CFURL, nil),
       let props = CGImageSourceCopyPropertiesAtIndex(src, 0, nil) as? [CFString: Any] {
        rawW = (props[kCGImagePropertyPixelWidth] as? Int) ?? 0
        rawH = (props[kCGImagePropertyPixelHeight] as? Int) ?? 0
    }
    let w = img.width, h = img.height, total = w * h
    var opaque = 0, semi = 0, trans = 0
    var minX = w, maxX = -1, minY = h, maxY = -1
    var borderCount = 0
    var brightFringe = 0
    var severeFringe = 0
    var maxHaloDelta = 0.0

    for y in 0..<h {
        for x in 0..<w {
            let idx = y * w + x
            let o = idx * 4
            let a = Int(img.bytes[o + 3])
            if a == 0 {
                trans += 1
                continue
            } else if a >= 248 {
                opaque += 1
            } else {
                semi += 1
            }
            if a > 8 {
                if x < minX { minX = x }
                if x > maxX { maxX = x }
                if y < minY { minY = y }
                if y > maxY { maxY = y }
            }

            // Check if border pixel (adjacent to a == 0 or semi-transparent with a < 240)
            var adjZero = false
            if x > 0 && img.bytes[(idx - 1) * 4 + 3] == 0 { adjZero = true }
            else if x + 1 < w && img.bytes[(idx + 1) * 4 + 3] == 0 { adjZero = true }
            else if y > 0 && img.bytes[(idx - w) * 4 + 3] == 0 { adjZero = true }
            else if y + 1 < h && img.bytes[(idx + w) * 4 + 3] == 0 { adjZero = true }

            if adjZero || (a > 0 && a < 240) {
                borderCount += 1
                let r = Double(img.bytes[o])
                let g = Double(img.bytes[o + 1])
                let b = Double(img.bytes[o + 2])
                let lum = 0.299 * r + 0.587 * g + 0.114 * b
                let sat = max(r, max(g, b)) - min(r, min(g, b))
                if lum > 180 && sat <= 25 && a >= 20 {
                    brightFringe += 1
                }
                if lum > 210 && sat <= 20 && a >= 40 {
                    severeFringe += 1
                }
                // Composite over Obsidian #0E0F11 (14,15,17)
                let af = Double(a) / 255.0
                let cr = r * af + 14.0 * (1.0 - af)
                let cg = g * af + 15.0 * (1.0 - af)
                let cb = b * af + 17.0 * (1.0 - af)
                let cLum = 0.299 * cr + 0.587 * cg + 0.114 * cb
                if sat <= 22 && a < 240 && cLum > maxHaloDelta {
                    maxHaloDelta = cLum
                }
            }
        }
    }

    // Connected components for floating speckles (pixels with a > 16)
    var visited = [Bool](repeating: false, count: total)
    var compSizes = [Int]()
    var queue = [Int]()
    for i in 0..<total {
        if visited[i] || img.bytes[i * 4 + 3] <= 16 { continue }
        visited[i] = true
        queue.removeAll(keepingCapacity: true)
        queue.append(i)
        var head = 0
        while head < queue.count {
            let cur = queue[head]
            head += 1
            let cx = cur % w, cy = cur / w
            let ns = [
                cx > 0 ? cur - 1 : -1,
                cx + 1 < w ? cur + 1 : -1,
                cy > 0 ? cur - w : -1,
                cy + 1 < h ? cur + w : -1,
            ]
            for n in ns where n >= 0 && !visited[n] && img.bytes[n * 4 + 3] > 16 {
                visited[n] = true
                queue.append(n)
            }
        }
        compSizes.append(queue.count)
    }
    compSizes.sort(by: >)
    var floatingIslands = 0
    var floatingPixels = 0
    if compSizes.count > 1 {
        for s in compSizes.dropFirst() where s < 100 {
            floatingIslands += 1
            floatingPixels += s
        }
    }

    return AssetMetrics(
        name: name, category: category, path: path, rawPath: rawPath,
        rawW: rawW, rawH: rawH, width: w, height: h, bytes: fileSize(path),
        opaquePct: Double(opaque) * 100.0 / Double(total),
        semiPct: Double(semi) * 100.0 / Double(total),
        transPct: Double(trans) * 100.0 / Double(total),
        minX: minX, minY: minY, maxX: maxX, maxY: maxY,
        borderCount: borderCount,
        brightFringeCount: brightFringe,
        severeFringeCount: severeFringe,
        maxHaloDeltaOnObsidian: maxHaloDelta,
        floatingIslands: floatingIslands,
        floatingPixels: floatingPixels
    )
}

func checkPairRegistration(nameA: String, pathA: String, nameB: String, pathB: String, regionDesc: String, xRange: ClosedRange<Double>, yRange: ClosedRange<Double>, diffOutPath: String?) {
    guard let a = loadImg(pathA), let b = loadImg(pathB) else { return }
    print("\n--- PAIR: \(nameA) <-> \(nameB) ---")
    print("  Canvas A: \(a.width)x\(a.height) | Canvas B: \(b.width)x\(b.height) | SameSize: \(a.width == b.width && a.height == b.height)")
    guard a.width == b.width && a.height == b.height else {
        print("  FAIL: Canvas dimensions differ!")
        return
    }
    let w = a.width, h = a.height

    // Full silhouette IoU
    var inter = 0, unionCnt = 0
    for i in 0..<(w * h) {
        let oa = a.bytes[i * 4 + 3] > 128
        let ob = b.bytes[i * 4 + 3] > 128
        if oa && ob { inter += 1 }
        if oa || ob { unionCnt += 1 }
    }
    let fullIoU = unionCnt > 0 ? Double(inter) / Double(unionCnt) : 0.0

    // Unchanged structural region metrics + shift search (-8..+8 px)
    let x0 = max(8, Int(Double(w) * xRange.lowerBound))
    let x1 = min(w - 9, Int(Double(w) * xRange.upperBound))
    let y0 = max(8, Int(Double(h) * yRange.lowerBound))
    let y1 = min(h - 9, Int(Double(h) * yRange.upperBound))

    func evalShift(dx: Int, dy: Int) -> (mae: Double, alphaIoU: Double, exactMatchPct: Double) {
        var diffSum = 0.0
        var count = 0
        var rInter = 0, rUnion = 0
        var closeMatch = 0
        for y in y0...y1 {
            for x in x0...x1 {
                let ia = (y * w + x) * 4
                let ib = ((y + dy) * w + (x + dx)) * 4
                let aa = a.bytes[ia + 3] > 128
                let ab = b.bytes[ib + 3] > 128
                if aa && ab { rInter += 1 }
                if aa || ab { rUnion += 1 }
                if aa || ab {
                    let dr = abs(Int(a.bytes[ia]) - Int(b.bytes[ib]))
                    let dg = abs(Int(a.bytes[ia + 1]) - Int(b.bytes[ib + 1]))
                    let db = abs(Int(a.bytes[ia + 2]) - Int(b.bytes[ib + 2]))
                    let da = abs(Int(a.bytes[ia + 3]) - Int(b.bytes[ib + 3]))
                    let d = Double(dr + dg + db + da) / 4.0
                    diffSum += d
                    count += 1
                    if d < 12.0 { closeMatch += 1 }
                }
            }
        }
        let mae = count > 0 ? diffSum / Double(count) : 999.0
        let iou = rUnion > 0 ? Double(rInter) / Double(rUnion) : 0.0
        let pct = count > 0 ? Double(closeMatch) * 100.0 / Double(count) : 0.0
        return (mae, iou, pct)
    }

    let zero = evalShift(dx: 0, dy: 0)
    var bestDx = 0, bestDy = 0, bestMAE = zero.mae, bestIoU = zero.alphaIoU
    for dy in -8...8 {
        for dx in -8...8 {
            let r = evalShift(dx: dx, dy: dy)
            if r.mae < bestMAE {
                bestMAE = r.mae
                bestDx = dx
                bestDy = dy
                bestIoU = r.alphaIoU
            }
        }
    }

    print("  Full Silhouette IoU: \(f4(fullIoU))")
    print("  Unchanged Region (\(regionDesc)): @dx=0,dy=0 -> AlphaIoU=\(f4(zero.alphaIoU)), MAE=\(f2(zero.mae))/255, PixelMatch(<12)=\(f1(zero.exactMatchPct))%")
    print("  Best Shift Search (-8..+8): best=(dx=\(bestDx), dy=\(bestDy)) -> AlphaIoU=\(f4(bestIoU)), MAE=\(f2(bestMAE))/255")

    // Save visual 50/50 blend + red/cyan silhouette diff if requested
    if let outP = diffOutPath {
        var out = [UInt8](repeating: 0, count: w * h * 4)
        for i in 0..<(w * h) {
            let o = i * 4
            let aa = Int(a.bytes[o + 3])
            let ab = Int(b.bytes[o + 3])
            if aa == 0 && ab == 0 {
                out[o] = 14; out[o + 1] = 15; out[o + 2] = 17; out[o + 3] = 255
            } else {
                let dr = abs(Int(a.bytes[o]) - Int(b.bytes[o]))
                let dg = abs(Int(a.bytes[o + 1]) - Int(b.bytes[o + 1]))
                let db = abs(Int(a.bytes[o + 2]) - Int(b.bytes[o + 2]))
                let da = abs(aa - ab)
                let diff = min(255, (dr + dg + db + da) / 2)
                // Grayscale average of A/B with bright magenta for differences
                let avgR = (Int(a.bytes[o]) * aa + Int(b.bytes[o]) * ab) / max(1, aa + ab)
                let avgG = (Int(a.bytes[o + 1]) * aa + Int(b.bytes[o + 1]) * ab) / max(1, aa + ab)
                let avgB = (Int(a.bytes[o + 2]) * aa + Int(b.bytes[o + 2]) * ab) / max(1, aa + ab)
                let gray = (avgR * 3 + avgG * 6 + avgB) / 10
                if diff > 24 {
                    out[o] = UInt8(min(255, gray / 2 + diff))
                    out[o + 1] = UInt8(gray / 3)
                    out[o + 2] = UInt8(min(255, gray / 2 + diff))
                    out[o + 3] = 255
                } else {
                    out[o] = UInt8(gray)
                    out[o + 1] = UInt8(gray)
                    out[o + 2] = UInt8(gray)
                    out[o + 3] = 255
                }
            }
        }
        savePNG(w, h, out, to: outP)
    }
}

func analyzeHeroGroundPlane(name: String, path: String) {
    guard let img = loadImg(path) else { return }
    let w = img.width, h = img.height
    // Find lowest opaque pixel in 3 horizontal zones:
    // Left zone (far front wheel): 5%..30% of width
    // Mid zone (near front wheel): 30%..60% of width
    // Right zone (near rear wheel): 65%..95% of width
    func lowestInZone(_ xStartPct: Double, _ xEndPct: Double) -> (x: Int, y: Int) {
        let x0 = Int(Double(w) * xStartPct)
        let x1 = Int(Double(w) * xEndPct)
        var bestY = -1, bestXSum = 0, bestCount = 0
        for y in (0..<h).reversed() {
            var found = false
            for x in x0..<x1 {
                if img.bytes[(y * w + x) * 4 + 3] > 128 {
                    if bestY == -1 { bestY = y }
                    if y >= bestY - 2 {
                        bestXSum += x
                        bestCount += 1
                        found = true
                    }
                }
            }
            if bestY != -1 && y < bestY - 2 && !found { break }
        }
        return (bestCount > 0 ? bestXSum / bestCount : 0, bestY)
    }

    var minY = h, maxY = -1, minX = w, maxX = -1
    for y in 0..<h {
        for x in 0..<w {
            if img.bytes[(y * w + x) * 4 + 3] > 128 {
                if y < minY { minY = y }
                if y > maxY { maxY = y }
                if x < minX { minX = x }
                if x > maxX { maxX = x }
            }
        }
    }

    let farWheel = lowestInZone(0.05, 0.28)
    let frontWheel = lowestInZone(0.30, 0.60)
    let rearWheel = lowestInZone(0.68, 0.95)
    let bodyW = maxX - minX + 1
    let bodyH = maxY - minY + 1
    let padTop = minY
    let padBot = h - 1 - maxY
    let padLeft = minX
    let padRight = w - 1 - maxX

    let wheelSlopeDeg = atan2(Double(rearWheel.y - frontWheel.y), Double(rearWheel.x - frontWheel.x)) * 180.0 / .pi

    print("\(padR(name, 20)) | \(padL("\(w)", 4))x\(padR("\(h)", 4)) (AR \(f3(Double(w)/Double(h)))) | BBox \(padL("\(bodyW)", 4))x\(padR("\(bodyH)", 4)) (pad L:\(padLeft) R:\(padRight) T:\(padTop) B:\(padBot)) | FarWhl(\(farWheel.x),\(farWheel.y) [\(f2(Double(farWheel.y)*100.0/Double(h)))%]) FrontWhl(\(frontWheel.x),\(frontWheel.y) [\(f2(Double(frontWheel.y)*100.0/Double(h)))%]) RearWhl(\(rearWheel.x),\(rearWheel.y) [\(f2(Double(rearWheel.y)*100.0/Double(h)))%]) | Slope \(f2(wheelSlopeDeg))°")
}

// Parse manifest
let args = CommandLine.arguments
let manifestPath = args.count > 1 ? args[1] : "/Users/jacob/collective-edge/royal-fleet-art/scripts/manifest.json"
let diffDir = args.count > 2 ? args[2] : nil

struct SingleJob: Decodable {
    let name: String; let input: String; let output: String
    let mapPinOutput: String?
}
struct PairJob: Decodable {
    let nameA: String; let inputA: String; let outputA: String
    let nameB: String; let inputB: String; let outputB: String
    let mapPinOutputA: String?
}
struct BadgeJob: Decodable {
    let name: String; let input: String; let output: String
}
struct Manifest: Decodable {
    let singles: [SingleJob]; let pairs: [PairJob]; let badges: [BadgeJob]
}

let data = try Data(contentsOf: URL(fileURLWithPath: manifestPath))
let manifest = try JSONDecoder().decode(Manifest.self, from: data)

var allJobs: [(name: String, cat: String, out: String, raw: String?)] = []
for s in manifest.singles {
    allJobs.append((s.name, "hero", s.output, s.input))
    if let p = s.mapPinOutput {
        allJobs.append((URL(fileURLWithPath: p).deletingPathExtension().lastPathComponent, "map-pin", p, s.input))
    }
}
for p in manifest.pairs {
    allJobs.append((p.nameA, "hero-pair", p.outputA, p.inputA))
    allJobs.append((p.nameB, "hero-pair", p.outputB, p.inputB))
    if let pin = p.mapPinOutputA {
        allJobs.append((URL(fileURLWithPath: pin).deletingPathExtension().lastPathComponent, "map-pin", pin, p.inputA))
    }
}
for b in manifest.badges {
    allJobs.append((b.name, "badge", b.output, b.input))
}

print("=== 1. FULL ASSET INVENTORY & HALO / ALPHA QA (\(allJobs.count) files) ===")
print("\(padR("Asset", 28)) | \(padR("Category", 9)) | \(padR("Raw", 10)) | \(padR("Output", 9)) | \(padL("SizeKB", 6)) | \(padL("Opq%", 5)) \(padL("Sem%", 5)) \(padL("Trn%", 5)) | \(padL("Brdr", 6)) \(padL("Frng", 5)) \(padL("Sevr", 5)) \(padL("MaxHL", 5)) | Islands")
print(String(repeating: "-", count: 138))

var totalSevereFringe = 0
var totalFloating = 0

for j in allJobs {
    guard let m = analyzeAsset(name: j.name, category: j.cat, path: j.out, rawPath: j.raw) else { continue }
    totalSevereFringe += m.severeFringeCount
    totalFloating += m.floatingIslands
    let rawStr = m.rawW > 0 ? "\(m.rawW)x\(m.rawH)" : "-"
    let outStr = "\(m.width)x\(m.height)"
    let islStr = m.floatingIslands > 0 ? "\(m.floatingIslands) (\(m.floatingPixels)px)" : "0"
    print("\(padR(m.name, 28)) | \(padR(m.category, 9)) | \(padR(rawStr, 10)) | \(padR(outStr, 9)) | \(padL(f1(Double(m.bytes)/1024.0), 6)) | \(padL(f1(m.opaquePct), 5)) \(padL(f1(m.semiPct), 5)) \(padL(f1(m.transPct), 5)) | \(padL("\(m.borderCount)", 6)) \(padL("\(m.brightFringeCount)", 5)) \(padL("\(m.severeFringeCount)", 5)) \(padL(f1(m.maxHaloDeltaOnObsidian), 5)) | \(islStr)")
}

print("\n=== 2. FRONT-3/4 HERO GROUND-PLANE & SCALE ALIGNMENT ===")
let heroes = [
    ("RoyalBoxFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalBoxFront34.png"),
    ("RoyalCCTBoxFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalCCTBoxFront34.png"),
    ("RoyalVanFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalVanFront34.png"),
    ("RoyalNICUFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalNICUFront34.png"),
    ("RoyalUCSFFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalUCSFFront34.png"),
    ("RoyalBRCFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalBRCFront34.png"),
    ("RoyalEventUTVFront34", "/Users/jacob/collective-edge/royal-fleet-art/cutouts/hero/RoyalEventUTVFront34.png"),
]
for (n, p) in heroes {
    analyzeHeroGroundPlane(name: n, path: p)
}

print("\n=== 3. PIXEL-LOCK REGISTRATION ACROSS ALL MANIFEST PAIRS ===")
for p in manifest.pairs {
    let regionDesc: String
    let xRange: ClosedRange<Double>
    let yRange: ClosedRange<Double>
    if p.nameB.contains("DoorsOpen") {
        let isVan = p.nameA.contains("Van")
        let isBRC = p.nameA.contains("BRC")
        if isBRC {
            regionDesc = "Left side + cab + wheels (x:2%-52%)"
            xRange = 0.02...0.52
        } else {
            regionDesc = isVan ? "Right side + cab + wheels (x:58%-98%)" : "Right side + cab + wheels (x:42%-98%)"
            xRange = isVan ? 0.58...0.98 : 0.42...0.98
        }
        yRange = 0.08...0.95
    } else if p.nameB.contains("CabinTopDown") {
        regionDesc = "Front hood + windshield + mirrors (y:2%-35%)"
        xRange = 0.05...0.95
        yRange = 0.02...0.35
    } else {
        regionDesc = "Full outer contour + cab + wheels"
        xRange = 0.02...0.98
        yRange = 0.02...0.98
    }
    let diffPath = diffDir.map { "\($0)/diff_\(p.nameA)_vs_\(p.nameB).png" }
    checkPairRegistration(nameA: p.nameA, pathA: p.outputA, nameB: p.nameB, pathB: p.outputB, regionDesc: regionDesc, xRange: xRange, yRange: yRange, diffOutPath: diffPath)
}

print("\nSUMMARY: totalSevereFringe=\(totalSevereFringe), totalFloatingIslands=\(totalFloating)")
