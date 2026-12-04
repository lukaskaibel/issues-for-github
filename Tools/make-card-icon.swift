// Draws the app icon as Icon Composer documents: the whole square is one issue card, with a done mark and two lines
// of text in one colour, the second line paler. Indigo is the app's own icon; the other colours are choices in
// Settings (the Mac sets them as the Dock icon, iPhone and iPad as alternate icons). In the light look the plate has
// the colour and the marks are white; in the dark look the plate is near black and the marks take the colour, the way
// Apple's own icons turn dark.
//   swift Tools/make-card-icon.swift
// Then Tools/render-icons.sh turns the documents into the PNGs the app, the README and the website use.
import AppKit
import SwiftUI

let canvas: CGFloat = 1024

func color(_ hex: UInt32, _ alpha: CGFloat = 1) -> CGColor {
    CGColor(srgbRed: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: alpha)
}

/// The colour as Icon Composer writes it.
func iconColor(_ hex: UInt32, _ alpha: CGFloat = 1) -> String {
    let parts = [(hex >> 16) & 0xFF, (hex >> 8) & 0xFF, hex & 0xFF].map { String(format: "%.5f", CGFloat($0) / 255) }
    return "srgb:" + parts.joined(separator: ",") + String(format: ",%.5f", alpha)
}

/// A transparent 1024 px layer. Origin is top-left.
func layer(_ draw: (CGContext) -> Void) -> Data {
    let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: Int(canvas), pixelsHigh: Int(canvas), bitsPerSample: 8, samplesPerPixel: 4,
        hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
    )!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let context = NSGraphicsContext.current!.cgContext
    context.translateBy(x: 0, y: canvas)
    context.scaleBy(x: 1, y: -1)
    draw(context)
    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

/// The marks' paint: one colour from top to bottom of the icon, so the disc and both lines read as one material.
struct Ink {
    var top: UInt32
    var bottom: UInt32
}

/// Fills the current path with the ink's gradient across the whole canvas.
func paint(_ context: CGContext, _ ink: Ink, alpha: CGFloat = 1) {
    context.saveGState()
    context.clip()
    context.setAlpha(alpha)
    let gradient = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB), colors: [color(ink.top), color(ink.bottom)] as CFArray, locations: nil)!
    context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: canvas), options: [])
    context.restoreGState()
}

// The card's layout on the 1024 canvas: a margin of 140, the done disc in the top left corner, the title line and a
// shorter, paler second line below it.
let margin: CGFloat = 140
let disc = CGPoint(x: 262, y: 296)
let discRadius: CGFloat = 122
let lineHeight: CGFloat = 88
let title = CGRect(x: margin, y: 548, width: canvas - 2 * margin, height: lineHeight)
let subtitle = CGRect(x: margin, y: 712, width: 468, height: lineHeight)

/// The done mark: a disc with the tick cut out of it, so the plate shows through the tick.
func doneMark(_ ink: Ink) -> Data {
    layer { context in
        context.addEllipse(in: CGRect(x: disc.x - discRadius, y: disc.y - discRadius, width: discRadius * 2, height: discRadius * 2))
        paint(context, ink)
        context.setBlendMode(.clear)
        context.setLineWidth(discRadius * 0.2)
        context.setLineCap(.round)
        context.setLineJoin(.round)
        context.move(to: CGPoint(x: disc.x - discRadius * 0.42, y: disc.y + discRadius * 0.04))
        context.addLine(to: CGPoint(x: disc.x - discRadius * 0.12, y: disc.y + discRadius * 0.33))
        context.addLine(to: CGPoint(x: disc.x + discRadius * 0.44, y: disc.y - discRadius * 0.30))
        context.strokePath()
    }
}

/// One line of text, as a capsule.
func line(_ rect: CGRect, _ ink: Ink, alpha: CGFloat) -> Data {
    layer { context in
        context.addPath(CGPath(roundedRect: rect, cornerWidth: rect.height / 2, cornerHeight: rect.height / 2, transform: nil))
        paint(context, ink, alpha: alpha)
    }
}

/// One icon: the plate and marks in the light look, the plate and marks in the dark look.
struct Scheme {
    var plate: (UInt32, UInt32)
    var marks: Ink
    var darkPlate: (UInt32, UInt32) = (0x2A2D35, 0x0F1013)
    var darkMarks: Ink
    /// How strongly the second line shows against the first.
    var soft: CGFloat = 0.55
    var darkSoft: CGFloat = 0.5
}

