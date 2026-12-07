import SwiftUI

// MARK: - Banner (real or mock depending on the GOOGLE_ADS flag)

#if GOOGLE_ADS
import GoogleMobileAds

/// Wraps the real AdMob `BannerView` for use in SwiftUI. Supports both the
/// standard 320×50 banner and the 300×250 medium rectangle ("half-page").
///
/// Requires the Google Mobile Ads SDK and the `GOOGLE_ADS` compilation flag.
/// Initialize the SDK once at launch, e.g. in your App's init:
///
///     import GoogleMobileAds
///     init() { MobileAds.shared.start(completionHandler: nil) }
///
struct AdBannerView: UIViewRepresentable {
    let format: AdFormat

    func makeUIView(context: Context) -> BannerView {
        let adSize = format == .mediumRectangle ? AdSizeMediumRectangle : AdSizeBanner
        let banner = BannerView(adSize: adSize)
        banner.adUnitID = format.adUnitID
        banner.rootViewController = AdRootViewController.topViewController()
        banner.load(Request())
        return banner
    }

    func updateUIView(_ uiView: BannerView, context: Context) {}
}

#else

/// A dependency-free mock banner that mirrors standard AdMob sizes, so the
/// demo stays live until the real SDK is added.
struct AdBannerView: View {
    let format: AdFormat

    private var isRectangle: Bool { format == .mediumRectangle }

    var body: some View {
        Group {
            if isRectangle {
                VStack(spacing: 8) {
                    Image(systemName: "photo.artframe")
                        .font(.system(size: 40))
                        .foregroundStyle(.blue)
                    Text("Your Ad Here")
                        .font(.headline)
                    Text("Mock Medium Rectangle · 300×250")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    adBadge
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.blue.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
            } else {
                HStack(spacing: 10) {
                    Image(systemName: "a.square.fill")
                        .font(.title2)
                        .foregroundStyle(.blue)
                    VStack(alignment: .leading, spacing: 1) {
                        Text("Your Ad Here")
                            .font(.footnote.weight(.semibold))
                        Text("Mock AdMob banner · 320×50")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    adBadge
                }
                .padding(.horizontal, 12)
            }
        }
    }

    private var adBadge: some View {
        Text("Ad")
            .font(.caption2.weight(.bold))
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(.yellow.opacity(0.4), in: RoundedRectangle(cornerRadius: 4))
    }
}

#endif

