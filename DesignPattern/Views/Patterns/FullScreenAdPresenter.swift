import SwiftUI

// MARK: - Shared helper to find a host view controller

/// Locates the top-most view controller, used as the presentation anchor for
/// both banner hosting and full-screen ad presentation.
enum AdRootViewController {
    @MainActor
    static func topViewController() -> UIViewController? {
        let scene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
        var top = scene?.keyWindow?.rootViewController
        while let presented = top?.presentedViewController { top = presented }
        return top
    }
}

// MARK: - Full-screen ad presentation (interstitial, rewarded, app open)

#if GOOGLE_ADS
import GoogleMobileAds

/// Loads and presents AdMob full-screen formats. Each full-screen ad object is
/// single-use: load a fresh one for every presentation.
///
/// Holds a strong reference to the in-flight ad and its delegate so they stay
/// alive until the ad is dismissed.
@MainActor
final class FullScreenAdPresenter: NSObject, FullScreenContentDelegate {
    private static let shared = FullScreenAdPresenter()

    private var interstitial: InterstitialAd?
    private var rewarded: RewardedAd?
    private var rewardedInterstitial: RewardedInterstitialAd?
    private var appOpen: AppOpenAd?

    static func present(_ format: AdFormat, status: @escaping (String) -> Void) {
        shared.load(format, status: status)
    }

    private func load(_ format: AdFormat, status: @escaping (String) -> Void) {
        status("Loading \(format.title)…")
        let id = format.adUnitID
        let request = Request()

        Task {
            do {
                switch format {
                case .interstitial:
                    let ad = try await InterstitialAd.load(with: id, request: request)
                    ad.fullScreenContentDelegate = self
                    interstitial = ad
                    ad.present(from: AdRootViewController.topViewController())
                case .rewarded:
                    let ad = try await RewardedAd.load(with: id, request: request)
                    ad.fullScreenContentDelegate = self
                    rewarded = ad
                    ad.present(from: AdRootViewController.topViewController()) {
                        let reward = ad.adReward
                        status("Earned \(reward.amount) \(reward.type)")
                    }
                case .rewardedInterstitial:
                    let ad = try await RewardedInterstitialAd.load(with: id, request: request)
                    ad.fullScreenContentDelegate = self
                    rewardedInterstitial = ad
                    ad.present(from: AdRootViewController.topViewController()) {
                        let reward = ad.adReward
                        status("Earned \(reward.amount) \(reward.type)")
                    }
                case .appOpen:
                    let ad = try await AppOpenAd.load(with: id, request: request)
                    ad.fullScreenContentDelegate = self
                    appOpen = ad
                    ad.present(from: AdRootViewController.topViewController())
                case .banner, .mediumRectangle:
                    break
                }
            } catch {
                status("Failed to load: \(error.localizedDescription)")
            }
        }
    }

    // Clear references once dismissed so they can be reloaded.
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        interstitial = nil
        rewarded = nil
        rewardedInterstitial = nil
        appOpen = nil
    }
}

#else

/// A dependency-free stand-in that simulates presenting a full-screen ad and
/// reports a status message, so the demo works without the SDK.
enum FullScreenAdPresenter {
    static func present(_ format: AdFormat, status: @escaping (String) -> Void) {
        status("Would present \(format.title) (mock)")
    }
}

#endif
