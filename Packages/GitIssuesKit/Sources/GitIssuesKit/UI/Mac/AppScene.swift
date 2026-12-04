#if os(macOS)
import AppKit
import SwiftUI

/// The app's single window and its menu commands. The app target only has to show this scene.
public struct GitIssuesScene: Scene {
    @State private var model = AppModel.shared
    @State private var markdownFocus = MarkdownFocus.shared

    public init() {}

    public var body: some Scene {
        Window("Issues", id: "main") {
            RootView()
                .environment(model)
        }
        .windowToolbarStyle(.unified)
        .defaultSize(width: 1280, height: 820)
        .commands {
            CommandGroup(after: .appInfo) {
                Button(.rateIssuesMenu) { Platform.open(AppReview.writeReviewURL) }
            }
            CommandGroup(replacing: .newItem) {
                Button(.newIssue) {
                    model.overlay = .newIssue(statusId: nil, parentItemId: nil)
                }
                .keyboardShortcut("n", modifiers: .command)
                .disabled(!model.signedIn || model.projects.isEmpty)
            }
            UndoCommands(model: model)
            CommandGroup(before: .toolbar) {
                // Boards and lists with only your issues, from anywhere, as the person button in the toolbar.
                Toggle(isOn: Binding(get: { model.onlyMine }, set: { model.onlyMine = $0 })) {
                    Text(.onlyMyIssues)
                }
                .keyboardShortcut("m", modifiers: [.command, .shift])
                .disabled(!model.signedIn || model.viewer == nil)
                Divider()
            }
            CommandMenu(.goMenu) {
                Button(.back) { model.goBack() }
                    .keyboardShortcut("[", modifiers: .command)
                    .disabled(!model.canGoBack)
                Button(.forward) { model.goForward() }
                    .keyboardShortcut("]", modifiers: .command)
                    .disabled(!model.canGoForward)
                Divider()
                Button(.commandPaletteEllipsis) {
                    model.overlay = model.overlay == .palette(.root) ? nil : .palette(.root)
                }
                .keyboardShortcut("k", modifiers: .command)
                Divider()
                // On the roadmap and in My Issues, their own two layouts take these keys.
                if case .roadmap = model.scope {
                    Button(.timeline) {
                        model.closeDetail()
                        withAnimation(Theme.spring) { model.roadmapLayout = .timeline }
                    }
                    .keyboardShortcut("1", modifiers: .command)
                    Button(.list) {
                        model.closeDetail()
                        withAnimation(Theme.spring) { model.roadmapLayout = .list }
                    }
                    .keyboardShortcut("2", modifiers: .command)
                } else if model.scope == .myIssues {
                    // My Issues' overview and list, as the roadmap's layouts.
                    Button(.overview) {
                        model.closeDetail()
                        withAnimation(Theme.spring) { model.setMineLayout(.overview) }
                    }
                    .keyboardShortcut("1", modifiers: .command)
                    Button(.list) {
                        model.closeDetail()
                        withAnimation(Theme.spring) { model.setMineLayout(.list) }
                    }
                    .keyboardShortcut("2", modifiers: .command)
                } else {
                    // From anywhere, as G B and G L do: the project used last when none is on screen. All Issues
                    // switches itself.
                    Button(.board) { model.showLayout(.board) }
                        .keyboardShortcut("1", modifiers: .command)
                        .disabled(model.openProjects.isEmpty)
                    Button(.list) { model.showLayout(.list) }
                        .keyboardShortcut("2", modifiers: .command)
                        .disabled(model.openProjects.isEmpty)
                }
                Button(.myIssues) { model.select(.myIssues) }
                    .keyboardShortcut("3", modifiers: .command)
                Button(.allIssues) { model.showAllIssues() }
                    .disabled(model.openProjects.isEmpty)
                Button(.roadmap) { model.showRoadmap() }
                .keyboardShortcut("4", modifiers: .command)
                .disabled(model.openProjects.isEmpty)
                Button(.inbox) { model.select(.inbox) }
                Button(.switchProjectEllipsis) { model.overlay = .palette(.projects) }
                    .keyboardShortcut("p", modifiers: [.command, .shift])
                Divider()
                // A project's saved views, as tabs: the next and previous, and saving a changed filter.
                Button(.nextView) { model.showView(by: 1) }
                    .keyboardShortcut(.tab, modifiers: .control)
                    .disabled(model.currentView == nil)
                Button(.previousView) { model.showView(by: -1) }
                    .keyboardShortcut(.tab, modifiers: [.control, .shift])
                    .disabled(model.currentView == nil)
                Button(.goToViewEllipsis) { model.overlay = .palette(.views) }
                    .disabled(model.views.isEmpty)
                Button(.saveViewMenu) {
                    if let view = model.currentView { model.saveFilter(of: view) }
                }
                .keyboardShortcut("s", modifiers: .command)
                // Not from behind an issue's page or a new issue, where ⌘S out of habit would save a filter you can't
                // see for everyone.
                .disabled(model.currentView.map { !model.canSaveFilter(of: $0) } ?? true || model.openItem != nil || model.overlay != nil)
                Divider()
                Button(.syncWithGitHubNow) { model.refresh() }
                    .keyboardShortcut("r", modifiers: .command)
            }
            FormatCommands(isEditing: markdownFocus.isEditing)
            CommandMenu(.issueMenu) {
                Button(.copyGitHubLink) {
                    if let item = model.targetItem { model.copyLink(item) }
                }
                .keyboardShortcut("c", modifiers: [.command, .shift])
                .disabled(model.targetItem?.url == nil)
                Button(.copyBranchName) {
                    if let item = model.targetItem { model.copyBranchName(item) }
                }
                .keyboardShortcut(".", modifiers: [.command, .shift])
                .disabled(model.targetItem?.branchName == nil)
                Button(.openOnGitHub) {
                    if let item = model.targetItem { model.openOnGitHub(item) }
                }
                .keyboardShortcut("o", modifiers: [.command, .shift])
                .disabled(model.targetItem?.url == nil)
                Divider()
                // ⌘⌫ is handled by the key monitor, so it keeps deleting text inside text fields.
                Button(.deleteIssue) {
                    if let item = model.targetItem { model.requestDelete(item) }
                }
                .disabled(model.targetItem.map { !model.canDelete($0) } ?? true)
            }
        }

        Settings {
            SettingsView()
                .environment(model)
        }
    }
}

