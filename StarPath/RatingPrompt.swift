import Foundation
import HouseKitCore
import HouseKitUI

/// The rating prompt of Starpath (`michellzappa/factory` `standards/ratings.md`).
///
/// HouseKit holds the pacing engine and the StoreKit call. This file names the app's
/// satisfaction moment and the cases where the app never asks.
///
/// Satisfaction moment: the person arrives at a chosen date. `StarPathViewModel.jump(to:)` calls
/// `recordSatisfaction()` after "Go" in the date sheet and after a tap on a sky event.
/// Other calls: `noteLaunch()` at app start, `cancelPending()` when the person resets to now or
/// leaves the app, and no `recordError()` because Starpath shows no user-facing errors.
/// Pacing uses the house defaults.
enum RatingPrompt {
    /// Launch argument that the UI tests pass. It turns the prompt off.
    nonisolated static let uiTestingArgument = "-StarPathUITesting"

    nonisolated static let shared = RatingPromptController.native(isSuppressed: { isSuppressed })

    /// True in unit tests and UI tests. Starpath has no demo mode. The App Store screenshots
    /// come from a web page, not from the app.
    nonisolated static var isSuppressed: Bool {
        let info = ProcessInfo.processInfo
        if info.environment["XCTestConfigurationFilePath"] != nil { return true }
        return info.arguments.contains(uiTestingArgument)
    }
}
