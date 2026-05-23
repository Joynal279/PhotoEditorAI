//
//  StoreReviewManager.swift
//  PhotoEditor
//
//  Smart App Store review prompt that follows Apple's published rules
//  for `SKStoreReviewController.requestReview(in:)`.
//
//  -----------------------------------------------------------------
//  Apple's guidelines (App Store Review Guidelines §1.1.7 and the
//  Human Interface Guidelines "Ratings and Reviews"):
//
//  • iOS allows at most THREE prompts per user per 365-day window.
//    Calling the API more often does not produce more prompts; iOS
//    simply ignores the extra requests.
//  • Apple decides whether to actually show the dialog — calling the
//    API is a *hint*, never a guarantee.
//  • Ask only after a meaningful, positive moment in the app
//    (a save, a successful generation, etc.). Never during onboarding,
//    during an error, in the middle of a multi-step flow, or as the
//    primary action of a button.
//  • Do NOT show a custom "Do you like this app?" pre-prompt before
//    the system dialog — this is an explicit rejection reason.
//  • Do NOT take the user out of the app without an explicit gesture.
//  • Do NOT ask repeatedly on the same app version.
//
//  This manager layers an in-app throttle on top of iOS's, so we don't
//  burn our three yearly prompts on users who haven't engaged enough
//  to leave a fair review.
//  -----------------------------------------------------------------
//
//  Public API:
//
//   StoreReviewManager.shared.recordSessionStart()
//      Call once per cold app launch (in `PhotoEditorApp.init`).
//
//   StoreReviewManager.shared.showRatePrompt()
//      Call at the END of a positive moment — see "Where to call"
//      below. Internally counts the positive event, then decides
//      whether to ask iOS for a system prompt.
//
//   StoreReviewManager.shared.openAppStoreForRating()
//      Use ONLY from an explicit user gesture like a Settings
//      "Rate Us" row. Opens the App Store write-review page directly.
//      Bypasses the in-app throttle (since the user asked).
//
//  Where to call `showRatePrompt()` (positive moments, ranked):
//   1. After "Save to gallery" succeeds in any editor
//      (MainEditorView, CustomFiltersView, CustomTuneView,
//       CustomBlurPixelView, CustomCropView, CustomTextAddView,
//       StickerView, CollageView).
//   2. After the user successfully Downloads a generated image from
//      an AI tool (AIImageGenerator, AIPhotoStyle, AILogoCreator,
//      AIMockupGenerator, ImageUpscaler, BackgroundRemover,
//      AIImageEditor) — i.e. they explicitly chose to keep it.
//   3. After the user successfully Shares a creation.
//
//  Where NOT to call it:
//   • At app launch / onboarding / first-run.
//   • From a "Rate Us" or "Like us?" button — see
//     `openAppStoreForRating()` instead.
//   • Inside error / failure handlers.
//   • Inside paywall / purchase flows.
//   • In the middle of an editing session (only after save completes).
//

import StoreKit
import UIKit

final class StoreReviewManager {

    // MARK: - Shared

    static let shared = StoreReviewManager()

    // MARK: - Tunables
    //
    // Apple's hard ceiling is 3 prompts per 365-day window. We pick
    // stricter values so the first prompt lands on a user who has
    // actually used the app a few times.

    /// Minimum number of distinct cold launches before we'll prompt.
    private let minSessionsBeforeFirstPrompt = 3

    /// Minimum number of positive moments (saves, successful AI
    /// generations, etc.) before we'll prompt.
    private let minPositiveEventsBeforeFirstPrompt = 3

    /// Minimum age of the install before the first prompt — gives the
    /// user a couple of days to form an opinion.
    private let minDaysSinceFirstLaunch = 2

    /// Minimum interval between successive *attempts* to prompt.
    /// 120 days ≈ 4 months — keeps us under Apple's 3-per-365-day cap
    /// even in the worst case.
    private let minDaysBetweenPrompts = 120

    // MARK: - Persistence

    private let defaults: UserDefaults

