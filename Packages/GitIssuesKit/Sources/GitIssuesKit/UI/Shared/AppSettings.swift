import SwiftUI
#if os(macOS)
import AppKit
#else
import UIKit
#endif

/// One place in the app: which project or view, shown as board or list, and which issue is open.
struct Location: Equatable {
    var scope: Scope?
    var viewMode: ViewMode
    var itemId: String?
    /// The view open in the project, when the place is a project's.
    var viewId: String? = nil
}

enum AppearanceSetting: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: String(localized: .appearanceSystem)
        case .light: String(localized: .appearanceLight)
        case .dark: String(localized: .appearanceDark)
        }
    }

    var systemImage: String {
        switch self {
        case .system: "circle.lefthalf.filled"
        case .light: "sun.max"
        case .dark: "moon"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }

    @MainActor
    func apply() {
        #if os(macOS)
        switch self {
        case .system: NSApplication.shared.appearance = nil
        case .light: NSApplication.shared.appearance = NSAppearance(named: .aqua)
        case .dark: NSApplication.shared.appearance = NSAppearance(named: .darkAqua)
        }
        #else
        // Every window, so sheets and a second iPad window follow too.
        let style: UIUserInterfaceStyle = switch self {
        case .system: .unspecified
        case .light: .light
        case .dark: .dark
        }
        for scene in UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }) {
            for window in scene.windows { window.overrideUserInterfaceStyle = style }
        }
        #endif
    }
}

/// The icons the app can wear: one issue card filling the square, with a done mark and two lines, in one of several
/// colours, each with a light and a dark look that follows the system. Indigo is the app bundle's own icon. On the Mac
/// the icon can also be drawn in any colour (`custom`, see CustomAppIcon); iPhone and iPad only take built-in icons.
enum AppIconChoice: String, CaseIterable, Identifiable {
    case indigo
    case blue
    case teal
    case green
    case orange
    case pink
    case graphite
    case white
    case custom

    static let standard = AppIconChoice.indigo
    /// Picks stored under earlier designs (the lifted card, the board, the pinboard's materials and so on) no longer
    /// read, so everyone else starts from indigo; "graphite" keeps its name.
    static let defaultsKey = "dockIcon"

    var id: String { rawValue }

    /// The icons offered in Settings: every one on the Mac, the built-in ones on iPhone and iPad.
    static var choices: [AppIconChoice] {
        #if os(macOS)
        allCases
        #else
        allCases.filter { $0 != .custom }
        #endif
    }

    var title: String {
        let name: LocalizedStringResource = switch self {
        case .indigo: .appIconIndigo
        case .blue: .colourBlue
        case .teal: .appIconTeal
        case .green: .colourGreen
        case .orange: .colourOrange
        case .pink: .colourPink
        case .graphite: .appIconGraphite
        case .white: .appIconWhite
        case .custom: .appIconCustom
        }
        return String(localized: name)
    }

    /// The icon as the Dock or Home Screen shows it, in the light or the dark look.
    func image(dark: Bool) -> PlatformImage? {
        let resource = "icon-\(rawValue)-\(dark ? "dark" : "light")"
        #if os(macOS)
        if self == .custom { return CustomAppIcon.image(hex: CustomAppIcon.hex, dark: dark) }
        return Bundle.module.image(forResource: resource)
        #else
        return UIImage(named: resource, in: .module, with: nil)
        #endif
    }

    @MainActor
    func apply() {
        #if os(macOS)
        // The standard icon is the bundle's own and follows light and dark by itself; nil hands the Dock back to it.
        // The others are pictures, so they are set again whenever the system's appearance changes.
        NSApplication.shared.applicationIconImage = self == Self.standard ? nil : image(dark: Self.systemIsDark)
        #else
        // iOS shows an alert of its own whenever the icon changes, so only ask when it really differs.
        guard UIApplication.shared.supportsAlternateIcons,
              UIApplication.shared.alternateIconName != alternateIconName else { return }
        UIApplication.shared.setAlternateIconName(alternateIconName)
        #endif
    }

    #if os(macOS)
    /// The system's appearance rather than the app's: the Dock follows the system, even when the app is set to light or dark.
    static var systemIsDark: Bool {
        UserDefaults.standard.string(forKey: "AppleInterfaceStyle") == "Dark"
    }
    #endif

    /// Name of the alternate icon in the app bundle; nil is the app's own icon.
    var alternateIconName: String? {
        switch self {
        case .indigo: nil
        case .blue: "AppIcon-Blue"
        case .teal: "AppIcon-Teal"
        case .green: "AppIcon-Green"
        case .orange: "AppIcon-Orange"
        case .pink: "AppIcon-Pink"
        case .graphite: "AppIcon-Graphite"
        case .white: "AppIcon-White"
        case .custom: nil
        }
    }

    #if os(iOS)
    /// The icon the system currently shows.
    @MainActor
    static var current: AppIconChoice {
        allCases.first { $0.alternateIconName == UIApplication.shared.alternateIconName } ?? .standard
    }
    #endif
}
