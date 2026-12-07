import SwiftUI

/// Demonstrates the "Feedback" pattern: haptics, a transient toast banner,
/// and an indeterminate progress indicator.
struct FeedbackView: View {
    @State private var toastMessage: String?
    @State private var isWorking = false

    var body: some View {
        Form {
            Section("Haptics") {
                Button("Success Haptic") { successHaptic() }
                Button("Warning Haptic") {
                    UINotificationFeedbackGenerator().notificationOccurred(.warning)
                }
                Button("Selection Haptic") {
                    UISelectionFeedbackGenerator().selectionChanged()
                }
            }

            Section("Toast") {
                Button("Show Toast") { showToast("Saved successfully") }
            }

            Section("Progress") {
                Toggle("Working…", isOn: $isWorking)
                if isWorking {
                    ProgressView().progressViewStyle(.linear)
                }
            }
        }
        .overlay(alignment: .bottom) {
            if let toastMessage {
                ToastBanner(text: toastMessage)
                    .padding()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.spring(duration: 0.35), value: toastMessage)
    }

    private func successHaptic() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        showToast("Success!")
    }

    private func showToast(_ message: String) {
        toastMessage = message
        Task {
            try? await Task.sleep(for: .seconds(1.8))
            if toastMessage == message { toastMessage = nil }
        }
    }
}

/// A small floating banner used to surface non-blocking feedback.
struct ToastBanner: View {
    let text: String

    var body: some View {
        Label(text, systemImage: "checkmark.circle.fill")
            .font(.callout.weight(.medium))
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.regularMaterial, in: Capsule())
            .shadow(radius: 6, y: 3)
    }
}

#Preview {
    NavigationStack { FeedbackView() }
}
