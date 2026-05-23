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
//  CustomTabBar.swift
//  Reusable across any SwiftUI project.
//

import SwiftUI

struct CustomTabBar<Tab: CustomTabBarItem>: View {

    @Binding var selection: Tab
    let tabs: [Tab]
    var height: CGFloat = 55
    var iconSize: CGFloat = 18
    var titleFont: Font = .system(size: 10, weight: .medium)
    var actionTint: Color = .black
    var actionBackground: Color = .white
    var onSelect: ((Tab) -> Void)?

    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs) { tab in
                tabButton(for: tab)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .frame(height: height)
        .background(.ultraThinMaterial)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.primary.opacity(0.12))
                .frame(height: 0.5)
        }
    }

    @ViewBuilder
    private func tabButton(for tab: Tab) -> some View {
        if tab.isAction {
            actionButton(for: tab)
        } else {
            regularButton(for: tab)
        }
    }

    private func regularButton(for tab: Tab) -> some View {
        let isSelected = (tab == selection)
        return Button {
            handleTap(tab)
        } label: {
            VStack(spacing: 4) {
                (isSelected ? tab.selectedIcon : tab.icon)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: iconSize, height: iconSize)
                Text(tab.title)
                    .font(titleFont)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(isSelected ? tab.selectedColor : tab.unselectedColor)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func actionButton(for tab: Tab) -> some View {
        Button {
            handleTap(tab)
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(actionBackground)
                    .frame(width: 48, height: 48)
                    .shadow(color: .black.opacity(0.18), radius: 6, x: 0, y: 2)
                if let actionLottieName = tab.actionLottieName {
                    AppLottieView(animationName: actionLottieName)
                        .frame(width: 30, height: 30)
                        .allowsHitTesting(false)
                } else {
                    tab.icon
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 22, height: 22)
                        .foregroundStyle(actionTint)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func handleTap(_ tab: Tab) {
        if tab.isAction {
            onSelect?(tab)
        } else if tab != selection {
            selection = tab
            onSelect?(tab)
        }
        #if canImport(UIKit) && !os(watchOS)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        #endif
    }
}
