import SwiftUI

/// Demonstrates the "Going full screen" pattern: presenting immersive content
/// with the status bar and system overlays hidden, plus a way to exit.
struct FullScreenView: View {
    @State private var isImmersive = false

    var body: some View {
        Form {
            Section {
                Button {
                    withAnimation { isImmersive = true }
                } label: {
                    Label("Enter Full Screen", systemImage: "arrow.up.left.and.arrow.down.right")
                }
                .disabled(isImmersive)
            } footer: {
                Text("Full-screen, immersive content hides the status bar and system overlays so media or artwork can fill the display.")
            }
        }
        .fullScreenCover(isPresented: $isImmersive) {
            ImmersiveView { isImmersive = false }
        }
    }
}

/// The immersive full-screen content.
private struct ImmersiveView: View {
    let onExit: () -> Void
    @State private var animate = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.purple, .blue, .teal],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .overlay {
                RadialGradient(colors: [.white.opacity(0.25), .clear],
                               center: .center, startRadius: 0, endRadius: 320)
                .scaleEffect(animate ? 1.2 : 0.9)
            }

            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 72))
                    .foregroundStyle(.white)
                    .symbolEffect(.pulse, options: .repeating)
                Text("Immersive Content")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                Button("Exit Full Screen") { onExit() }
                    .buttonStyle(.borderedProminent)
                    .tint(.white.opacity(0.25))
                    .foregroundStyle(.white)
            }
        }
        .statusBarHidden(true)
        .persistentSystemOverlays(.hidden)
        .onAppear {
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
    }
}

#Preview {
    NavigationStack { FullScreenView() }
}
