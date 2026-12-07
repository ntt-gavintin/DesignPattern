import SwiftUI

/// Demonstrates the current `TabView` API: the `Tab` builder, `TabSection`
/// for tab groups, a dedicated search tab, the adaptive sidebar style, and
/// the minimize-on-scroll behavior.
struct TabsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selection = 0

    var body: some View {
        TabView(selection: $selection) {
            Tab("Home", systemImage: "house", value: 0) {
                placeholder("Home", symbol: "house", note: "A standard top-level tab.")
            }

            Tab("Library", systemImage: "books.vertical", value: 1) {
                placeholder("Library", symbol: "books.vertical", note: "Second top-level tab.")
            }

            // A group of related tabs presented together.
            TabSection("Collections") {
                Tab("Recent", systemImage: "clock", value: 2) {
                    placeholder("Recent", symbol: "clock", note: "First tab in the \"Collections\" group.")
                }
                Tab("Favorites", systemImage: "heart", value: 3) {
                    placeholder("Favorites", symbol: "heart", note: "Second tab in the \"Collections\" group.")
                }
            }

            // The dedicated search tab appears with a search field.
            Tab(value: 4, role: .search) {
                NavigationStack {
                    List {
                        Label("Search results appear here", systemImage: "magnifyingglass")
                    }
                    .navigationTitle("Search")
                    .searchable(text: .constant(""))
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Close") { dismiss() }
                        }
                    }
                }
            } label: {
                Label("Search", systemImage: "magnifyingglass")
            }
        }
        // On iPad/Mac this adapts to a sidebar; on iPhone it stays a tab bar.
        .tabViewStyle(.sidebarAdaptable)
        .tabBarMinimizeBehavior(.onScrollDown)
    }

    private func placeholder(_ title: String, symbol: String, note: String) -> some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: symbol)
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)
                Text(title).font(.title2.bold())
                Text(note)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    TabsView()
}

