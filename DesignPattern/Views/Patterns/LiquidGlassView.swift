import SwiftUI

/// Demonstrates the Liquid Glass design language: the `.glassEffect` material,
/// `GlassEffectContainer` for morphing/merging glass shapes, and the glass
/// button styles.
struct LiquidGlassView: View {
    @Namespace private var glassNamespace
    @State private var isExpanded = false
    @State private var count = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Text("Liquid Glass is a translucent, dynamic material that floats above content and adapts to light, motion, and the underlying color.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // MARK: Single glass shape
                sectionTitle("Glass Surface")
                Label("A floating glass card", systemImage: "sparkles")
                    .font(.headline)
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .glassEffect(.regular, in: .rect(cornerRadius: 20))

                // MARK: Interactive + tinted glass
                sectionTitle("Interactive & Tinted")
                HStack(spacing: 16) {
                    Button {
                        count += 1
                    } label: {
                        Label("Tapped \(count)", systemImage: "hand.tap")
                            .padding(.horizontal, 18)
                            .padding(.vertical, 12)
                    }
                    .glassEffect(.regular.tint(.blue).interactive(), in: .capsule)

                    Button {
                        count = 0
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                            .padding(12)
                    }
                    .glassEffect(.regular.interactive(), in: .circle)
                }

                // MARK: Morphing glass with a container + namespace
                sectionTitle("Morphing with a Container")
                GlassEffectContainer(spacing: 24) {
                    VStack(spacing: 16) {
                        if isExpanded {
                            HStack(spacing: 20) {
                                glassDot("star.fill")
                                glassDot("heart.fill")
                                glassDot("bolt.fill")
                            }
                        } else {
                            glassDot("plus")
                        }
                    }
                    .glassEffectID("cluster", in: glassNamespace)
                }
                Button(isExpanded ? "Collapse" : "Expand") {
                    withAnimation(.bouncy) { isExpanded.toggle() }
                }
                .glassEffect(.regular.tint(.indigo), in: .capsule)

                // MARK: Glass button styles
                sectionTitle("Glass Button Styles")
                HStack(spacing: 16) {
                    Button("Regular") {}
                        .buttonStyle(.glass)
                    Button("Prominent") {}
                        .buttonStyle(.glassProminent)
                }
            }
            .padding(20)
        }
    }

    private func glassDot(_ symbol: String) -> some View {
        Image(systemName: symbol)
            .font(.title2)
            .frame(width: 56, height: 56)
            .glassEffect(.regular.tint(.teal).interactive(), in: .circle)
            .glassEffectID(symbol, in: glassNamespace)
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.footnote.weight(.semibold))
            .foregroundStyle(.secondary)
            .textCase(.uppercase)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    NavigationStack { LiquidGlassView() }
}
