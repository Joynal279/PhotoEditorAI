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
//
//  LocalizationManager.swift
//  PhotoEditor
//
//  Central service for reading and switching the app's display language.
//  - Auto-detects the device language on first launch (falls back to English).
//  - Persists the user's selection across launches.
//  - Publishes changes via Combine so SwiftUI / UIKit can refresh.
//
//  Thread safety: reads are free-threaded; writes are serialized through
//  a private queue and the @Published updates are dispatched to the main
//  actor so SwiftUI observers receive them on the main thread.
//

import Foundation
import Combine
import UIKit

final class LocalizationManager: ObservableObject {

    // MARK: - Shared

    static let shared = LocalizationManager()

    // MARK: - State

    /// Currently active language. Observe via `$currentLanguage` for live updates.
    @Published private(set) var currentLanguage: AppLanguage

    /// `true` when the user has not explicitly overridden the device language.
    @Published private(set) var isFollowingSystem: Bool

    // MARK: - Private

    private let userDefaults: UserDefaults
    private let storageKey = "app.preferredLanguageCode"
    private let accessQueue = DispatchQueue(label: "com.photoeditor.localization.access",
                                            attributes: .concurrent)
    private var languageBundle: Bundle = .main
    private var cachedEnglishBundle: Bundle?

    // MARK: - Init

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults

        if let savedCode = userDefaults.string(forKey: storageKey),
           let saved = AppLanguage(rawValue: savedCode) {
            self.currentLanguage = saved
            self.isFollowingSystem = false
        } else {
            self.currentLanguage = AppLanguage.resolvedFromDevice()
            self.isFollowingSystem = true
        }

