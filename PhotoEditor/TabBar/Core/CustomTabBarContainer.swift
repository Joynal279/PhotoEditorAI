//
//  CustomTabBarContainer.swift
//  Reusable across any SwiftUI project.
//
//  Place inside a NavigationStack as the root content.
//  When the stack pushes a destination the whole container goes off-screen,
//  so the bar is naturally hidden during navigation and restored on pop.
//  An optional `isHidden` flag also lets callers hide the bar manually.
//

import SwiftUI

struct CustomTabBarContainer<Tab: CustomTabBarItem, Content: View>: View {

    @Binding var selection: Tab
    let tabs: [Tab]
    var isHidden: Bool = false
    var tabBarHeight: CGFloat = 55
    var iconSize: CGFloat = 18
    var titleFont: Font = .system(size: 10, weight: .medium)
    var onSelect: ((Tab) -> Void)?
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                if !isHidden {
                    CustomTabBar(
                        selection: $selection,
                        tabs: tabs,
                        height: tabBarHeight,
                        iconSize: iconSize,
                        titleFont: titleFont,
                        onSelect: onSelect
                    )
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .ignoresSafeArea(.keyboard, edges: .bottom)
                }
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .animation(.easeInOut(duration: 0.25), value: isHidden)
    }
}
