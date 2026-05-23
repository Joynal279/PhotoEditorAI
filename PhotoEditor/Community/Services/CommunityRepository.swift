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
//  CommunityRepository.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/7/26.
//

import UIKit

protocol CommunityRepositoryProtocol {
    func fetchCategories() async throws -> [CommunityCategory]
    func fetchPosts(categoryID: Int, page: Int) async throws -> [CommunityPost]
    func addLove(templateID: Int, categoryID: Int) async throws
    func addShare(templateID: Int, categoryID: Int) async throws
    func addDownload(templateID: Int, categoryID: Int) async throws
    func resetCache() async
}

actor CommunityRepository: CommunityRepositoryProtocol {
    private struct PostsCacheKey: Hashable {
        let categoryID: Int
        let page: Int
    }

    private let requestManager: RequestManager
    private var categoriesCache: [CommunityCategory]? = nil
    private var postsCache: [PostsCacheKey: [CommunityPost]] = [:]
    private var categoriesTask: Task<[CommunityCategory], Error>? = nil
    private var postsTasks: [PostsCacheKey: Task<[CommunityPost], Error>] = [:]

    init(requestManager: RequestManager = APIRequestManager()) {
        self.requestManager = requestManager
    }

    func fetchCategories() async throws -> [CommunityCategory] {
        if let categoriesCache { return categoriesCache }
        if let categoriesTask { return try await categoriesTask.value }

        let task = Task<[CommunityCategory], Error> {
            let decoded: CommunityCategoriesResponse = try await requestManager.perform(
                CommunityApiRouter.generateCategories
            )

            guard decoded.statusCode == 200 else {
                throw NetworkError.invalidServerResponse
            }

            return decoded.data
        }
        categoriesTask = task

        do {
            let result = try await task.value
            categoriesCache = result
            categoriesTask = nil
            return result
        } catch {
            categoriesTask = nil
            throw error
        }
    }

    func fetchPosts(categoryID: Int, page: Int) async throws -> [CommunityPost] {
        let key = PostsCacheKey(categoryID: categoryID, page: page)

        if let cached = postsCache[key] { return cached }
        if let running = postsTasks[key] { return try await running.value }

        let task = Task<[CommunityPost], Error> {
            let decoded: CommunityTemplatesResponse = try await requestManager.perform(
                CommunityApiRouter.generateTemplates(categoryId: categoryID, page: page)
            )

            guard decoded.statusCode == 200 else {
                throw NetworkError.invalidServerResponse
            }

            return decoded.data.items ?? []
        }
        postsTasks[key] = task

        do {
            let result = try await task.value
            postsCache[key] = result
            postsTasks[key] = nil
            return result
        } catch {
            postsTasks[key] = nil
            throw error
        }
    }

    func addLove(templateID: Int, categoryID: Int) async throws {
        let response: CommunityCounterActionResponse = try await requestManager.perform(
            CommunityApiRouter.addTemplateLove(templateId: templateID, categoryId: categoryID)
        )
        guard response.statusCode == 200 else {
            throw NetworkError.invalidServerResponse
        }
    }

    func addShare(templateID: Int, categoryID: Int) async throws {
        let response: CommunityCounterActionResponse = try await requestManager.perform(
            CommunityApiRouter.addTemplateShare(templateId: templateID, categoryId: categoryID)
        )
        guard response.statusCode == 200 else {
            throw NetworkError.invalidServerResponse
        }
    }

    func addDownload(templateID: Int, categoryID: Int) async throws {
        let response: CommunityCounterActionResponse = try await requestManager.perform(
            CommunityApiRouter.addTemplateDownload(templateId: templateID, categoryId: categoryID)
        )
        guard response.statusCode == 200 else {
            throw NetworkError.invalidServerResponse
        }
    }

    func resetCache() async {
        categoriesCache = nil
        postsCache.removeAll()
        categoriesTask?.cancel()
        categoriesTask = nil
        postsTasks.values.forEach { $0.cancel() }
        postsTasks.removeAll()
    }
}
