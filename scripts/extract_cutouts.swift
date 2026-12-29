import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

// Royal Ambulance Rivian-Grade Cel-Shaded Transparent PNG Extractor
// Strict white-ambulance-safe border BFS flood-fill + 2-ring anti-aliased edge de-fringing
// + tight auto-crop (or union-bbox locked pairing for seamless UI state cross-dissolves).

struct ImageBuffer {
    let width: Int
    let height: Int
    var bytes: [UInt8] // un-premultiplied RGBA
}

func loadRGBA(_ path: String) -> ImageBuffer? {
    let url = URL(fileURLWithPath: path)
    guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
          let cg = CGImageSourceCreateImageAtIndex(src, 0, nil) else {
        fputs("ERROR: Failed to load image: \(path)\n", stderr)
        return nil
    }
    let w = cg.width
    let h = cg.height
    var data = [UInt8](repeating: 0, count: w * h * 4)
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: &data,
        width: w,
        height: h,
        bitsPerComponent: 8,
        bytesPerRow: w * 4,
        space: cs,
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
    return ImageBuffer(width: w, height: h, bytes: data)
}

func makeCGImage(width: Int, height: Int, unpremultipliedRGBA: [UInt8]) -> CGImage? {
    var premul = unpremultipliedRGBA
    for i in stride(from: 0, to: premul.count, by: 4) {
        let a = Int(premul[i + 3])
        if a < 255 {
            premul[i] = UInt8(Int(premul[i]) * a / 255)
            premul[i + 1] = UInt8(Int(premul[i + 1]) * a / 255)
            premul[i + 2] = UInt8(Int(premul[i + 2]) * a / 255)
        }
    }
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let provider = CGDataProvider(data: Data(premul) as CFData) else { return nil }
    return CGImage(
        width: width,
        height: height,
        bitsPerComponent: 8,
        bitsPerPixel: 32,
        bytesPerRow: width * 4,
        space: cs,
        bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
        provider: provider,
        decode: nil,
        shouldInterpolate: true,
        intent: .defaultIntent
    )
}

func savePNG(_ cg: CGImage, to path: String) -> Bool {
    let url = URL(fileURLWithPath: path)
    guard let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) else {
        return false
    }
    CGImageDestinationAddImage(dest, cg, nil)
    return CGImageDestinationFinalize(dest)
}

struct ExtractionResult {
    let cg: CGImage
    let bbox: CGRect // in original image pixel coords
    let width: Int
    let height: Int
}

