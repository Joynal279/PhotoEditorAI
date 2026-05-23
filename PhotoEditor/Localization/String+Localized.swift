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

//  String+Localized.swift
//  PhotoEditor
//
//  Sugar for reading translations from `LocalizationManager`.
//
//  Examples:
//      Text(LocalizedKey.settingsTitle.localized)
//      label.text = .localized(.commonSettings)
//      let coinMsg = String.localized(.homeCoinFormat, 1200)
//

import Foundation
import SwiftUI

extension LocalizedKey {
    /// Translation in the current language.
    var localized: String {
        LocalizationManager.shared.string(for: self)
    }

    /// Translation in the current language, formatted with `arguments`.
    func localized(_ arguments: CVarArg...) -> String {
        LocalizationManager.shared.string(for: self, arguments: arguments)
    }
}

extension String {
    /// Translation in the current language.
    static func localized(_ key: LocalizedKey) -> String {
        LocalizationManager.shared.string(for: key)
    }

    /// Translation in the current language, formatted with `arguments`.
    static func localized(_ key: LocalizedKey, _ arguments: CVarArg...) -> String {
        LocalizationManager.shared.string(for: key, arguments: arguments)
    }
}

extension Text {
    /// SwiftUI-friendly initializer that reads from `LocalizationManager`.
    init(_ key: LocalizedKey) {
        self.init(LocalizationManager.shared.string(for: key))
    }
}
