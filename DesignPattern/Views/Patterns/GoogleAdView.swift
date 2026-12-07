import SwiftUI

// MARK: - Google Ad (AdMob) Demo
//
// This screen demonstrates the "third-party advertising" pattern using Google
// AdMob banner ads. It works in TWO modes:
//
//  • By default (no SDK installed) it renders a realistic MOCK banner so the
//    app still builds and runs with zero external dependencies.
//
//  • Once you add the Google Mobile Ads SDK and define the `GOOGLE_ADS`
//    compilation condition, the real `BannerView` is used instead.
//
// ─────────────────────────────────────────────────────────────────────────────
// SETUP STEPS TO GO LIVE
// ─────────────────────────────────────────────────────────────────────────────
// 1. Add the SDK:
//    Xcode ▸ File ▸ Add Package Dependencies…
//    https://github.com/googleads/googleads-mobile-sdk-ios
//
// 2. In the DesignPattern target ▸ Build Settings ▸
//    "Active Compilation Conditions" (Debug & Release), add:  GOOGLE_ADS
//
// 3. Add your IDs to the target's Info.plist values:
//      GADApplicationIdentifier       = ca-app-pub-XXXXXXXX~YYYYYYYY
//      SKAdNetworkItems               = (per Google's documented list)
//      NSUserTrackingUsageDescription = "We use your data to show relevant ads."
//
// 4. Initialize the SDK once at launch (in AppleDesignPatternApp.init):
//      import GoogleMobileAds
//      init() { MobileAds.shared.start(completionHandler: nil) }
//    and request App Tracking Transparency before loading personalized ads.
//
// 5. Replace `AdUnit.banner` with your real Banner Ad Unit ID from eCarPark
//    (format: ca-app-pub-XXXXXXXX/ZZZZZZZZ). The default below is Google's
//    official TEST banner unit, which is safe to ship during development.
// ─────────────────────────────────────────────────────────────────────────────

/// Centralizes the AdMob identifiers. These default to Google's official TEST
/// ad unit IDs (safe during development). Swap in the real values from your
/// "eCarPark" AdMob account once the SDK is added.
///
/// TODO: Replace each default with your production Ad Unit IDs (ca-app-pub-…/…).
enum AdUnit {
    /// Standard 320×50 anchored banner.
    static let banner = "ca-app-pub-3940256099942544/2934735716"
    /// Medium rectangle 300×250 ("half-page") banner.
    static let mediumRectangle = "ca-app-pub-3940256099942544/2934735716"
    /// Full-screen interstitial ad.
    static let interstitial = "ca-app-pub-3940256099942544/4411468910"
    /// Rewarded (watch-to-earn) ad.
    static let rewarded = "ca-app-pub-3940256099942544/1712485313"
    /// Rewarded interstitial ad.
    static let rewardedInterstitial = "ca-app-pub-3940256099942544/6978759866"
    /// App open ad (shown at cold/warm launch).
    static let appOpen = "ca-app-pub-3940256099942544/5575463023"
}

/// The AdMob ad formats demonstrated in this screen.
enum AdFormat: String, CaseIterable, Identifiable {
    case banner, mediumRectangle, interstitial, rewarded, rewardedInterstitial, appOpen
    var id: String { rawValue }

    var title: String {
        switch self {
        case .banner: "Banner (320×50)"
        case .mediumRectangle: "Medium Rectangle (300×250)"
        case .interstitial: "Interstitial (Full Page)"
        case .rewarded: "Rewarded"
        case .rewardedInterstitial: "Rewarded Interstitial"
        case .appOpen: "App Open"
        }
    }

    var subtitle: String {
        switch self {
        case .banner: "Small anchored strip at the edge of a screen."
        case .mediumRectangle: "A larger inline 'half-page' unit within content."
        case .interstitial: "Full-screen ad shown at a natural transition."
        case .rewarded: "User watches an ad in exchange for a reward."
        case .rewardedInterstitial: "Full-screen ad with an optional reward."
        case .appOpen: "Full-screen ad shown while the app loads."
        }
    }

    var symbol: String {
        switch self {
        case .banner: "rectangle.compress.vertical"
        case .mediumRectangle: "rectangle.portrait"
        case .interstitial: "rectangle.inset.filled"
        case .rewarded: "gift"
        case .rewardedInterstitial: "star.square"
        case .appOpen: "apps.iphone"
        }
    }

    var adUnitID: String {
        switch self {
        case .banner: AdUnit.banner
        case .mediumRectangle: AdUnit.mediumRectangle
        case .interstitial: AdUnit.interstitial
        case .rewarded: AdUnit.rewarded
        case .rewardedInterstitial: AdUnit.rewardedInterstitial
        case .appOpen: AdUnit.appOpen
        }
    }
}

struct GoogleAdView: View {
    @State private var toast: String?

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Third-Party Advertising")
                        .font(.title3.bold())

                    Text("Google AdMob is a third-party SDK offering several ad formats. Banners sit inline; full-screen formats (interstitial, rewarded, app open) appear at natural transitions.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    statusCard

                    // Inline 'half-page' medium-rectangle banner.
                    GroupBox(AdFormat.mediumRectangle.title) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(AdFormat.mediumRectangle.subtitle)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            AdBannerView(format: .mediumRectangle)
                                .frame(width: 300, height: 250)
                                .frame(maxWidth: .infinity)
                        }
                    }

                    // Full-screen formats — presented on demand.
                    GroupBox("Full-Screen Formats") {
                        VStack(spacing: 0) {
                            fullScreenRow(.interstitial)
                            Divider()
                            fullScreenRow(.rewarded)
                            Divider()
                            fullScreenRow(.rewardedInterstitial)
                            Divider()
                            fullScreenRow(.appOpen)
                        }
                    }
                }
                .padding()
            }

            Divider()

            // Standard banner anchored to the bottom, following common ad layout.
            AdBannerView(format: .banner)
                .frame(height: 50)
                .frame(maxWidth: .infinity)
                .background(.thinMaterial)
        }
        .overlay(alignment: .bottom) {
            if let toast {
                Text(toast)
                    .font(.callout.weight(.medium))
                    .padding(.horizontal, 16).padding(.vertical, 10)
                    .background(.regularMaterial, in: Capsule())
                    .padding(.bottom, 70)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.spring(duration: 0.3), value: toast)
    }

    private var statusCard: some View {
        GroupBox("Status") {
            HStack {
                Image(systemName: isLive ? "checkmark.seal.fill" : "wrench.and.screwdriver.fill")
                    .foregroundStyle(isLive ? .green : .orange)
                Text(isLive
                     ? "Live AdMob (SDK enabled)."
                     : "Mock mode — add the SDK and the GOOGLE_ADS flag to go live.")
                .font(.footnote)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func fullScreenRow(_ format: AdFormat) -> some View {
        Button {
            FullScreenAdPresenter.present(format) { showToast($0) }
        } label: {
            HStack(spacing: 12) {
                Image(systemName: format.symbol)
                    .foregroundStyle(.tint)
                    .frame(width: 26)
                VStack(alignment: .leading, spacing: 2) {
                    Text(format.title).font(.subheadline.weight(.medium))
                    Text(format.subtitle).font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.caption).foregroundStyle(.tertiary)
            }
            .padding(.vertical, 8)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func showToast(_ message: String) {
        toast = message
        Task {
            try? await Task.sleep(for: .seconds(2))
            if toast == message { toast = nil }
        }
    }

    private var isLive: Bool {
        #if GOOGLE_ADS
        true
        #else
        false
        #endif
    }
}

#Preview {
    NavigationStack { GoogleAdView() }
}