func extractAlpha(
    inputPath: String,
    thresh: Int = 240,
    satMax: Int = 14,
    clearInteriorWhiteHoles: Bool = false,
    clearHolesMinY: Double = 0.0,
    clearHolesMaxY: Double = 1.0,
    clearHolesExcludeRects: [[Double]] = []
) -> ExtractionResult? {
    guard var img = loadRGBA(inputPath) else { return nil }
    let w = img.width
    let h = img.height
    let total = w * h

    @inline(__always)
    func isWhiteBG(_ idx: Int, t: Int, s: Int) -> Bool {
        let o = idx * 4
        let r = Int(img.bytes[o])
        let g = Int(img.bytes[o + 1])
        let b = Int(img.bytes[o + 2])
        let mx = max(r, max(g, b))
        let mn = min(r, min(g, b))
        return mn >= t && (mx - mn) <= s
    }

    // 1. Exterior border BFS flood-fill (strict white-ambulance-safe threshold)
    var bg = [Bool](repeating: false, count: total)
    var queue = [Int]()
    queue.reserveCapacity(total / 2)

    for x in 0..<w {
        let top = x
        let bot = (h - 1) * w + x
        if isWhiteBG(top, t: thresh, s: satMax) { bg[top] = true; queue.append(top) }
        if isWhiteBG(bot, t: thresh, s: satMax) { bg[bot] = true; queue.append(bot) }
    }
    for y in 1..<(h - 1) {
        let l = y * w
        let r = y * w + (w - 1)
        if isWhiteBG(l, t: thresh, s: satMax) { bg[l] = true; queue.append(l) }
        if isWhiteBG(r, t: thresh, s: satMax) { bg[r] = true; queue.append(r) }
    }

    var head = 0
    while head < queue.count {
        let cur = queue[head]
        head += 1
        let cx = cur % w
        let cy = cur / w
        let neighbors = [
            cx > 0 ? cur - 1 : -1,
            cx + 1 < w ? cur + 1 : -1,
            cy > 0 ? cur - w : -1,
            cy + 1 < h ? cur + w : -1,
        ]
        for n in neighbors where n >= 0 && !bg[n] {
            if isWhiteBG(n, t: thresh, s: satMax) {
                bg[n] = true
                queue.append(n)
            }
        }
    }

    // Optional: For open-frame equipment badges, UTV roll cages, or field tents, clear pure-white enclosed holes
    // while preserving any protected regions (e.g. Isolette acrylic canopy, white livery panels, FIRST AID cross).
    if clearInteriorWhiteHoles {
        let minYpx = Int(Double(h) * clearHolesMinY)
        let maxYpx = Int(Double(h) * clearHolesMaxY)
        func inExcluded(_ x: Int, _ y: Int) -> Bool {
            let nx = Double(x) / Double(w)
            let ny = Double(y) / Double(h)
            for r in clearHolesExcludeRects where r.count == 4 {
                if nx >= r[0] && ny >= r[1] && nx <= r[2] && ny <= r[3] { return true }
            }
            return false
        }
        var visited = [Bool](repeating: false, count: total)
        for idx in 0..<total {
            if bg[idx] || visited[idx] { continue }
            let sy = idx / w
            if sy < minYpx || sy > maxYpx { continue }
            if isWhiteBG(idx, t: 249, s: 5) {
                var comp = [Int]()
                var cQueue = [idx]
                visited[idx] = true
                var cHead = 0
                var touchesExcluded = false
                while cHead < cQueue.count {
                    let cur = cQueue[cHead]
                    cHead += 1
                    comp.append(cur)
                    let cx = cur % w
                    let cy = cur / w
                    if cy < minYpx || cy > maxYpx || inExcluded(cx, cy) {
                        touchesExcluded = true
                    }
                    let neighbors = [
                        cx > 0 ? cur - 1 : -1,
                        cx + 1 < w ? cur + 1 : -1,
                        cy > 0 ? cur - w : -1,
                        cy + 1 < h ? cur + w : -1,
                    ]
                    for n in neighbors where n >= 0 && !bg[n] && !visited[n] {
                        if isWhiteBG(n, t: 245, s: 7) {
                            visited[n] = true
                            cQueue.append(n)
                        }
                    }
                }
                if !touchesExcluded && comp.count >= 40 {
                    for p in comp { bg[p] = true }
                }
            }
        }
    }

    // 1b. Prune protruding 1-2px neutral white background spikes tucked in tight ink corners
    // (any pixel with >=2 of 4 cardinal neighbors already bg and bright neutral RGB >= 230).
    for _ in 0..<2 {
        var toClear = [Int]()
        for y in 1..<(h - 1) {
            for x in 1..<(w - 1) {
                let idx = y * w + x
                if bg[idx] { continue }
                let bgN = (bg[idx - 1] ? 1 : 0) + (bg[idx + 1] ? 1 : 0) + (bg[idx - w] ? 1 : 0) + (bg[idx + w] ? 1 : 0)
                if bgN >= 2 && isWhiteBG(idx, t: 230, s: 16) {
                    toClear.append(idx)
                }
            }
        }
        if toClear.isEmpty { break }
        for idx in toClear { bg[idx] = true }
    }

    // 2. Apply transparency + 2-ring anti-aliased edge de-fringing against white (#FFFFFF)
    var distToBG = [Int](repeating: 9, count: total)
    for i in 0..<total where bg[i] {
        distToBG[i] = 0
        img.bytes[i * 4 + 3] = 0
    }
    for ring in 1...2 {
        for y in 1..<(h - 1) {
            for x in 1..<(w - 1) {
                let idx = y * w + x
                if distToBG[idx] != 9 { continue }
                if distToBG[idx - 1] == ring - 1 || distToBG[idx + 1] == ring - 1 ||
                   distToBG[idx - w] == ring - 1 || distToBG[idx + w] == ring - 1 {
                    distToBG[idx] = ring
                }
            }
        }
    }

    for i in 0..<total {
        let d = distToBG[i]
        guard d == 1 || d == 2 else { continue }
        let o = i * 4
        let r = Double(img.bytes[o])
        let g = Double(img.bytes[o + 1])
        let b = Double(img.bytes[o + 2])
        let lum = 0.299 * r + 0.587 * g + 0.114 * b
        let sat = max(r, max(g, b)) - min(r, min(g, b))
        // De-fringe both neutral white-blended anti-aliasing AND pinkish/warm white-blended
        // anti-aliasing along red/amber marker lenses (high luminance, moderate saturation).
        let isNeutralFringe = (sat <= 22 && lum > 95)
        let isTintedLightFringe = (sat <= 45 && lum > 165)
        if isNeutralFringe || isTintedLightFringe {
            let maxAlpha: Double = (d == 1) ? 0.90 : 1.0
            let alpha = min(maxAlpha, max(0.0, (245.0 - lum) / 180.0))
            if alpha <= 0.05 {
                img.bytes[o + 3] = 0
            } else {
                let fgR = max(0.0, min(255.0, (r - (1.0 - alpha) * 255.0) / alpha))
                let fgG = max(0.0, min(255.0, (g - (1.0 - alpha) * 255.0) / alpha))
                let fgB = max(0.0, min(255.0, (b - (1.0 - alpha) * 255.0) / alpha))
                img.bytes[o] = UInt8(fgR)
                img.bytes[o + 1] = UInt8(fgG)
                img.bytes[o + 2] = UInt8(fgB)
                img.bytes[o + 3] = UInt8(alpha * 255.0)
            }
        }
    }

    // 3. Remove stray floating dust speckles (disconnected components < 16 px outside main silhouette)
    do {
        var vis = [Bool](repeating: false, count: total)
        var comps = [[Int]]()
        for i in 0..<total {
            if vis[i] || img.bytes[i * 4 + 3] <= 8 { continue }
            vis[i] = true
            var comp = [i]
            var cHead = 0
            while cHead < comp.count {
                let cur = comp[cHead]
                cHead += 1
                let cx = cur % w
                let cy = cur / w
                let ns = [
                    cx > 0 ? cur - 1 : -1,
                    cx + 1 < w ? cur + 1 : -1,
                    cy > 0 ? cur - w : -1,
                    cy + 1 < h ? cur + w : -1,
                ]
                for n in ns where n >= 0 && !vis[n] && img.bytes[n * 4 + 3] > 8 {
                    vis[n] = true
                    comp.append(n)
                }
            }
            comps.append(comp)
        }
        if let maxSize = comps.map({ $0.count }).max(), maxSize >= 500 {
            for comp in comps where comp.count < 16 {
                for p in comp {
                    img.bytes[p * 4 + 3] = 0
                }
            }
        }
    }

    var minX = w, maxX = 0, minY = h, maxY = 0
    for y in 0..<h {
        for x in 0..<w {
            if img.bytes[(y * w + x) * 4 + 3] > 8 {
                if x < minX { minX = x }
                if x > maxX { maxX = x }
                if y < minY { minY = y }
                if y > maxY { maxY = y }
            }
        }
    }

    guard minX <= maxX, minY <= maxY,
          let fullCG = makeCGImage(width: w, height: h, unpremultipliedRGBA: img.bytes) else {
        return nil
    }
    let bbox = CGRect(x: minX, y: minY, width: maxX - minX + 1, height: maxY - minY + 1)
    return ExtractionResult(cg: fullCG, bbox: bbox, width: w, height: h)
}

