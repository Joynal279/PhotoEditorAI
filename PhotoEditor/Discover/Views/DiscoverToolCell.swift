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
//  DiscoverToolCell.swift
//  PhotoEditor
//

import SwiftUI

struct DiscoverToolCell: View {

    let tool: DiscoverTool
    var action: () -> Void

    var body: some View {
        Button(action: {
            tapHaptic()
            action()
        }) {
            HStack(spacing: .widthRatio(14)) {
                iconBlock
                textBlock
                Spacer(minLength: .widthRatio(8))
                Image(systemName: "chevron.right")
                    .font(.system(size: .heightRatio(13), weight: .semibold))
                    .foregroundStyle(Color.theme._99989F)
            }
            .padding(.horizontal, .leadingRatio(14))
            .padding(.vertical, .heightRatio(12))
            .background(cardBackground)
            .overlay(cardStroke)
        }
        .buttonStyle(.plain)
    }

    private var iconBlock: some View {
        ZStack {
            RoundedRectangle(cornerRadius: .widthRatio(12), style: .continuous)
                .fill(Color.theme._C35656)
                .frame(width: .widthRatio(46), height: .widthRatio(46))
            Image(systemName: tool.iconSystemName)
                .font(.system(size: .heightRatio(20), weight: .semibold))
                .foregroundStyle(Color.theme._FFFFFF)
        }
    }

    private var textBlock: some View {
        VStack(alignment: .leading, spacing: .heightRatio(2)) {
            Text(tool.title)
                .font(.system(size: .heightRatio(15), weight: .semibold))
                .foregroundStyle(Color.theme._FFFFFF)
                .lineLimit(1)
            Text(tool.subtitle)
                .font(.system(size: .heightRatio(12), weight: .medium))
                .foregroundStyle(Color.theme._99989F)
                .lineLimit(1)
        }
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: .widthRatio(14), style: .continuous)
            .fill(Color.theme._1C1C1E.opacity(0.7))
    }

    private var cardStroke: some View {
        RoundedRectangle(cornerRadius: .widthRatio(14), style: .continuous)
            .stroke(Color.theme._FFFFFF.opacity(0.06), lineWidth: 1)
    }

    private func tapHaptic() {
        #if canImport(UIKit) && !os(watchOS)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        #endif
    }
}
