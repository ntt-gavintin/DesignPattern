import SwiftUI

/// Demonstrates navigation buttons: leading/trailing toolbar buttons, a
/// back-style button, and pushing/popping deeper screens programmatically.
struct NavigationButtonsView: View {
    private enum Screen: Hashable { case detail, deep }

    @State private var path: [Screen] = []
    @State private var favorite = false

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 24) {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)
                Text("Use the toolbar buttons and the button below to navigate.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 40)

                Button("Push Detail Screen", systemImage: "chevron.forward.circle.fill") {
                    path.append(.detail)
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Navigation")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Reset", systemImage: "arrow.counterclockwise") {
                        path.removeAll()
                    }
                    .disabled(path.isEmpty)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        favorite.toggle()
                    } label: {
                        Image(systemName: favorite ? "star.fill" : "star")
                    }
                    .tint(favorite ? .yellow : nil)
                }
            }
            .navigationDestination(for: Screen.self) { screen in
                switch screen {
                case .detail:
                    Text("Detail Screen")
                        .navigationTitle("Detail")
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button("Deeper", systemImage: "arrow.down.forward.circle") {
                                    path.append(.deep)
                                }
                            }
                        }
                case .deep:
                    Text("Deeper Screen")
                        .navigationTitle("Deep")
                }
            }
        }
    }
}

#Preview {
    NavigationButtonsView()
}
