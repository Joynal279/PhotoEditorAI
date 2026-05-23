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
//  DiscoverView.swift
//  PhotoEditor
//

import SwiftUI

struct DiscoverView: View {

    @StateObject private var viewModel = DiscoverViewModel()
    @State private var selectedTool: DiscoverTool = .aiImageEditor
    @State private var isToolPresented = false
    @State private var showPaywall = false

    var body: some View {
        ZStack {
            Color.theme._000606.ignoresSafeArea()
            backgroundGlow

            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: .heightRatio(18)) {

                    Text(.discoverExploreTools)
                        .font(.system(size: .heightRatio(14), weight: .medium))
                        .foregroundStyle(Color.theme._99989F)
                        .padding(.top, .heightRatio(4))

                    toolList
                        .padding(.bottom, .heightRatio(20))
                }
                .padding(.horizontal, .leadingRatio(20))
            }
            .scrollDismissesKeyboard(.immediately)
        }
        .dismissKeyboardOnTap()
    }

    private var toolList: some View {
        LazyVStack(spacing: .heightRatio(10)) {
            ForEach(viewModel.filteredTools) { tool in
                DiscoverToolCell(tool: tool) {
                    selectedTool = tool
                    isToolPresented = true
                }
            }
        }
    }

    private var backgroundGlow: some View {
        RadialGradient(
            colors: [
                Color.theme._C35656.opacity(0.28),
                Color.theme._C35656.opacity(0.0)
            ],
            center: .topLeading,
            startRadius: 0,
            endRadius: .widthRatio(420)
        )
        .ignoresSafeArea()
    }

}

#Preview {
    DiscoverView()
}
