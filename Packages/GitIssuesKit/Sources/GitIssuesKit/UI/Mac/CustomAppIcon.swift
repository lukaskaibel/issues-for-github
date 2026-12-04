#if os(macOS)
import AppKit
import SwiftUI

/// The app icon in a colour of the user's choosing, drawn while the app runs: the Mac lets an app set its Dock picture,
/// so any colour works there (iPhone and iPad only take icons built into the app). It follows the recipe of
/// Tools/make-card-icon.swift: in the light look white marks on a plate of the colour, in the dark look the marks in
/// the colour on a near-black plate; the done mark's tick is cut out, so the plate shows through it.
enum CustomAppIcon {
    /// Where the colour is kept, as a hex code like "5B63D3".
    static let defaultsKey = "dockIcon.color"
    static let defaultHex = "5B63D3"

    static var hex: String {
        UserDefaults.standard.string(forKey: defaultsKey) ?? defaultHex
    }

    static func color(hex: String) -> NSColor {
        let value = UInt32(hex, radix: 16) ?? 0x5B63D3
        return NSColor(srgbRed: CGFloat((value >> 16) & 0xFF) / 255, green: CGFloat((value >> 8) & 0xFF) / 255,
                       blue: CGFloat(value & 0xFF) / 255, alpha: 1)
    }

    static func hex(of color: Color) -> String {
        let rgb = NSColor(color).usingColorSpace(.sRGB) ?? NSColor(srgbRed: 0.36, green: 0.39, blue: 0.83, alpha: 1)
        let parts = [rgb.redComponent, rgb.greenComponent, rgb.blueComponent].map { Int(($0 * 255).rounded()).clamped(0, 255) }
        return String(format: "%02X%02X%02X", parts[0], parts[1], parts[2])
    }

    private static var cache: [String: NSImage] = [:]

    /// The icon at Dock proportions (the body 824 of 1024, with the Dock's shadow), `pixels` wide.
    static func image(hex: String, dark: Bool, pixels: Int = 1024) -> NSImage {
        let key = "\(hex)-\(dark)-\(pixels)"
        if let image = cache[key] { return image }
        if cache.count > 40 { cache.removeAll() }
        let rep = NSBitmapImageRep(
            bitmapDataPlanes: nil, pixelsWide: pixels, pixelsHigh: pixels, bitsPerSample: 8, samplesPerPixel: 4,
            hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
        )!
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
        let context = NSGraphicsContext.current!.cgContext
        let scale = CGFloat(pixels) / 1024
        context.scaleBy(x: scale, y: -scale)
        context.translateBy(x: 0, y: -1024)
        draw(in: context, color: color(hex: hex), dark: dark)
        NSGraphicsContext.restoreGraphicsState()
        let image = NSImage(size: NSSize(width: 512, height: 512))
        image.addRepresentation(rep)
        cache[key] = image
        return image
    }

