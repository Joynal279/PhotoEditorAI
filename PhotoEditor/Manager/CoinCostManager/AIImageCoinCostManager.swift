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
//  AIImageCoinCostManager.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/18/26.
//

import UIKit

enum AIImageCoinOperation {
    case generate
    case edit
}

protocol AIImageCoinCostProviding {
    func cost(for operation: AIImageCoinOperation, size: AIImageSize, quality: String) -> Int
}

struct AIImageCoinCostManager: AIImageCoinCostProviding {
    func cost(for operation: AIImageCoinOperation, size: AIImageSize, quality: String) -> Int {
        let normalizedQuality = AIImageCoinQuality(rawValue: quality.lowercased()) ?? .low

        switch (operation, size.coinTier, normalizedQuality) {
        case (.generate, .oneK, .low):
            return AppConstant.imageGenerateLow1KCoin
        case (.generate, .oneK, .medium):
            return AppConstant.imageGenerateMedium1KCoin
        case (.generate, .oneK, .high):
            return AppConstant.imageGenerateHigh1KCoin
        case (.generate, .twoK, .low):
            return AppConstant.imageGenerateLow2KCoin
        case (.generate, .twoK, .medium):
            return AppConstant.imageGenerateMedium2KCoin
        case (.generate, .twoK, .high):
            return AppConstant.imageGenerateHigh2KCoin
        case (.generate, .fourK, .low):
            return AppConstant.imageGenerateLow4KCoin
        case (.generate, .fourK, .medium):
            return AppConstant.imageGenerateMedium4KCoin
        case (.generate, .fourK, .high):
            return AppConstant.imageGenerateHigh4KCoin
        case (.edit, .oneK, .low):
            return AppConstant.imageEditLow1KCoin
        case (.edit, .oneK, .medium):
            return AppConstant.imageEditMedium1KCoin
        case (.edit, .oneK, .high):
            return AppConstant.imageEditHigh1KCoin
        case (.edit, .twoK, .low):
            return AppConstant.imageEditLow2KCoin
        case (.edit, .twoK, .medium):
            return AppConstant.imageEditMedium2KCoin
        case (.edit, .twoK, .high):
            return AppConstant.imageEditHigh2KCoin
        case (.edit, .fourK, .low):
            return AppConstant.imageEditLow4KCoin
        case (.edit, .fourK, .medium):
            return AppConstant.imageEditMedium4KCoin
        case (.edit, .fourK, .high):
            return AppConstant.imageEditHigh4KCoin
        }
    }
}

private enum AIImageCoinQuality: String {
    case low
    case medium
    case high
}

private enum AIImageCoinTier {
    case oneK
    case twoK
    case fourK
}

private extension AIImageSize {
    var coinTier: AIImageCoinTier {
        switch self {
        case .square, .landscape, .portrait:
            return .oneK
        case .square2K, .landscape2K:
            return .twoK
        case .landscape4K, .portrait4K:
            return .fourK
        }
    }
}
