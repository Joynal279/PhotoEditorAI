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
//  AIImageService.swift
//  PhotoEditor
//

import UIKit

final class AIImageService: AIImageServiceProtocol {

    private let client: APIClient
    private let imageEncoder: ImageEncoding

    init(
        client: APIClient = URLSessionAPIClient(),
        imageEncoder: ImageEncoding = Base64ImageEncoder()
    ) {
        self.client = client
        self.imageEncoder = imageEncoder
    }

    func generateImage(
        prompt: String,
        model: String,
        size: AIImageSize,
        quality: String
    ) async throws -> UIImage {
        let request = ImageGenerationRequest(
            model: model,
            prompt: prompt,
            size: size,
            quality: quality
        )
        let response = try await performResponse(request: request)

        guard let base64String = response.data.first?.b64JSON else {
            throw APIError.invalidResponse
        }

        return try decodeImage(from: base64String)
    }

    func editImage(
        image: UIImage,
        prompt: String,
        model: String,
        size: AIImageSize,
        quality: String
    ) async throws -> UIImage {
        let imageBase64 = try imageEncoder.encodeAsBase64(image)
        let request = ImageGenerationRequest(
            model: model,
            prompt: prompt,
            imageBase64: imageBase64,
            size: size,
            quality: quality
        )
        let response = try await performEditResponse(request: request)

        guard let base64String = response.data.first?.b64JSON else {
            throw APIError.invalidResponse
        }

        return try decodeImage(from: base64String)
    }

    private func perform(request: ImageGenerationRequest) async throws -> URL {
        let response = try await performResponse(request: request)

        guard let urlString = response.data.first?.url,
              let url = URL(string: urlString) else {
            throw APIError.invalidResponse
        }
        return url
    }

    private func performResponse(request: ImageGenerationRequest) async throws -> ImageGenerationResponse {
        let endpoint = ImageGenerationEndpoint(request: request)
        return try await client.send(endpoint, as: ImageGenerationResponse.self)
    }

    private func performEdit(request: ImageGenerationRequest) async throws -> URL {
        let response = try await performEditResponse(request: request)

        if let base64String = response.data.first?.b64JSON {
            return try writeTemporaryImage(from: base64String)
        }

        guard let urlString = response.data.first?.url,
              let url = URL(string: urlString) else {
            throw APIError.invalidResponse
        }
        return url
    }

    private func performEditResponse(request: ImageGenerationRequest) async throws -> ImageGenerationResponse {
        let endpoint = ImageEditEndpoint(request: request)
        return try await client.send(endpoint, as: ImageGenerationResponse.self)
    }

    private func decodeImage(from base64String: String) throws -> UIImage {
        guard let imageData = Data(base64Encoded: base64String),
              let image = UIImage(data: imageData) else {
            throw APIError.invalidResponse
        }

        return image
    }

    private func writeTemporaryImage(from base64String: String) throws -> URL {
        guard let imageData = Data(base64Encoded: base64String) else {
            throw APIError.invalidResponse
        }

        let fileURL = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
            .appendingPathExtension("jpg")

        do {
            try imageData.write(to: fileURL, options: .atomic)
            return fileURL
        } catch {
            throw APIError.transport(error)
        }
    }
}
