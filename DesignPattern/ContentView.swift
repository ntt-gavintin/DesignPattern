import SwiftUI

/// Groups catalog entries into HIG-style sections for easier browsing.
struct DesignPatternSection: Identifiable, Hashable {
    let id: String
    let title: String
    let symbolName: String
    let patterns: [DesignPattern]
}

/// A catalog entry describing one Human Interface Guidelines design pattern and
/// the screen that demonstrates it live.
struct DesignPattern: Identifiable, Hashable {
    let id: String
    let title: String
    let symbolName: String
    let summary: String
}

extension DesignPatternSection {
    /// All sections, in display order.
    static let all: [DesignPatternSection] = [
        .init(id: "design", title: "Design & Materials", symbolName: "paintpalette", patterns: [
            .init(id: "liquidGlass", title: "Liquid Glass", symbolName: "circle.hexagongrid.fill",
                  summary: "The iOS 26 glass material."),
        ]),

        .init(id: "navigation", title: "Navigation & Layout", symbolName: "rectangle.3.group", patterns: [
            .init(id: "tabs", title: "Tabs & Tab Groups", symbolName: "rectangle.split.3x1",
                  summary: "TabView, TabSection, sidebar."),
            .init(id: "navigationButtons", title: "Navigation Buttons", symbolName: "arrow.left.arrow.right",
                  summary: "Toolbar and back/forward buttons."),
            .init(id: "multitasking", title: "Multitasking", symbolName: "rectangle.split.2x1",
                  summary: "A split-view layout."),
            .init(id: "fullScreen", title: "Going Full Screen", symbolName: "arrow.up.left.and.arrow.down.right",
                  summary: "Immersive full-screen content."),
        ]),

        .init(id: "content", title: "Content & Media", symbolName: "photo.on.rectangle", patterns: [
            .init(id: "maps", title: "Maps", symbolName: "map",
                  summary: "SwiftUI Map with markers."),
            .init(id: "video", title: "Video Playing", symbolName: "play.rectangle",
                  summary: "Inline video with transport controls."),
            .init(id: "audio", title: "Playing Audio", symbolName: "waveform",
                  summary: "Play, pause and scrub audio."),
            .init(id: "charting", title: "Charting Data", symbolName: "chart.bar",
                  summary: "Visualize data with Swift Charts."),
        ]),

        .init(id: "input", title: "Input & Interaction", symbolName: "hand.draw", patterns: [
            .init(id: "searching", title: "Searching", symbolName: "magnifyingglass",
                  summary: "A searchable, filterable list."),
            .init(id: "enteringData", title: "Entering Data", symbolName: "square.and.pencil",
                  summary: "Forms with validation and focus."),
            .init(id: "dragAndDrop", title: "Drag and Drop", symbolName: "hand.draw",
                  summary: "Reorder items by dragging."),
            .init(id: "feedback", title: "Feedback", symbolName: "hand.tap",
                  summary: "Haptics, banners and progress."),
            .init(id: "undoredo", title: "Undo and Redo", symbolName: "arrow.uturn.backward",
                  summary: "Reversible edits."),
        ]),

        .init(id: "presentation", title: "Presentation & Flow", symbolName: "rectangle.on.rectangle", patterns: [
            .init(id: "modality", title: "Modality", symbolName: "rectangle.on.rectangle",
                  summary: "Sheets, alerts and confirmation."),
            .init(id: "onboarding", title: "Onboarding", symbolName: "sparkles",
                  summary: "A guided first-run experience."),
            .init(id: "loading", title: "Loading", symbolName: "hourglass",
                  summary: "Async progress and placeholders."),
            .init(id: "notifications", title: "Notifications", symbolName: "bell",
                  summary: "Request permission and schedule."),
        ]),

        .init(id: "sharing", title: "Sharing & Files", symbolName: "square.and.arrow.up", patterns: [
            .init(id: "sharing", title: "Sharing", symbolName: "square.and.arrow.up",
                  summary: "Share content with ShareLink."),
            .init(id: "fileManagement", title: "File Management", symbolName: "folder",
                  summary: "Import and export documents."),
            .init(id: "printing", title: "Printing", symbolName: "printer",
                  summary: "Render content to a PDF."),
            .init(id: "advertising", title: "Advertising", symbolName: "megaphone",
                  summary: "In-app store promotion."),
        ]),

        .init(id: "accounts", title: "Accounts & Activities", symbolName: "person.crop.circle", patterns: [
            .init(id: "accounts", title: "Managing Accounts", symbolName: "person.crop.circle",
                  summary: "Sign in and profile management."),
            .init(id: "workouts", title: "Workouts", symbolName: "figure.run",
                  summary: "Tracking an active session."),
            .init(id: "ratings", title: "Ratings and Reviews", symbolName: "star",
                  summary: "Collect a star rating."),
            .init(id: "habits", title: "Habit Tracker", symbolName: "checklist",
                  summary: "A full working mini-app."),
        ]),

        .init(id: "thirdParty", title: "Google Ad", symbolName: "dollarsign.circle", patterns: [
            .init(id: "googleAd", title: "Google Ad (AdMob)", symbolName: "rectangle.badge.plus",
                  summary: "Banner, rectangle, interstitial, rewarded."),
        ]),
    ]
}