    private enum Key {
        static let firstLaunchDate     = "review.firstLaunchDate"
        static let lastPromptDate      = "review.lastPromptDate"
        static let lastPromptVersion   = "review.lastPromptVersion"
        static let sessionCount        = "review.sessionCount"
        static let positiveEventCount  = "review.positiveEventCount"
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    // MARK: - Public API

    /// Call once per cold app launch (`PhotoEditorApp.init`).
    func recordSessionStart() {
        if defaults.object(forKey: Key.firstLaunchDate) == nil {
            defaults.set(Date(), forKey: Key.firstLaunchDate)
        }
        defaults.set(defaults.integer(forKey: Key.sessionCount) + 1, forKey: Key.sessionCount)
    }

    /// Call at the end of a positive user moment (image saved,
    /// AI download finished, share completed, …). The manager will
    /// count the event and ask iOS for a system prompt only if all
    /// throttling conditions are met. Apple may still decline.
    func showRatePrompt() {
        recordPositiveEvent()
        guard shouldRequestSystemReview() else { return }
        requestSystemReview()
    }

    /// Open the App Store write-review page for this app. Use only
    /// from an explicit user action (e.g. Settings → Rate Us) — Apple
    /// requires user consent before navigating to the App Store.
    func openAppStoreForRating() {
        let appID = AppConstant.appStoreAppID
        // `itms-apps://...?action=write-review` lands directly on the
        // review composer instead of the product page.
        let urlString = "itms-apps://apps.apple.com/app/id\(appID)?action=write-review"
        guard let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) else {
            // Fallback to the web page if the App Store app isn't
            // available (e.g. simulator).
            if let webURL = URL(string: "https://apps.apple.com/app/id\(appID)?action=write-review") {
                UIApplication.shared.open(webURL)
            }
            return
        }
        UIApplication.shared.open(url)
    }

    // MARK: - Back-compat shim
    //
    // Older call sites still use the static `requestReview()`. Route
    // them through the smart prompt so we keep one source of truth
    // for the gating rules.

    static func requestReview() {
        shared.showRatePrompt()
    }

    // MARK: - Internals

    private func recordPositiveEvent() {
        defaults.set(defaults.integer(forKey: Key.positiveEventCount) + 1,
                     forKey: Key.positiveEventCount)
    }

    private func shouldRequestSystemReview() -> Bool {
        // Don't prompt twice for the same app version (Apple's rule).
        let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
        if let promptedVersion = defaults.string(forKey: Key.lastPromptVersion),
           promptedVersion == currentVersion {
            return false
        }

        // Enough cold launches?
        guard defaults.integer(forKey: Key.sessionCount) >= minSessionsBeforeFirstPrompt else {
            return false
        }

        // Enough positive moments?
        guard defaults.integer(forKey: Key.positiveEventCount) >= minPositiveEventsBeforeFirstPrompt else {
            return false
        }

        // Install old enough?
        if let firstLaunch = defaults.object(forKey: Key.firstLaunchDate) as? Date {
            let days = Calendar.current.dateComponents([.day], from: firstLaunch, to: Date()).day ?? 0
            guard days >= minDaysSinceFirstLaunch else { return false }
        }

        // Enough time since the previous attempt?
        if let last = defaults.object(forKey: Key.lastPromptDate) as? Date {
            let days = Calendar.current.dateComponents([.day], from: last, to: Date()).day ?? 0
            guard days >= minDaysBetweenPrompts else { return false }
        }

        return true
    }

    private func requestSystemReview() {
        // Defer the request slightly so the prompt doesn't race a
        // closing alert / sheet — Apple's HIG calls out that timing.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [self] in
            guard let scene = UIApplication.shared.connectedScenes
                .first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene else {
                return
            }
            SKStoreReviewController.requestReview(in: scene)

            // Record the attempt regardless of whether iOS actually
            // shows the dialog — we only get to ask N times per year,
            // so each *attempt* counts against our budget.
            let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
            defaults.set(Date(), forKey: Key.lastPromptDate)
            defaults.set(version, forKey: Key.lastPromptVersion)
        }
    }
}
