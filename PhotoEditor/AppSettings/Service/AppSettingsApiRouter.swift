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

import Foundation

enum AppSettingsApiRouter: APIRouter {
    case fetch

    var base: String {
        "baseURL"
    }

    var scheme: Scheme? {
        .https
    }

    var commonPath: String {
        "/api/v1/AIImageEditor/"
    }

    var path: String {
        "AppSettings"
    }

    var timeOutInterval: Double? {
        30.0
    }

    var params: Dictionary<String, String>? {
        nil
    }

    var body: Dictionary<String, String>? {
        nil
    }

    var method: APIHTTPMethod {
        .get
    }

    var headers: Dictionary<String, String>? {
        [
            HTTPHeaderField.acceptType.rawValue: "application/json",
            HTTPHeaderField.contentType.rawValue: "application/json"
        ]
    }

    var cachePolicy: URLRequest.CachePolicy? {
        .reloadIgnoringLocalCacheData
    }
}