func saveCropped(
    _ res: ExtractionResult,
    cropBBox: CGRect,
    outputPath: String,
    maxWidth: Int? = nil,
    maxHeight: Int? = nil,
    squareSize: Int? = nil
) -> CGImage? {
    let w = res.width
    let h = res.height
    let pad = max(10, Int(Double(max(cropBBox.width, cropBBox.height)) * 0.025))
    let cropX = max(0, Int(cropBBox.minX) - pad)
    let cropY = max(0, Int(cropBBox.minY) - pad)
    let cropW = min(w - cropX, Int(cropBBox.width) + pad * 2)
    let cropH = min(h - cropY, Int(cropBBox.height) + pad * 2)

    guard let cropped = res.cg.cropping(to: CGRect(x: cropX, y: cropY, width: cropW, height: cropH)) else {
        return nil
    }

    let cs = CGColorSpaceCreateDeviceRGB()
    if let sq = squareSize {
        guard let ctx = CGContext(
            data: nil, width: sq, height: sq,
            bitsPerComponent: 8, bytesPerRow: sq * 4, space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return nil }
        ctx.interpolationQuality = .high
        let margin = CGFloat(sq) * 0.06
        let avail = CGFloat(sq) - margin * 2
        let scale = min(avail / CGFloat(cropW), avail / CGFloat(cropH))
        let dw = CGFloat(cropW) * scale
        let dh = CGFloat(cropH) * scale
        ctx.draw(cropped, in: CGRect(x: (CGFloat(sq) - dw) / 2, y: (CGFloat(sq) - dh) / 2, width: dw, height: dh))
        guard let out = ctx.makeImage() else { return nil }
        _ = savePNG(out, to: outputPath)
        logSaved(outputPath, w: sq, h: sq)
        return out
    } else {
        var scale = 1.0
        if let mw = maxWidth, cropW > mw { scale = min(scale, Double(mw) / Double(cropW)) }
        if let mh = maxHeight, cropH > mh { scale = min(scale, Double(mh) / Double(cropH)) }
        let outW = max(1, Int((Double(cropW) * scale).rounded()))
        let outH = max(1, Int((Double(cropH) * scale).rounded()))
        guard let ctx = CGContext(
            data: nil, width: outW, height: outH,
            bitsPerComponent: 8, bytesPerRow: outW * 4, space: cs,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else { return nil }
        ctx.interpolationQuality = .high
        ctx.draw(cropped, in: CGRect(x: 0, y: 0, width: outW, height: outH))
        guard let out = ctx.makeImage() else { return nil }
        _ = savePNG(out, to: outputPath)
        logSaved(outputPath, w: outW, h: outH)
        return out
    }
}

func logSaved(_ path: String, w: Int, h: Int) {
    let attrs = try? FileManager.default.attributesOfItem(atPath: path)
    let sizeKB = ((attrs?[.size] as? Int) ?? 0) / 1024
    print("OK  \(URL(fileURLWithPath: path).lastPathComponent): \(w)x\(h) (\(sizeKB) KB)")
}

func drawAspectFit(_ cg: CGImage, in rect: CGRect, ctx: CGContext) {
    let iw = CGFloat(cg.width)
    let ih = CGFloat(cg.height)
    let scale = min(rect.width / iw, rect.height / ih)
    let dw = iw * scale
    let dh = ih * scale
    ctx.draw(cg, in: CGRect(x: rect.midX - dw / 2, y: rect.midY - dh / 2, width: dw, height: dh))
}

func buildContactSheet(images: [(String, CGImage)], outPath: String, cols: Int) {
    guard !images.isEmpty else { return }
    let rows = (images.count + cols - 1) / cols
    let cardW: CGFloat = 380
    let cardH: CGFloat = 260
    let pad: CGFloat = 20
    let bandH = CGFloat(rows) * (cardH + pad) + pad
    let canvasW = Int(CGFloat(cols) * (cardW + pad) + pad)
    // 3 surfaces stacked vertically: Top = Obsidian (#0E0F11), Middle = Royal Dark Purple (#2F193B), Bottom = Crisp White (#FFFFFF)
    let canvasH = Int(bandH * 3)
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: nil, width: canvasW, height: canvasH,
        bitsPerComponent: 8, bytesPerRow: canvasW * 4, space: cs,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return }
    ctx.interpolationQuality = .high

    let surfaces: [(bg: CGColor, card: CGColor, stroke: CGColor)] = [
        // Bottom band (y=0): Crisp White / Surface
        (CGColor(red: 0.96, green: 0.95, blue: 0.97, alpha: 1.0),
         CGColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0),
         CGColor(red: 0.89, green: 0.89, blue: 0.91, alpha: 1.0)),
        // Middle band: Royal Dark Purple (#2F193B)
        (CGColor(red: 0.184, green: 0.098, blue: 0.231, alpha: 1.0),
         CGColor(red: 0.263, green: 0.125, blue: 0.357, alpha: 1.0),
         CGColor(red: 0.510, green: 0.376, blue: 0.635, alpha: 0.45)),
        // Top band: Rivian Obsidian (#0E0F11)
        (CGColor(red: 0.055, green: 0.059, blue: 0.067, alpha: 1.0),
         CGColor(red: 0.11, green: 0.12, blue: 0.135, alpha: 1.0),
         CGColor(red: 0.34, green: 0.18, blue: 0.45, alpha: 0.65)),
    ]

    for (sIdx, surf) in surfaces.enumerated() {
        let baseY = CGFloat(sIdx) * bandH
        ctx.setFillColor(surf.bg)
        ctx.fill(CGRect(x: 0, y: baseY, width: CGFloat(canvasW), height: bandH))

        for (i, pair) in images.enumerated() {
            let r = i / cols
            let c = i % cols
            let x = pad + CGFloat(c) * (cardW + pad)
            let y = baseY + bandH - pad - CGFloat(r + 1) * cardH - CGFloat(r) * pad
            let rect = CGRect(x: x, y: y, width: cardW, height: cardH)
            let path = CGPath(roundedRect: rect, cornerWidth: 18, cornerHeight: 18, transform: nil)
            ctx.addPath(path)
            ctx.setFillColor(surf.card)
            ctx.fillPath()
            ctx.addPath(path)
            ctx.setStrokeColor(surf.stroke)
            ctx.setLineWidth(2.0)
            ctx.strokePath()
            drawAspectFit(pair.1, in: rect.insetBy(dx: 14, dy: 14), ctx: ctx)
        }
    }

    if let sheet = ctx.makeImage() {
        _ = savePNG(sheet, to: outPath)
        logSaved(outPath, w: canvasW, h: canvasH)
    }
}

