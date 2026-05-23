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
//  CommunityPost.swift
//  PhotoEditor
//

import Foundation

struct CommunityPost: Identifiable, Hashable, Decodable {
    let id: String
    let templateID: Int
    let author: CommunityAuthor
    let postedAgo: String
    let prompt: String
    let imageName: String?
    let imageURLString: String?
    let categories: Set<CommunityCategory>
    let categoryID: Int?
    var isFollowing: Bool
    var likeCount: Int
    var shareCount: Int
    var downloadCount: Int
    var isLiked: Bool

    init(
        id: String = UUID().uuidString,
        templateID: Int = 0,
        author: CommunityAuthor,
        postedAgo: String,
        prompt: String,
        imageName: String? = nil,
        imageURLString: String? = nil,
        categories: Set<CommunityCategory>,
        categoryID: Int? = nil,
        isFollowing: Bool = false,
        likeCount: Int,
        shareCount: Int,
        downloadCount: Int,
        isLiked: Bool = false
    ) {
        self.id = id
        self.templateID = templateID
        self.author = author
        self.postedAgo = postedAgo
        self.prompt = prompt
        self.imageName = imageName
        self.imageURLString = imageURLString
        self.categories = categories
        self.categoryID = categoryID
        self.isFollowing = isFollowing
        self.likeCount = likeCount
        self.shareCount = shareCount
        self.downloadCount = downloadCount
        self.isLiked = isLiked
    }

    enum CodingKeys: String, CodingKey {
        case id
        case userImage
        case userName
        case userNickName
        case time
        case prompt
        case generateImage
        case totalLove
        case totalShare
        case totalDownload
        case generateCategoryId
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        let remoteID = try container.decodeIfPresent(Int.self, forKey: .id) ?? 0
        let userName = try container.decodeIfPresent(String.self, forKey: .userName)?.communityTrimmedText
        let userNickName = try container.decodeIfPresent(String.self, forKey: .userNickName)?.communityTrimmedText
        let userImage = try container.decodeIfPresent(String.self, forKey: .userImage)?.communitySanitizedURL
        let time = try container.decodeIfPresent(String.self, forKey: .time)?.communityTrimmedText
        let prompt = try container.decodeIfPresent(String.self, forKey: .prompt)?.communityTrimmedText
        let generateImage = try container.decodeIfPresent(String.self, forKey: .generateImage)?.communitySanitizedURL
        let categoryID = try container.decodeIfPresent(Int.self, forKey: .generateCategoryId)

        self.id = String(remoteID)
        self.templateID = remoteID
        self.author = CommunityAuthor(
            id: userNickName?.communityNormalizedHandle ?? "community-\(remoteID)",
            name: userName?.communityNilIfEmpty ?? "Slider",
            handle: userNickName?.communityNormalizedHandle ?? "@community",
            avatarURLString: userImage?.communityNilIfEmpty
        )
        self.postedAgo = Self.postedAgoText(from: time)
        self.prompt = prompt?.communityNilIfEmpty ?? "No prompt available."
        self.imageName = nil
        self.imageURLString = generateImage?.communityNilIfEmpty
        self.categories = []
        self.categoryID = categoryID
        self.isFollowing = false
        self.likeCount = try container.decodeIfPresent(Int.self, forKey: .totalLove) ?? 0
        self.shareCount = try container.decodeIfPresent(Int.self, forKey: .totalShare) ?? 0
        self.downloadCount = try container.decodeIfPresent(Int.self, forKey: .totalDownload) ?? 0
        self.isLiked = false
    }
}

struct CommunityTemplatesResponse: Decodable {
    let statusCode: Int
    let message: String?
    let data: CommunityTemplatesPage
}

struct CommunityCounterActionResponse: Decodable {
    let statusCode: Int
    let message: String?
    let data: CommunityPost
}

struct CommunityTemplatesPage: Decodable {
    let page: Int?
    let pageSize: Int?
    let totalItems: Int?
    let totalPages: Int?
    let items: [CommunityPost]?
}

private extension CommunityPost {
    static func postedAgoText(from rawValue: String?) -> String {
        guard
            let rawValue,
            let postedDate = CommunityDateParser.date(from: rawValue)
        else {
            return "Now"
        }

        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        let formatted = formatter.localizedString(for: postedDate, relativeTo: Date())
        return formatted.replacingOccurrences(of: " ago", with: "")
    }
}

private enum CommunityDateParser {
    static func date(from value: String) -> Date? {
        let trimmedValue = value.communityTrimmedText
        if let date = fractionalFormatter.date(from: trimmedValue) {
            return date
        }
        return standardFormatter.date(from: trimmedValue)
    }

    private static let fractionalFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSS"
        return formatter
    }()

    private static let standardFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return formatter
    }()
}

private extension String {
    var communityTrimmedText: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var communitySanitizedURL: String {
        communityTrimmedText
            .trimmingCharacters(in: CharacterSet(charactersIn: "`\""))
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var communityNilIfEmpty: String? {
        let value = communityTrimmedText
        return value.isEmpty ? nil : value
    }

    var communityNormalizedHandle: String {
        let value = communityTrimmedText
        guard !value.isEmpty else { return "@community" }
        return value.hasPrefix("@") ? value : "@\(value)"
    }
}