struct SettingsView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var colorScheme
    @State private var confirmSignOut = false

    var body: some View {
        @Bindable var model = model
        Form {
            Picker(.appearance, selection: $model.appearance) {
                ForEach(AppearanceSetting.allCases) { Text($0.title).tag($0) }
            }
            .pickerStyle(.segmented)

            LabeledContent(.appIconMac) {
                VStack(alignment: .trailing, spacing: 8) {
                    iconGrid
                    ColorPicker(selection: Binding(
                        get: { Color(nsColor: CustomAppIcon.color(hex: model.appIconColor)) },
                        set: { model.appIconColor = CustomAppIcon.hex(of: $0) }
                    ), supportsOpacity: false) {
                        Text(.appIconColour)
                    }
                    Text(.appIconFootnote)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.trailing)
                }
            }

            InboxSettingsSection()

            InboxBadgeSettingsSection()

            SubIssueSettingsSection()

            EpicSettingsSection()

            ReminderSettingsSection()

            // Sample data has no login to share.
            if !model.isDemo {
                LabeledContent(.iPhoneAndIPad) {
                    VStack(alignment: .trailing, spacing: 6) {
                        if model.loginIsShared {
                            Text(.loginSharedWithDevices)
                                .foregroundStyle(.secondary)
                        } else if model.signedIn, KeychainTokenStore.canShare {
                            Button(.shareLoginWithDevices) { model.shareLoginWithOtherDevices() }
                        } else {
                            Text(.sharingNeedsSignedBuild)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .font(.callout)
                }
            }

            LabeledContent(.gitHubAccount) {
                HStack {
                    Text(model.isDemo ? String(localized: .sampleData) : model.viewer?.login ?? String(localized: .notSignedIn))
                    if model.isDemo {
                        Button(.leaveSampleData) { model.leaveDemo() }
                    } else if model.signedIn {
                        Button(.signOut) {
                            if model.pendingCount > 0 { confirmSignOut = true } else { model.signOut() }
                        }
                        .modifier(SignOutConfirmation(isPresented: $confirmSignOut))
                    }
                }
            }
        }
        .formStyle(.grouped)
        .frame(width: 520)
        .fixedSize(horizontal: false, vertical: true)
    }

    /// Each of the icons, at most four to a row, named underneath.
    private var iconGrid: some View {
        let perRow = min(AppIconChoice.choices.count, 5)
        return LazyVGrid(columns: Array(repeating: GridItem(.fixed(62), spacing: 8), count: perRow), alignment: .leading, spacing: 10) {
            ForEach(AppIconChoice.choices) { choice in
                Button {
                    model.appIcon = choice
                } label: {
                    VStack(spacing: 3) {
                        Group {
                            // The custom icon reads the model's colour, so it redraws while the colour changes.
                            if let image = choice == .custom
                                ? CustomAppIcon.image(hex: model.appIconColor, dark: colorScheme == .dark, pixels: 192)
                                : choice.image(dark: colorScheme == .dark) {
                                Image(nsImage: image).resizable().interpolation(.high)
                            } else {
                                Color.gray.opacity(0.2)
                            }
                        }
                        .frame(width: 48, height: 48)
                        .padding(3)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(model.appIcon == choice ? Color.accentColor : .clear, lineWidth: 2)
                        )
                        Text(choice.title)
                            .font(.caption)
                            .foregroundStyle(model.appIcon == choice ? .primary : .secondary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }
                    .frame(width: 62)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(choice.title)
                .accessibilityAddTraits(model.appIcon == choice ? .isSelected : [])
            }
        }
        .frame(width: CGFloat(perRow) * 62 + CGFloat(perRow - 1) * 8)
    }
}
#endif