        reloadBundle()
        applySemanticContentAttribute()
    }

    // MARK: - Public API

    /// Switch the app to the specified language and persist the choice.
    /// Notifies observers via `$currentLanguage`.
    func setLanguage(_ language: AppLanguage) {
        guard language != currentLanguage else { return }
        accessQueue.async(flags: .barrier) { [weak self] in
            guard let self else { return }
            self.userDefaults.set(language.code, forKey: self.storageKey)
            self.reloadBundle(for: language)
            self.publishLanguage(language, followingSystem: false)
        }
    }

    /// Drop any user override and resume following the device language.
    func resetToSystemLanguage() {
        accessQueue.async(flags: .barrier) { [weak self] in
            guard let self else { return }
            self.userDefaults.removeObject(forKey: self.storageKey)
            let resolved = AppLanguage.resolvedFromDevice()
            self.reloadBundle(for: resolved)
            self.publishLanguage(resolved, followingSystem: true)
        }
    }

    /// Returns the translated string for `key` in the current language.
    /// Falls back to English, then the raw key, if missing.
    func string(for key: LocalizedKey) -> String {
        accessQueue.sync {
            languageBundle.localizedString(
                forKey: key.rawValue,
                value: englishFallback(for: key),
                table: nil
            )
        }
    }

    /// Returns the translated, formatted string for `key`.
    /// Use this for strings that contain `%@`, `%d`, `%lld`, etc.
    func string(for key: LocalizedKey, _ arguments: CVarArg...) -> String {
        string(for: key, arguments: arguments)
    }

    /// Array-based variant — useful when forwarding from another variadic API
    /// (Swift cannot re-splat `CVarArg...`).
    ///
    /// Defensive: parses the format string's specifiers and coerces each argument
    /// to match. This means a call site passing `Int` to a `%@` format (or `String`
    /// to a `%lld` format) won't trigger the iOS 18+ format validator and won't
    /// produce garbage output — the value is simply converted to the right kind.
    func string(for key: LocalizedKey, arguments: [CVarArg]) -> String {
        let format = string(for: key)
        let language = currentLanguage
        let coerced = Self.coerce(arguments, toMatch: format)
        return String(format: format,
                      locale: Locale(identifier: language.code),
                      arguments: coerced)
    }

    // MARK: - Internals

    private func reloadBundle() {
        reloadBundle(for: currentLanguage)
    }

    private func reloadBundle(for language: AppLanguage) {
        if let path = Bundle.main.path(forResource: language.code, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            languageBundle = bundle
        } else {
            languageBundle = .main
        }
    }

    private func publishLanguage(_ language: AppLanguage, followingSystem: Bool) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.currentLanguage = language
            self.isFollowingSystem = followingSystem
            self.applySemanticContentAttribute()
        }
    }

    private func applySemanticContentAttribute() {
        // `UIView.appearance` must be touched on the main thread.
        if Thread.isMainThread {
            UIView.appearance().semanticContentAttribute = currentLanguage.layoutDirection
        } else {
            let direction = currentLanguage.layoutDirection
            DispatchQueue.main.async {
                UIView.appearance().semanticContentAttribute = direction
            }
        }
    }

    // MARK: - Argument coercion

    /// Coerce each argument to match the corresponding format specifier in
    /// `format`. Extra arguments are passed through as-is; missing arguments
    /// for trailing specifiers are not synthesized (the caller is responsible
    /// for providing the right number).
    static func coerce(_ args: [CVarArg], toMatch format: String) -> [CVarArg] {
        let specifiers = formatSpecifiers(in: format)
        guard !specifiers.isEmpty, !args.isEmpty else { return args }

        var result: [CVarArg] = []
        result.reserveCapacity(args.count)

        for (index, arg) in args.enumerated() {
            if index < specifiers.count {
                result.append(coerce(arg, toSpecifier: specifiers[index]))
            } else {
                result.append(arg)
            }
        }
        return result
    }

    /// Extracts conversion-character specifiers from a printf-style format
    /// (e.g. `["%@", "%lld"]`). Ignores `%%` escapes and positional `%N$`
    /// reordering — Localizable.strings translations don't need positional
    /// args here.
    private static func formatSpecifiers(in format: String) -> [String] {
        var specifiers: [String] = []
        let scalars = Array(format.unicodeScalars)
        var i = 0
        while i < scalars.count {
            guard scalars[i] == "%" else { i += 1; continue }
            i += 1
            guard i < scalars.count else { break }

            // %% literal — skip.
            if scalars[i] == "%" { i += 1; continue }

            let start = i
            // Skip flags, width, precision, length modifiers up to a known
            // conversion char.
            let conversionChars: Set<Unicode.Scalar> = [
                "@", "d", "D", "i", "u", "U",
                "x", "X", "o", "O",
                "f", "F", "e", "E", "g", "G", "a", "A",
                "c", "C", "s", "S", "p"
            ]
            while i < scalars.count, !conversionChars.contains(scalars[i]) {
                i += 1
            }
            guard i < scalars.count else { break }
            let specifier = "%" + String(String.UnicodeScalarView(scalars[start...i]))
            specifiers.append(specifier)
            i += 1
        }
        return specifiers
    }

    /// Convert a single argument so it matches the type the format specifier
    /// expects. Falls back to passing the original value through if coercion
    /// can't be done meaningfully.
    private static func coerce(_ arg: CVarArg, toSpecifier specifier: String) -> CVarArg {
        guard let conversion = specifier.last else { return arg }

        switch conversion {
        case "@":
            // String / object — convert anything to NSString.
            if let s = arg as? String { return s as NSString }
            if let n = arg as? NSString { return n }
            return String(describing: arg) as NSString

        case "d", "D", "i":
            // Signed integer.
            if let v = arg as? Int { return v }
            if let v = arg as? Int64 { return v }
            if let v = arg as? Int32 { return Int(v) }
            if let v = arg as? Int16 { return Int(v) }
            if let v = arg as? Int8 { return Int(v) }
            if let v = arg as? UInt { return Int(bitPattern: v) }
            if let v = arg as? Double { return Int(v) }
            if let v = arg as? Float { return Int(v) }
            if let v = arg as? CGFloat { return Int(v) }
            if let v = arg as? String, let i = Int(v) { return i }
            if let v = arg as? NSString { return v.integerValue }
            return 0

        case "u", "U", "x", "X", "o", "O":
            // Unsigned integer.
            if let v = arg as? UInt { return v }
            if let v = arg as? Int { return UInt(bitPattern: v) }
            if let v = arg as? UInt64 { return v }
            if let v = arg as? UInt32 { return UInt(v) }
            if let v = arg as? Double { return UInt(max(0, v)) }
            if let v = arg as? String, let u = UInt(v) { return u }
            return UInt(0)

        case "f", "F", "e", "E", "g", "G", "a", "A":
            // Floating-point.
            if let v = arg as? Double { return v }
            if let v = arg as? Float { return Double(v) }
            if let v = arg as? CGFloat { return Double(v) }
            if let v = arg as? Int { return Double(v) }
            if let v = arg as? Int64 { return Double(v) }
            if let v = arg as? String, let d = Double(v) { return d }
            return 0.0

        case "c", "C", "s", "S", "p":
            // Less common — pass through.
            return arg

        default:
            return arg
        }
    }

    /// English value used as the in-code fallback when a translation file is
    /// missing a key. Loaded once from the English bundle so we never display
    /// a raw key when the active language has a gap.
    private func englishFallback(for key: LocalizedKey) -> String {
        if cachedEnglishBundle == nil {
            if let path = Bundle.main.path(forResource: AppLanguage.english.code, ofType: "lproj"),
               let bundle = Bundle(path: path) {
                cachedEnglishBundle = bundle
            }
        }
        guard let bundle = cachedEnglishBundle else {
            return key.rawValue
        }
        return bundle.localizedString(forKey: key.rawValue, value: key.rawValue, table: nil)
    }
}
