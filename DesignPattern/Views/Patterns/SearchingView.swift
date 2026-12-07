import SwiftUI

/// Demonstrates the "Searching" pattern: a list filtered with `.searchable`,
/// including an empty-results state.
struct SearchingView: View {
    private struct Fruit: Identifiable, Hashable {
        let id = UUID()
        let name: String
        let emoji: String
    }

    private let fruits: [Fruit] = [
        .init(name: "Apple", emoji: "🍎"), .init(name: "Banana", emoji: "🍌"),
        .init(name: "Cherry", emoji: "🍒"), .init(name: "Grape", emoji: "🍇"),
        .init(name: "Lemon", emoji: "🍋"), .init(name: "Mango", emoji: "🥭"),
        .init(name: "Orange", emoji: "🍊"), .init(name: "Peach", emoji: "🍑"),
        .init(name: "Strawberry", emoji: "🍓"), .init(name: "Watermelon", emoji: "🍉"),
    ]

    @State private var query = ""

    private var results: [Fruit] {
        guard !query.isEmpty else { return fruits }
        return fruits.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        List(results) { fruit in
            Label("\(fruit.name) \(fruit.emoji)", systemImage: "leaf")
        }
        .searchable(text: $query, prompt: "Search fruit")
        .overlay {
            if results.isEmpty {
                ContentUnavailableView.search(text: query)
            }
        }
    }
}

#Preview {
    NavigationStack { SearchingView() }
}
