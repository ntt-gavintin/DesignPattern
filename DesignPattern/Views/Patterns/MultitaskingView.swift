import SwiftUI

/// Demonstrates the "Multitasking" pattern: an adaptive `NavigationSplitView`
/// that shows a two-column layout on wide screens and collapses on iPhone.
struct MultitaskingView: View {
    @Environment(\.dismiss) private var dismiss
    private struct Category: Identifiable, Hashable {
        let id = UUID()
        let name: String
        let symbol: String
    }

    private let categories: [Category] = [
        .init(name: "Inbox", symbol: "tray"), .init(name: "Starred", symbol: "star"),
        .init(name: "Archive", symbol: "archivebox"), .init(name: "Trash", symbol: "trash"),
    ]

    @State private var selection: Category?

    var body: some View {
        NavigationSplitView {
            List(categories, selection: $selection) { category in
                Label(category.name, systemImage: category.symbol)
            }
            .navigationTitle("Mailbox")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
        } detail: {
            if let selection {
                ContentUnavailableView {
                    Label(selection.name, systemImage: selection.symbol)
                } description: {
                    Text("Pick a message to read it here. On iPad and Mac this detail view stays alongside the list.")
                }
            } else {
                ContentUnavailableView("Select a Mailbox", systemImage: "sidebar.left")
            }
        }
    }
}

#Preview {
    MultitaskingView()
}
