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
//  APIError.swift
//  PhotoEditor
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case missingAPIKey
    case requestEncodingFailed(Error)
    case responseDecodingFailed(Error)
    case transport(Error)
    case server(statusCode: Int, message: String?)
    case invalidResponse
    case imageEncodingFailed
    case imageDownloadFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid request URL."
        case .missingAPIKey:
            return "API key is missing. Configure TOKENMIX_API_KEY."
        case .requestEncodingFailed(let error):
            return "Failed to encode request: \(error.localizedDescription)"
        case .responseDecodingFailed(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        case .transport(let error):
            return "Network error: \(error.localizedDescription)"
        case .server(let code, let message):
            return "Server error \(code): \(message ?? "unknown")"
        case .invalidResponse:
            return "Invalid server response."
        case .imageEncodingFailed:
            return "Could not encode image for upload."
        case .imageDownloadFailed:
            return "Could not download generated image."
        }
    }
}
