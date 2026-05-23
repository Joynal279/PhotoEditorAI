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
//  CommunityApiRouter.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/7/26.
//

import Foundation

enum CommunityApiRouter: APIRouter {
    case generateCategories
    case generateTemplates(categoryId: Int, page: Int)
    case addTemplateLove(templateId: Int, categoryId: Int)
    case addTemplateShare(templateId: Int, categoryId: Int)
    case addTemplateDownload(templateId: Int, categoryId: Int)

    var base: String {
        return "baseURL"
    }

    var scheme: Scheme? {
        return .https
    }

    var commonPath: String {
        return "/api/v1/AIImageEditor/"
    }

    var path: String {
        switch self {
        case .generateCategories:
            return "GenerateCategories"
        case .generateTemplates:
            return "GenerateTemplatesByCategory"
        case .addTemplateLove:
            return "AddGenerateTemplateLove"
        case .addTemplateShare:
            return "AddGenerateTemplateShare"
        case .addTemplateDownload:
            return "AddGenerateTemplateDownload"
        }
    }

    var timeOutInterval: Double? {
        return 30.0
    }

    var params: Dictionary<String, String>? {
        switch self {
        case .generateCategories:
            return nil
        case .generateTemplates(let categoryId, let page):
            return [
                "categoryId": "\(categoryId)",
                "page": "\(page)"
            ]
        case .addTemplateLove, .addTemplateShare, .addTemplateDownload:
            return nil
        }
    }

    var body: Dictionary<String, String>? {
        switch self {
        case .addTemplateLove(let templateId, let categoryId),
             .addTemplateShare(let templateId, let categoryId),
             .addTemplateDownload(let templateId, let categoryId):
            return [
                "generateTemplateId": "\(templateId)",
                "generateCategoryId": "\(categoryId)"
            ]
        default:
            return nil
        }
    }

    var method: APIHTTPMethod {
        switch self {
        case .addTemplateLove, .addTemplateShare, .addTemplateDownload:
            return .post
        default:
            return .get
        }
    }

    var headers: Dictionary<String, String>? {
        return [
            HTTPHeaderField.acceptType.rawValue: "application/json",
            HTTPHeaderField.contentType.rawValue: "application/json"
        ]
    }

    var cachePolicy: URLRequest.CachePolicy? {
        return .reloadIgnoringLocalCacheData
    }
}