// Entry point reads a simple JSON manifest of tasks:
// { "singles": [...], "pairs": [...], "badges": [...], "sheets": [...] }
let args = CommandLine.arguments
guard args.count >= 2 else {
    fputs("Usage: swift extract_cutouts.swift <manifest.json>\n", stderr)
    exit(1)
}

struct SingleJob: Decodable {
    let name: String
    let input: String
    let output: String
    let maxWidth: Int?
    let maxHeight: Int?
    let mapPinOutput: String?
    let mapPinWidth: Int?
    let thresh: Int?
    let satMax: Int?
    let clearHoles: Bool?
    let clearHolesMinY: Double?
    let clearHolesMaxY: Double?
    let clearHolesExcludeRects: [[Double]]?
}

struct PairJob: Decodable {
    let nameA: String
    let inputA: String
    let outputA: String
    let nameB: String
    let inputB: String
    let outputB: String
    let maxWidth: Int?
    let maxHeight: Int?
    let mapPinOutputA: String?
    let mapPinWidth: Int?
    let thresh: Int?
    let satMax: Int?
}

struct BadgeJob: Decodable {
    let name: String
    let input: String
    let output: String
    let size: Int?
    let clearHoles: Bool?
    let clearHolesMinY: Double?
    let clearHolesMaxY: Double?
    let clearHolesExcludeRects: [[Double]]?
}

