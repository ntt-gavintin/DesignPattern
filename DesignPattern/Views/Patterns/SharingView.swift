import SwiftUI

/// Demonstrates the "Collaboration and sharing" pattern with `ShareLink`
/// and the system share sheet.
struct SharingView: View {
    private let quote = "Design is not just what it looks like and feels like. Design is how it works."

    var body: some View {
        Form {
            Section("Share Text") {
                ShareLink(item: quote) {
                    Label("Share a quote", systemImage: "text.quote")
                }
            }

            Section("Share a Link") {
                if let url = URL(string: "https://developer.apple.com/design/") {
                    ShareLink(item: url) {
                        Label("Share Apple Design", systemImage: "link")
                    }
                }
            }

            Section("Presentation") {
                Text("ShareLink automatically presents the standard share sheet, letting people send content through Messages, Mail, AirDrop, and more.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    NavigationStack { SharingView() }
}
