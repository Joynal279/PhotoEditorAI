// Copyright (c) 2026 Joynal Abedin. All rights reserved.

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

//  AppLanguage.swift
//  PhotoEditor
//
//  Supported app languages. English is the default fallback.
//

import Foundation
import UIKit

/// Supported in-app languages mapped to BCP-47 / Apple bundle codes.
enum AppLanguage: String, CaseIterable, Identifiable {
    case english            = "en"
    case arabic             = "ar"
    case french             = "fr"
    case german             = "de"
    case italian            = "it"
    case japanese           = "ja"
    case korean             = "ko"
    case portugueseBrazil   = "pt-BR"
    case russian            = "ru"
    case chineseSimplified  = "zh-Hans"

    var id: String { rawValue }

    /// Bundle / `.lproj` folder code used to look up `Localizable.strings`.
    var code: String { rawValue }

    /// Name shown in the language's own script (used in language picker).
    var nativeName: String {
        switch self {
        case .english:            return "English"
        case .arabic:             return "العربية"
        case .french:             return "Français"
        case .german:             return "Deutsch"
        case .italian:            return "Italiano"
        case .japanese:           return "日本語"
        case .korean:             return "한국어"
        case .portugueseBrazil:   return "Português (Brasil)"
        case .russian:            return "Русский"
        case .chineseSimplified:  return "简体中文"
        }
    }

    /// English / universal label (useful for analytics and debug logs).
    var englishName: String {
        switch self {
        case .english:            return "English"
        case .arabic:             return "Arabic"
        case .french:             return "French"
        case .german:             return "German"
        case .italian:            return "Italian"
        case .japanese:           return "Japanese"
        case .korean:             return "Korean"
        case .portugueseBrazil:   return "Portuguese (Brazil)"
        case .russian:            return "Russian"
        case .chineseSimplified:  return "Chinese (Simplified)"
        }
    }

    /// Reading direction — used to flip the app to RTL for Arabic.
    var layoutDirection: UISemanticContentAttribute {
        switch self {
        case .arabic: return .forceRightToLeft
        default:      return .forceLeftToRight
        }
    }

    var isRightToLeft: Bool {
        self == .arabic
    }

    // MARK: - Resolution

    /// Resolve a free-form locale identifier ("en-US", "zh-Hant-TW", "pt") to a supported
    /// `AppLanguage`. Returns `nil` if no reasonable match is found.
    init?(localeIdentifier: String) {
        if let exact = AppLanguage(rawValue: localeIdentifier) {
            self = exact
            return
        }

        let normalized = localeIdentifier.replacingOccurrences(of: "_", with: "-")
        let lower = normalized.lowercased()

        // Portuguese: prefer Brazilian for every "pt*" variant we don't ship.
        if lower.hasPrefix("pt") {
            self = .portugueseBrazil
            return
        }

        // Chinese: ship Simplified — match Simplified explicitly, fall back to it for "zh".
        if lower.hasPrefix("zh") {
            self = .chineseSimplified
            return
        }

        // Use the leading language subtag (e.g. "en-US" -> "en").
        let primarySubtag = String(lower.prefix { $0 != "-" })
        if let match = AppLanguage(rawValue: primarySubtag) {
            self = match
            return
        }

        return nil
    }

    /// Best language match for the user's current device — falls back to English.
    static func resolvedFromDevice() -> AppLanguage {
        for preferred in Locale.preferredLanguages {
            if let lang = AppLanguage(localeIdentifier: preferred) {
                return lang
            }
        }
        return .english
    }
}
