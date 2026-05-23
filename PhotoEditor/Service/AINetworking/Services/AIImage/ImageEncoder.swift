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
//  ImageEncoder.swift
//  PhotoEditor
//

import UIKit

protocol ImageEncoding {
    func encodeAsBase64(_ image: UIImage) throws -> String
    func encodeAsDataURL(_ image: UIImage) throws -> String
}

struct Base64ImageEncoder: ImageEncoding {

    private let compressionQuality: CGFloat
    private let maxDimension: CGFloat

    init(compressionQuality: CGFloat = 0.85, maxDimension: CGFloat = 1536) {
        self.compressionQuality = compressionQuality
        self.maxDimension = maxDimension
    }

    func encodeAsDataURL(_ image: UIImage) throws -> String {
        let base64 = try encodeAsBase64(image)
        return "data:image/jpeg;base64,\(base64)"
    }

    func encodeAsBase64(_ image: UIImage) throws -> String {
        let resized = resize(image, maxDimension: maxDimension)
        guard let data = resized.jpegData(compressionQuality: compressionQuality) else {
            throw APIError.imageEncodingFailed
        }
        return data.base64EncodedString()
    }

    private func resize(_ image: UIImage, maxDimension: CGFloat) -> UIImage {
        let size = image.size
        let largest = max(size.width, size.height)
        guard largest > maxDimension else { return image }

        let scale = maxDimension / largest
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}
