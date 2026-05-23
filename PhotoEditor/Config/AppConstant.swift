//
/**
// Copyright (c) 5/5/26 Joynal Abedin. All rights reserved.

// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:

// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.

// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.

// This `PhotoEditor.swift` file created on 5/5/26 AT 7:07 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
import UIKit
import StoreKit
import Combine

struct AppConstant {
    static var isDeviceiPAD: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    static var tabBarHeight: CGFloat {
        return .heightRatio(90)
    }
    
    /// Thin shim so legacy call sites keep working. Real logic lives in
    /// `StoreReviewManager.shared.showRatePrompt()`, which applies
    /// Apple's review-prompt guidelines.
    static func showRatePrompt() {
        StoreReviewManager.shared.showRatePrompt()
    }
}

//MARK: - Settings
extension AppConstant {
    
    static var deviceID: String {
        return UIDevice.current.identifierForVendor?.uuidString ?? "user-device-id"
    }
    
    static var deviceIDKey: String {
        return "user.deviceID"
    }
    
    static var userCoinsKey: String {
        let email = try? KeychainManager.shared.value(for: self.deviceIDKey, as: String.self)
        return email ?? "userCoinsKey"
    }
    
    static var myAPIKey: String {
        return ""
    }
    
    static var termsAndConditionsURL: URL? {
        return URL(string: "")
    }
    
    static var privacyPolicyURL: URL? {
        return URL(string: "")
    }
    
    static var contactUs: String {
        return ""
    }
    
    static var appName: String {
        return "Photo Editor"
    }
    
    static var shareApp: String {
        return ""
    }

    /// Numeric App Store id, used to build the write-review URL for
    /// the Settings → Rate Us button.
    static var appStoreAppID: String {
        return ""
    }
}

extension AppConstant {
    
    @PEStorage(key: "totalCoin", defaultValue: 0)
    static var totalCoin: Int
    
    @PEStorage(key: "onboardShowed", defaultValue: false)
    static var onboardShowed: Bool
    
    @PEStorage(key: "themeChanged", defaultValue: false)
    static var themeChanged: Bool
    
    static var isPremiumFlag: CurrentValueSubject = CurrentValueSubject<Bool, Never>(AppConstant._isPremium)
    static var isPremium: Bool {
        get {
            return _isPremium
        } set {
            _isPremium = newValue
            isPremiumFlag.send(newValue)
        }
    }
    
    @PEStorage(key: "is_premium", defaultValue: false)
    static private var _isPremium: Bool
    
}

///`AppSettings`
extension AppConstant {
    @PEStorage(key: "appSettingsID", defaultValue: 0)
    static var appSettingsID: Int

    @PEStorage(key: "premiumUserInitialCoin", defaultValue: 1000)
    static var premiumUserInitialCoin: Int

    @PEStorage(key: "coinPerRequest", defaultValue: 100)
    static var coinPerRequest: Int

    @PEStorage(key: "imageGenerateModelName", defaultValue: "gpt-image-1-mini")
    static var imageGenerateModelName: String

    ///`Image Edits`
    @PEStorage(key: "imageEditLow1KCoin", defaultValue: 100)
    static var imageEditLow1KCoin: Int

    @PEStorage(key: "imageEditMedium1KCoin", defaultValue: 100)
    static var imageEditMedium1KCoin: Int

    @PEStorage(key: "imageEditHigh1KCoin", defaultValue: 100)
    static var imageEditHigh1KCoin: Int

    @PEStorage(key: "imageEditLow2KCoin", defaultValue: 120)
    static var imageEditLow2KCoin: Int

    @PEStorage(key: "imageEditMedium2KCoin", defaultValue: 130)
    static var imageEditMedium2KCoin: Int

    @PEStorage(key: "imageEditHigh2KCoin", defaultValue: 150)
    static var imageEditHigh2KCoin: Int

    @PEStorage(key: "imageEditLow4KCoin", defaultValue: 160)
    static var imageEditLow4KCoin: Int

    @PEStorage(key: "imageEditMedium4KCoin", defaultValue: 180)
    static var imageEditMedium4KCoin: Int

    @PEStorage(key: "imageEditHigh4KCoin", defaultValue: 200)
    static var imageEditHigh4KCoin: Int

    ///`Image Generations`
    @PEStorage(key: "imageGenerateLow1KCoin", defaultValue: 100)
    static var imageGenerateLow1KCoin: Int

    @PEStorage(key: "imageGenerateMedium1KCoin", defaultValue: 100)
    static var imageGenerateMedium1KCoin: Int

    @PEStorage(key: "imageGenerateHigh1KCoin", defaultValue: 100)
    static var imageGenerateHigh1KCoin: Int

    @PEStorage(key: "imageGenerateLow2KCoin", defaultValue: 120)
    static var imageGenerateLow2KCoin: Int

    @PEStorage(key: "imageGenerateMedium2KCoin", defaultValue: 130)
    static var imageGenerateMedium2KCoin: Int

    @PEStorage(key: "imageGenerateHigh2KCoin", defaultValue: 150)
    static var imageGenerateHigh2KCoin: Int

    @PEStorage(key: "imageGenerateLow4KCoin", defaultValue: 160)
    static var imageGenerateLow4KCoin: Int

    @PEStorage(key: "imageGenerateMedium4KCoin", defaultValue: 180)
    static var imageGenerateMedium4KCoin: Int

    @PEStorage(key: "imageGenerateHigh4KCoin", defaultValue: 200)
    static var imageGenerateHigh4KCoin: Int
}