    /// Draws on a 1024 canvas, origin top left.
    private static func draw(in context: CGContext, color: NSColor, dark: Bool) {
        let base = color.usingColorSpace(.sRGB)!
        let body = CGRect(x: 100, y: 100, width: 824, height: 824)
        let shape = Path(roundedRect: body, cornerRadius: 185, style: .continuous).cgPath

        // The plate, with the shadow the Dock gives bundle icons.
        let plate: (NSColor, NSColor) = dark
            ? (NSColor(srgbRed: 0x2A / 255, green: 0x2D / 255, blue: 0x35 / 255, alpha: 1), NSColor(srgbRed: 0x0F / 255, green: 0x10 / 255, blue: 0x13 / 255, alpha: 1))
            : (shade(base, saturation: 0.85, brightness: 1.13), shade(base, saturation: 1.08, brightness: 0.9))
        context.saveGState()
        context.setShadow(offset: CGSize(width: 0, height: 10), blur: 24, color: CGColor(gray: 0, alpha: 0.28))
        context.addPath(shape)
        context.setFillColor(plate.1.cgColor)
        context.fillPath()
        context.restoreGState()
        context.saveGState()
        context.addPath(shape)
        context.clip()
        gradient(context, plate.0, plate.1, from: body.minY, to: body.maxY)
        context.restoreGState()

        // A light rim along the top, as glass catches the light.
        context.saveGState()
        context.addPath(shape)
        context.setLineWidth(5)
        context.replacePathWithStrokedPath()
        context.clip()
        gradient(context, NSColor(white: 1, alpha: dark ? 0.22 : 0.4), NSColor(white: 1, alpha: 0), from: body.minY, to: body.midY)
        context.restoreGState()

        // The marks, from the 1024 full-bleed layout of Tools/make-card-icon.swift fitted into the body.
        let marks: (NSColor, NSColor)
        if dark {
            marks = (shade(base, saturation: 0.55, brightness: 1.15), shade(base, saturation: 0.9, brightness: 1.08))
        } else if luminance(base) > 0.72 {
            // On a pale colour, white marks would vanish: they take a deep shade of the colour instead.
            marks = (shade(base, saturation: 1.1, brightness: 0.5), shade(base, saturation: 1.1, brightness: 0.42))
        } else {
            marks = (.white, .white)
        }
        let fit = body.width / 1024
        func place(_ rect: CGRect) -> CGRect {
            CGRect(x: body.minX + rect.minX * fit, y: body.minY + rect.minY * fit, width: rect.width * fit, height: rect.height * fit)
        }
        let center = CGPoint(x: body.minX + 262 * fit, y: body.minY + 296 * fit)
        let radius = 122 * fit
        let title = place(CGRect(x: 140, y: 548, width: 744, height: 88))
        let subtitle = place(CGRect(x: 140, y: 712, width: 468, height: 88))

        context.saveGState()
        context.setShadow(offset: CGSize(width: 0, height: 5), blur: 12, color: CGColor(gray: 0, alpha: dark ? 0.35 : 0.18))
        context.beginTransparencyLayer(auxiliaryInfo: nil)
        for (rect, alpha) in [(title, 0.96), (subtitle, dark ? 0.5 : 0.55)] {
            context.saveGState()
            context.setAlpha(alpha)
            context.addPath(CGPath(roundedRect: rect, cornerWidth: rect.height / 2, cornerHeight: rect.height / 2, transform: nil))
            context.clip()
            gradient(context, marks.0, marks.1, from: body.minY, to: body.maxY)
            context.restoreGState()
        }
        context.saveGState()
        context.addEllipse(in: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
        context.clip()
        gradient(context, marks.0, marks.1, from: body.minY, to: body.maxY)
        context.restoreGState()
        // Cut inside the layer only, so the plate shows through the tick.
        context.setBlendMode(.clear)
        context.setLineWidth(radius * 0.2)
        context.setLineCap(.round)
        context.setLineJoin(.round)
        context.move(to: CGPoint(x: center.x - radius * 0.42, y: center.y + radius * 0.04))
        context.addLine(to: CGPoint(x: center.x - radius * 0.12, y: center.y + radius * 0.33))
        context.addLine(to: CGPoint(x: center.x + radius * 0.44, y: center.y - radius * 0.30))
        context.strokePath()
        context.endTransparencyLayer()
        context.restoreGState()
    }

    private static func gradient(_ context: CGContext, _ top: NSColor, _ bottom: NSColor, from y0: CGFloat, to y1: CGFloat) {
        let colors = [top.cgColor, bottom.cgColor] as CFArray
        let gradient = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB), colors: colors, locations: nil)!
        context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: y0), end: CGPoint(x: 0, y: y1),
                                   options: [.drawsBeforeStartLocation, .drawsAfterEndLocation])
    }

    /// The colour with its saturation and brightness scaled, the way the built-in icons' gradients run from a lighter,
    /// softer top to a deeper bottom.
    private static func shade(_ c: NSColor, saturation: CGFloat, brightness: CGFloat) -> NSColor {
        let c = c.usingColorSpace(.sRGB)!
        var h: CGFloat = 0, s: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        c.getHue(&h, saturation: &s, brightness: &b, alpha: &a)
        return NSColor(colorSpace: .sRGB, hue: h, saturation: min(1, s * saturation), brightness: min(1, b * brightness), alpha: 1)
    }

    private static func luminance(_ c: NSColor) -> CGFloat {
        0.2126 * c.redComponent + 0.7152 * c.greenComponent + 0.0722 * c.blueComponent
    }
}

private extension Int {
    func clamped(_ low: Int, _ high: Int) -> Int { Swift.min(Swift.max(self, low), high) }
}
#endif
