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
//  DiscoverToolPlaceholder.swift
//  PhotoEditor
//
//  Shared destination scaffold for tool features whose deep
//  implementation is not yet wired. Each tool keeps its own
//  Views/ + ViewModels/ folder, so swapping in a real screen
//  later is a one-file change.
//

import SwiftUI

struct DiscoverToolPlaceholder: View {

    let tool: DiscoverTool
    let tagline: String

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.theme._000606.ignoresSafeArea()

            VStack(spacing: .heightRatio(20)) {
                ZStack {
                    RoundedRectangle(cornerRadius: .widthRatio(22), style: .continuous)
                        .fill(Color.theme._C35656)
                        .frame(width: .widthRatio(96), height: .widthRatio(96))
                    Image(systemName: tool.iconSystemName)
                        .font(.system(size: .heightRatio(40), weight: .semibold))
                        .foregroundStyle(Color.theme._FFFFFF)
                }

                Text(tool.title)
                    .font(Fonts.Poppins(size: .heightRatio(22)).bold)
                    .foregroundStyle(Color.theme._FFFFFF)
                    .multilineTextAlignment(.center)

                Text(tagline)
                    .font(.system(size: .heightRatio(14), weight: .regular))
                    .foregroundStyle(Color.theme._99989F)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, .leadingRatio(40))

                Text(.commonComingSoon)
                    .font(.system(size: .heightRatio(12), weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
                    .padding(.horizontal, .leadingRatio(14))
                    .padding(.vertical, .heightRatio(6))
                    .background(Color.theme._C35656.opacity(0.85), in: Capsule())
            }
            .padding(.horizontal, .leadingRatio(20))
        }
        .navigationTitle(tool.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: .heightRatio(15), weight: .semibold))
                        .foregroundStyle(Color.theme._FFFFFF)
                }
            }
        }
    }
}
