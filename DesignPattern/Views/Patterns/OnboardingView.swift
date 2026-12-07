import SwiftUI

/// Demonstrates the "Onboarding" pattern: a paged, swipeable introduction that
/// ends in a clear call to action.
struct OnboardingView: View {
    private struct Page: Identifiable {
        let id = UUID()
        let symbol: String
        let title: String
        let subtitle: String
    }

    private let pages: [Page] = [
        .init(symbol: "sparkles", title: "Welcome", subtitle: "A quick tour of what this app can do."),
        .init(symbol: "hand.draw", title: "Swipe to Explore", subtitle: "Move between screens with a swipe."),
        .init(symbol: "checkmark.seal", title: "You're Ready", subtitle: "Let's get started."),
    ]

    @State private var index = 0

    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $index) {
                ForEach(Array(pages.enumerated()), id: \.element.id) { offset, page in
                    VStack(spacing: 20) {
                        Image(systemName: page.symbol)
                            .font(.system(size: 72))
                            .foregroundStyle(.tint)
                        Text(page.title).font(.largeTitle.bold())
                        Text(page.subtitle)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .tag(offset)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            Button(index == pages.count - 1 ? "Get Started" : "Continue") {
                withAnimation {
                    if index < pages.count - 1 { index += 1 }
                }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
        }
    }
}

#Preview {
    NavigationStack { OnboardingView() }
}
