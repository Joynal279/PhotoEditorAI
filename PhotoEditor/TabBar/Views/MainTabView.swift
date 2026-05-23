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
//  MainTabView.swift
//  Root content placed inside the app's NavigationStack.
//
//  Switching is done via a ZStack with opacity so each tab's view stays
//  alive — no view re-creation, no state loss, and no perceptible lag.
//

import SwiftUI

struct MainTabView: View {

    @State private var selectedTab: PhotoEditorTab = .home

    var body: some View {
        CustomTabBarContainer(
            selection: $selectedTab,
            tabs: PhotoEditorTab.allCases,
            onSelect: { tab in
                if tab.isAction { selectedTab = tab }
            }
        ) {
            ZStack {
                tabSlot(for: .home)    { HomeView() }
                tabSlot(for: .discover){ DiscoverView() }
                tabSlot(for: .community)   { CommunityView() }
                tabSlot(for: .settings) { SettingsView() }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.theme._000606.ignoresSafeArea())
        }
    }

    @ViewBuilder
    private func tabSlot<V: View>(for tab: PhotoEditorTab, @ViewBuilder _ make: () -> V) -> some View {
        let active = (selectedTab == tab)
        make()
            .opacity(active ? 1 : 0)
            .allowsHitTesting(active)
            // Hidden tabs stay alive (opacity 0), so children that own
            // heavy resources (video players, network polling, etc.)
            // observe `isTabActive` to pause / release work instead of
            // relying on `.onDisappear` — which never fires here.
            .environment(\.isTabActive, active)
    }
}

// MARK: - Tab visibility environment

private struct IsTabActiveKey: EnvironmentKey {
    static let defaultValue: Bool = true
}

extension EnvironmentValues {
    /// `true` when the enclosing tab slot is the currently selected tab.
    /// Children read this to start / pause / release heavy resources.
    var isTabActive: Bool {
        get { self[IsTabActiveKey.self] }
        set { self[IsTabActiveKey.self] = newValue }
    }
}

private struct TabPlaceholderView: View {
    let title: String
    let systemIcon: String

    var body: some View {
        ZStack {
            Color.theme._000606.ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: systemIcon)
                    .font(.system(size: 48, weight: .light))
                    .foregroundStyle(Color.theme._C35656)
                Text(title)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
                Text(.commonComingSoon)
                    .font(.system(size: 14))
                    .foregroundStyle(Color.theme._99989F)
            }
        }
    }
}

#Preview {
    MainTabView()
}
