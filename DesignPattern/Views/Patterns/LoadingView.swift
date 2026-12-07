import SwiftUI

/// Demonstrates the "Loading" pattern: indeterminate spinner, determinate
/// progress, and redacted placeholders while content loads.
struct LoadingView: View {
    @State private var progress: Double = 0
    @State private var isContentReady = false
    @State private var loadTask: Task<Void, Never>?

    var body: some View {
        Form {
            Section("Determinate Progress") {
                ProgressView(value: progress)
                Button(progress >= 1 ? "Reset" : "Start Loading") { startLoading() }
            }

            Section("Placeholder Content") {
                Toggle("Content Ready", isOn: $isContentReady)
                PlaceholderCard()
                    .redacted(reason: isContentReady ? [] : .placeholder)
            }

            Section("Indeterminate") {
                HStack {
                    ProgressView()
                    Text("Fetching…").foregroundStyle(.secondary)
                }
            }
        }
        .onDisappear { loadTask?.cancel() }
    }

    private func startLoading() {
        loadTask?.cancel()
        if progress >= 1 { progress = 0; isContentReady = false; return }
        loadTask = Task {
            while progress < 1 {
                try? await Task.sleep(for: .milliseconds(80))
                progress = min(1, progress + 0.05)
            }
            isContentReady = true
        }
    }
}

private struct PlaceholderCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Article Title Goes Here")
                .font(.headline)
            Text("A short summary of the article content that is shown while the real data is being fetched from the network.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    NavigationStack { LoadingView() }
}
