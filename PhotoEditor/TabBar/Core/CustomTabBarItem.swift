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
//  CustomTabBarItem.swift
//  Reusable across any SwiftUI project.
//

import SwiftUI

protocol CustomTabBarItem: Hashable, Identifiable, CaseIterable {
    var title: String { get }
    var icon: Image { get }
    var selectedIcon: Image { get }
    var actionLottieName: String? { get }
    var selectedColor: Color { get }
    var unselectedColor: Color { get }
    /// When true, tapping the item triggers the bar's `onSelect` callback
    /// without changing the selected tab. Useful for floating "+" buttons
    /// that present a sheet or open the editor.
    var isAction: Bool { get }
}

extension CustomTabBarItem {
    var id: Self { self }
    var selectedIcon: Image { icon }
    var actionLottieName: String? { nil }
    var selectedColor: Color { .accentColor }
    var unselectedColor: Color { .gray }
    var isAction: Bool { false }
}