struct SheetJob: Decodable {
    let output: String
    let cols: Int
    let names: [String]
}

struct Manifest: Decodable {
    let singles: [SingleJob]
    let pairs: [PairJob]
    let badges: [BadgeJob]
    let sheets: [SheetJob]
}

let manifestData = try Data(contentsOf: URL(fileURLWithPath: args[1]))
let manifest = try JSONDecoder().decode(Manifest.self, from: manifestData)

var extracted = [String: CGImage]()

for job in manifest.singles {
    if let res = extractAlpha(
        inputPath: job.input,
        thresh: job.thresh ?? 240,
        satMax: job.satMax ?? 14,
        clearInteriorWhiteHoles: job.clearHoles ?? false,
        clearHolesMinY: job.clearHolesMinY ?? 0.0,
        clearHolesMaxY: job.clearHolesMaxY ?? 1.0,
        clearHolesExcludeRects: job.clearHolesExcludeRects ?? []
    ) {
        if let cg = saveCropped(res, cropBBox: res.bbox, outputPath: job.output, maxWidth: job.maxWidth, maxHeight: job.maxHeight) {
            extracted[job.name] = cg
        }
        if let pinOut = job.mapPinOutput {
            _ = saveCropped(res, cropBBox: res.bbox, outputPath: pinOut, maxWidth: job.mapPinWidth ?? 280)
        }
    }
}

