import SwiftUI

/// Demonstrates the "Modality" pattern: a sheet, a full-screen cover, an alert,
/// and a confirmation dialog — used only when they add focus.
struct ModalityView: View {
    @State private var showSheet = false
    @State private var showFullScreen = false
    @State private var showAlert = false
    @State private var showConfirmation = false

    var body: some View {
        Form {
            Section("Sheet") {
                Button("Present Sheet") { showSheet = true }
            }
            Section("Full Screen") {
                Button("Present Full Screen Cover") { showFullScreen = true }
            }
            Section("Alerts & Confirmation") {
                Button("Show Alert") { showAlert = true }
                Button("Confirm Deletion", role: .destructive) { showConfirmation = true }
            }
        }
        .sheet(isPresented: $showSheet) {
            ModalContent(title: "Sheet", systemImage: "rectangle.bottomthird.inset.filled")
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        .fullScreenCover(isPresented: $showFullScreen) {
            ModalContent(title: "Full Screen", systemImage: "rectangle.inset.filled")
        }
        .alert("Alert Title", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Alerts are for important information that needs attention.")
        }
        .confirmationDialog("Delete this item?", isPresented: $showConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {}
            Button("Cancel", role: .cancel) {}
        }
    }
}

private struct ModalContent: View {
    @Environment(\.dismiss) private var dismiss
    let title: String
    let systemImage: String

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: systemImage)
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text(title).font(.title.bold())
            Button("Dismiss") { dismiss() }
                .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.background)
    }
}

#Preview {
    NavigationStack { ModalityView() }
}
