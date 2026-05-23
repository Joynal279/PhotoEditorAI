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
//  PhotoEditorTab.swift
//  App-specific tab definitions for PhotoEditor.
//

import SwiftUI

enum PhotoEditorTab: String, CaseIterable, CustomTabBarItem {
    case home
    case discover
    case community
    case settings

    var title: String {
        switch self {
        case .home:      return LocalizedKey.tabBarHome.localized
        case .discover:  return LocalizedKey.tabBarDiscover.localized
        case .community: return LocalizedKey.tabBarCommunity.localized
        case .settings:  return LocalizedKey.tabBarSettings.localized
        }
    }

    var icon: Image {
        switch self {
        case .home: return Image(systemName: "house")
        case .discover: return Image(systemName: "safari")
        case .community: return Image(systemName: "tray")
        case .settings: return Image(systemName: "gearshape")
        }
    }

    var selectedIcon: Image {
        switch self {
        case .home: return Image(systemName: "house.fill")
        case .discover: return Image(systemName: "safari.fill")
        case .community: return Image(systemName: "tray.fill")
        case .settings: return Image(systemName: "gearshape.fill")
        }
    }

    var actionLottieName: String? {
        switch self {
        default:
            return nil
        }
    }

    var selectedColor: Color { Color.theme._C35656 }
    var unselectedColor: Color { Color.theme._99989F }
}
