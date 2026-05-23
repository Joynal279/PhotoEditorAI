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
//  AIImageServiceProtocol.swift
//  PhotoEditor
//

import UIKit

protocol AIImageServiceProtocol {
    func generateImage(
        prompt: String,
        model: String,
        size: AIImageSize,
        quality: String
    ) async throws -> UIImage

    func editImage(
        image: UIImage,
        prompt: String,
        model: String,
        size: AIImageSize,
        quality: String
    ) async throws -> UIImage

}

extension AIImageServiceProtocol {
    func generateImage(
        prompt: String,
        model: String = "gpt-image-1-mini",
        size: AIImageSize = .square,
        quality: String = "low"
    ) async throws -> UIImage {
        try await generateImage(
            prompt: prompt,
            model: model,
            size: size,
            quality: quality
        )
    }

    func editImage(
        image: UIImage,
        prompt: String,
        model: String = AppConstant.imageGenerateModelName,
        size: AIImageSize = .square,
        quality: String = "low"
    ) async throws -> UIImage {
        try await editImage(
            image: image,
            prompt: prompt,
            model: model,
            size: size,
            quality: quality
        )
    }

}