for pair in manifest.pairs {
    guard let resA = extractAlpha(inputPath: pair.inputA, thresh: pair.thresh ?? 240, satMax: pair.satMax ?? 14),
          let resB = extractAlpha(inputPath: pair.inputB, thresh: pair.thresh ?? 240, satMax: pair.satMax ?? 14) else {
        continue
    }
    let sameSize = (resA.width == resB.width && resA.height == resB.height)
    let boxA = sameSize ? resA.bbox.union(resB.bbox) : resA.bbox
    let boxB = sameSize ? boxA : resB.bbox
    if let cgA = saveCropped(resA, cropBBox: boxA, outputPath: pair.outputA, maxWidth: pair.maxWidth, maxHeight: pair.maxHeight) {
        extracted[pair.nameA] = cgA
    }
    if let cgB = saveCropped(resB, cropBBox: boxB, outputPath: pair.outputB, maxWidth: pair.maxWidth, maxHeight: pair.maxHeight) {
        extracted[pair.nameB] = cgB
    }
    if let pinOut = pair.mapPinOutputA {
        _ = saveCropped(resA, cropBBox: boxA, outputPath: pinOut, maxWidth: pair.mapPinWidth ?? 280)
    }
}

for badge in manifest.badges {
    if let res = extractAlpha(
        inputPath: badge.input,
        thresh: 240,
        satMax: 14,
        clearInteriorWhiteHoles: badge.clearHoles ?? false,
        clearHolesMinY: badge.clearHolesMinY ?? 0.0,
        clearHolesMaxY: badge.clearHolesMaxY ?? 1.0,
        clearHolesExcludeRects: badge.clearHolesExcludeRects ?? []
    ) {
        if let cg = saveCropped(res, cropBBox: res.bbox, outputPath: badge.output, squareSize: badge.size ?? 256) {
            extracted[badge.name] = cg
        }
    }
}

for sheet in manifest.sheets {
    let list = sheet.names.compactMap { n -> (String, CGImage)? in
        guard let img = extracted[n] else { return nil }
        return (n, img)
    }
    buildContactSheet(images: list, outPath: sheet.output, cols: sheet.cols)
}