/// Home screen listing every demonstrated design pattern, grouped by section.
struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(DesignPatternSection.all) { section in
                    Section {
                        ForEach(section.patterns) { pattern in
                            NavigationLink(value: pattern) {
                                PatternRow(pattern: pattern)
                            }
                        }
                    } header: {
                        Label(section.title, systemImage: section.symbolName)
                    }
                }
            }
            .navigationTitle("Design Patterns")
            .navigationDestination(for: DesignPattern.self) { pattern in
                PatternDetailView(pattern: pattern)
            }
        }
    }
}

private struct PatternRow: View {
    let pattern: DesignPattern

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: pattern.symbolName)
                .font(.title2)
                .foregroundStyle(.tint)
                .frame(width: 32)
            VStack(alignment: .leading, spacing: 2) {
                Text(pattern.title).font(.headline)
                Text(pattern.summary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

/// Maps a catalog entry to its live demonstration screen.
struct PatternDetailView: View {
    let pattern: DesignPattern
    @State private var isPresentingSplit = false
    @State private var isPresentingTabs = false

    var body: some View {
        Group {
            switch pattern.id {
            case "liquidGlass": LiquidGlassView()
            case "tabs": tabsLauncher
            case "navigationButtons": NavigationButtonsView()
            case "maps": MapsView()
            case "searching": SearchingView()
            case "enteringData": EnteringDataView()
            case "feedback": FeedbackView()
            case "loading": LoadingView()
            case "dragAndDrop": DragAndDropView()
            case "sharing": SharingView()
            case "modality": ModalityView()
            case "onboarding": OnboardingView()
            case "undoredo": UndoRedoView()
            case "ratings": RatingsView()
            case "charting": ChartingView()
            case "multitasking": multitaskingLauncher
            case "accounts": ManagingAccountsView()
            case "workouts": WorkoutsView()
            case "habits": HabitTrackerView()
            case "audio": PlayingAudioView()
            case "video": VideoView()
            case "advertising": AdvertisingView()
            case "fileManagement": FileManagementView()
            case "printing": PrintingView()
            case "fullScreen": FullScreenView()
            case "notifications": NotificationsView()
            case "googleAd": GoogleAdView()
            default: Text("Coming soon")
            }
        }
        .navigationTitle(pattern.title)
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $isPresentingSplit) {
            // NavigationSplitView is its own root, so present it without a
            // surrounding NavigationStack to avoid unsupported nesting.
            MultitaskingView()
        }
        .fullScreenCover(isPresented: $isPresentingTabs) {
            // The tab bar is a top-level container, so present it full-screen.
            TabsView()
        }
    }

    /// A `TabView` with a tab bar is a top-level container, so this launches it
    /// as its own full-screen root rather than nesting it in the stack.
    private var tabsLauncher: some View {
        ContentUnavailableView {
            Label("Tabs & Tab Groups", systemImage: "rectangle.split.3x1")
        } description: {
            Text("A tab bar with grouped tabs, a search tab, and an adaptive sidebar.")
        } actions: {
            Button("Open Tabs") { isPresentingTabs = true }
                .buttonStyle(.borderedProminent)
        }
    }

    /// A `NavigationSplitView` cannot be nested in the outer stack, so this
    /// launches it as its own full-screen root.
    private var multitaskingLauncher: some View {
        ContentUnavailableView {
            Label("Multitasking", systemImage: "rectangle.split.2x1")
        } description: {
            Text("A split-view layout adapts between one and two columns.")
        } actions: {
            Button("Open Split View") { isPresentingSplit = true }
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ContentView()
}
