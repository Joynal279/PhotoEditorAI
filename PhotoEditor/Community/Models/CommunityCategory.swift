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
//  CommunityCategory.swift
//  PhotoEditor
//

import Foundation

struct CommunityCategory: Identifiable, Hashable, Decodable {
    let id: Int
    let title: String
}

struct CommunityCategoriesResponse: Decodable {
    let statusCode: Int
    let message: String?
    let data: [CommunityCategory]
}

extension CommunityCategory {
    static let trending = CommunityCategory(id: 2, title: "Trending")
    static let anime = CommunityCategory(id: 3, title: "Anime")
    static let threeD = CommunityCategory(id: 4, title: "3D")
    static let abstract = CommunityCategory(id: 5, title: "Abstract")
    static let latest = CommunityCategory(id: -1, title: "Latest")
    static let following = CommunityCategory(id: -2, title: "Following")
    static let portraits = CommunityCategory(id: -3, title: "Portraits")
    static let landscapes = CommunityCategory(id: -4, title: "Landscapes")
}
