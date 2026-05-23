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
//  ImageGenerationRequest.swift
//  PhotoEditor
//

import Foundation

enum AIImageSize: String {
    case square       = "1024x1024"
    case landscape    = "1536x1024"
    case portrait     = "1024x1536"
    case square2K     = "2048x2048"
    case landscape2K  = "2048x1152"
    case landscape4K  = "3840x2160"
    case portrait4K   = "2160x3840"
}

struct ImageGenerationRequest: Encodable {
    let model: String
    let prompt: String
    let imageBase64: String?
    let size: String?
    let quality: String?

    init(
        model: String,
        prompt: String,
        imageBase64: String? = nil,
        size: AIImageSize? = .square,
        quality: String? = nil
    ) {
        self.model = model
        self.prompt = prompt
        self.imageBase64 = imageBase64
        self.size = size?.rawValue
        self.quality = quality
    }

    enum CodingKeys: String, CodingKey {
        case model
        case prompt
        case imageBase64 = "image_base64"
        case size
        case quality
    }
}