func gradientFill(_ colors: (UInt32, UInt32)) -> [String: Any] {
    [
        "linear-gradient": [iconColor(colors.0), iconColor(colors.1)],
        "orientation": ["start": ["x": 0.5, "y": 0], "stop": ["x": 0.5, "y": 1]],
    ]
}

/// Writes an Icon Composer document: the marks as glass layers over the plate's fill, light and dark.
func document(named name: String, _ scheme: Scheme) throws {
    let url = URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("GitIssues/\(name).icon")
    let assets = url.appendingPathComponent("Assets")
    try? FileManager.default.removeItem(at: assets)
    try FileManager.default.createDirectory(at: assets, withIntermediateDirectories: true)

    let parts: [(String, (Ink) -> Data, (Ink) -> Data)] = [
        ("done", { doneMark($0) }, { doneMark($0) }),
        ("title", { line(title, $0, alpha: 0.96) }, { line(title, $0, alpha: 0.96) }),
        ("subtitle", { line(subtitle, $0, alpha: scheme.soft) }, { line(subtitle, $0, alpha: scheme.darkSoft) }),
    ]
    var layers: [[String: Any]] = []
    for (part, light, dark) in parts {
        try light(scheme.marks).write(to: assets.appendingPathComponent("\(part)-light.png"))
        try dark(scheme.darkMarks).write(to: assets.appendingPathComponent("\(part)-dark.png"))
        layers.append([
            "name": part,
            "glass": true,
            "image-name-specializations": [["value": "\(part)-light.png"], ["appearance": "dark", "value": "\(part)-dark.png"]],
        ])
    }
    let json: [String: Any] = [
        "fill-specializations": [["value": gradientFill(scheme.plate)], ["appearance": "dark", "value": gradientFill(scheme.darkPlate)]],
        "groups": [
            [
                "name": "Card",
                "layers": layers,
                "shadow": ["kind": "neutral", "opacity": 0.35],
                "translucency": ["enabled": false, "value": 0.4],
            ],
        ],
        "supported-platforms": ["squares": "shared"],
    ]
    let data = try JSONSerialization.data(withJSONObject: json, options: [.prettyPrinted, .sortedKeys])
    try data.write(to: url.appendingPathComponent("icon.json"))
    print("Wrote GitIssues/\(name).icon")
}

let whiteMarks = Ink(top: 0xFFFFFF, bottom: 0xFFFFFF)

/// A coloured plate with white marks; in the dark look the marks take the colour, a little lighter at the top.
func colored(_ top: UInt32, _ bottom: UInt32, dark darkTop: UInt32, _ darkBottom: UInt32) -> Scheme {
    Scheme(plate: (top, bottom), marks: whiteMarks, darkMarks: Ink(top: darkTop, bottom: darkBottom))
}

try document(named: "AppIcon", colored(0x7C84EF, 0x4A52C6, dark: 0xAEB3FC, 0x6B73E8))
try document(named: "AppIcon-Blue", colored(0x4FA3FF, 0x1668E3, dark: 0x8AC2FF, 0x2D84F5))
try document(named: "AppIcon-Teal", colored(0x45CFC6, 0x0F99A0, dark: 0x86E4DD, 0x1DB3B3))
try document(named: "AppIcon-Green", colored(0x5BD278, 0x27A546, dark: 0x8FE3A3, 0x34BF59))
try document(named: "AppIcon-Orange", colored(0xFFB341, 0xF5820B, dark: 0xFFCB75, 0xFF9520))
try document(named: "AppIcon-Pink", colored(0xFF7FAE, 0xE33C74, dark: 0xFFA3C4, 0xF25789))
// Graphite: white marks on dark grey, light grey marks in the dark look.
try document(named: "AppIcon-Graphite", Scheme(
    plate: (0x55575F, 0x2A2B30), marks: whiteMarks,
    darkPlate: (0x2A2D35, 0x0F1013), darkMarks: Ink(top: 0xF2F2F5, bottom: 0xC9CACF), soft: 0.45, darkSoft: 0.45
))
// White: the indigo marks on a white plate; in the dark look the same as indigo.
try document(named: "AppIcon-White", Scheme(
    plate: (0xFFFFFF, 0xEDEEF3), marks: Ink(top: 0x7C84EF, bottom: 0x4A52C6),
    darkMarks: Ink(top: 0xAEB3FC, bottom: 0x6B73E8), soft: 0.4
))
