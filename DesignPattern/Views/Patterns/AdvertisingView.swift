import SwiftUI
import StoreKit

/// Demonstrates the "Advertising" pattern with Apple's approved in-app
/// storefront. `SKStoreProductViewController` presents a native, privacy-
/// respecting product page. Real apps promote their own apps via
/// `SKOverlay`/`SKAdNetwork`; this shows the storefront presentation.
struct AdvertisingView: View {
    @State private var showStore = false

    // A well-known public App Store item identifier (iTunes / Apple Developer).
    private let sampleAppID: Int64 = 640199958 // Apple Developer app

    var body: some View {
        Form {
            Section {
                HStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.tint.opacity(0.15))
                        .frame(width: 56, height: 56)
                        .overlay {
                            Image(systemName: "sparkles")
                                .font(.title)
                                .foregroundStyle(.tint)
                        }
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Featured App").font(.headline)
                        Text("Open the App Store product page in-app.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                Button("View in App Store") { showStore = true }
                    .buttonStyle(.borderedProminent)
            } header: {
                Text("Storefront Promotion")
            }

            Section {
                Text("Apple requires ads and promotions to respect privacy and avoid disrupting the experience. Native storefront sheets and SKOverlay keep promotion within Apple's guidelines.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .sheet(isPresented: $showStore) {
            StoreProductSheet(appStoreID: sampleAppID)
        }
    }
}

/// Wraps `SKStoreProductViewController` to display an in-app store page.
private struct StoreProductSheet: UIViewControllerRepresentable {
    let appStoreID: Int64

    func makeUIViewController(context: Context) -> SKStoreProductViewController {
        SKStoreProductViewController()
    }

    func updateUIViewController(_ viewController: SKStoreProductViewController, context: Context) {
        viewController.loadProduct(
            withParameters: [SKStoreProductParameterITunesItemIdentifier: appStoreID]
        ) { _, _ in }
    }
}

#Preview {
    NavigationStack { AdvertisingView() }
}
