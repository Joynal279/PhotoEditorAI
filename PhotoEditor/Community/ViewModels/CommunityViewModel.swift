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
//  CommunityViewModel.swift
//  PhotoEditor
//

import Foundation
import SwiftUI

@MainActor
final class CommunityViewModel: ObservableObject {
    @Published private(set) var categories: [CommunityCategory] = []
    @Published private(set) var posts: [CommunityPost] = []
    @Published private(set) var selectedCategory: CommunityCategory? = nil
    @Published private(set) var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var toastMessage: String? = nil
    @Published private(set) var activeNowCount: Int = 0

    private let repository: CommunityRepositoryProtocol
    private let imageDownloader: ImageDownloading
    private let signalRService: CommunitySignalRServiceProtocol
    private let firstPage: Int = 1
    private var toastTask: Task<Void, Never>? = nil

    init(
        repository: CommunityRepositoryProtocol = CommunityRepository(),
        imageDownloader: ImageDownloading = URLSessionImageDownloader(),
        signalRService: CommunitySignalRServiceProtocol? = nil
    ) {
        self.repository = repository
        self.imageDownloader = imageDownloader
        self.signalRService = signalRService ?? CommunitySignalRService.shared
        bindSignalRService()
    }

    func loadInitialDataIfNeeded() {
        guard categories.isEmpty else { return }
        Task { await loadCategoriesAndFirstPosts() }
    }

    func startActiveUsersTracking() {
        Task { await signalRService.start() }
    }

    private func bindSignalRService() {
        activeNowCount = signalRService.totalConnectedUsers
        signalRService.onTotalConnectedUsersChange = { [weak self] count in
            Task { @MainActor [weak self] in
                self?.activeNowCount = count
            }
        }
    }

    func selectCategory(_ category: CommunityCategory) {
        guard selectedCategory?.id != category.id else { return }
        selectedCategory = category
        Task { await loadPosts(categoryID: category.id) }
    }

    func toggleLike(for postID: CommunityPost.ID) {
        guard let index = posts.firstIndex(where: { $0.id == postID }) else { return }
        //guard !posts[index].isLiked else { return }

        posts[index].isLiked = true
        posts[index].likeCount += 1
        sendCounterActionInBackground(.love, for: posts[index])
    }

    func toggleFollow(for postID: CommunityPost.ID) {
        guard let index = posts.firstIndex(where: { $0.id == postID }) else { return }
        posts[index].isFollowing.toggle()
    }

    func copyPrompt(for postID: CommunityPost.ID) {
        guard let post = posts.first(where: { $0.id == postID }) else { return }
        #if canImport(UIKit)
        UIPasteboard.general.string = post.prompt
        #endif
        showToast(message: "Prompt copied.")
    }

    func downloadImage(for postID: CommunityPost.ID) {
        Task {
            do {
                try await saveImageToLibrary(for: postID)
                incrementDownloadCount(for: postID)
                showToast(message: "Image downloaded.")
            } catch {
                errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            }
        }
    }

    func sharePost(for postID: CommunityPost.ID) {
        guard let index = posts.firstIndex(where: { $0.id == postID }) else { return }
        posts[index].shareCount += 1
        sendCounterActionInBackground(.share, for: posts[index])
    }

    func retryLoading() {
        Task {
            if let selectedCategory {
                await loadPosts(categoryID: selectedCategory.id)
            } else {
                await loadCategoriesAndFirstPosts()
            }
        }
    }

    private func loadCategoriesAndFirstPosts() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedCategories = try await repository.fetchCategories()
            categories = fetchedCategories

            if let firstCategory = fetchedCategories.first {
                selectedCategory = firstCategory
                posts = try await repository.fetchPosts(categoryID: firstCategory.id, page: firstPage)
            } else {
                posts = []
            }

            isLoading = false
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            isLoading = false
        }
    }

    private func loadPosts(categoryID: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            posts = try await repository.fetchPosts(categoryID: categoryID, page: firstPage)
            isLoading = false
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            isLoading = false
        }
    }

    private func saveImageToLibrary(for postID: CommunityPost.ID) async throws {
        guard let post = posts.first(where: { $0.id == postID }) else {
            throw CommunityInteractionError.postNotFound
        }
        guard
            let imageURLString = post.imageURLString,
            let url = URL(string: imageURLString)
        else {
            throw CommunityInteractionError.imageUnavailable
        }

        let isAuthorized = await requestPhotoAccessIfNeeded()
        guard isAuthorized else {
            throw CommunityInteractionError.photoAccessDenied
        }

        let image = try await imageDownloader.download(from: url)
        let saveResult = await saveImage(image)

        switch saveResult {
        case .success:
            return
        case .failure(let error):
            throw error
        }
    }

    private func incrementDownloadCount(for postID: CommunityPost.ID) {
        guard let index = posts.firstIndex(where: { $0.id == postID }) else { return }
        posts[index].downloadCount += 1
        sendCounterActionInBackground(.download, for: posts[index])
    }

    private func sendCounterActionInBackground(
        _ action: CommunityCounterAction,
        for post: CommunityPost
    ) {
        guard let categoryID = post.categoryID ?? selectedCategory?.id else { return }

        Task(priority: .utility) {
            do {
                switch action {
                case .love:
                    try await repository.addLove(templateID: post.templateID, categoryID: categoryID)
                case .share:
                    try await repository.addShare(templateID: post.templateID, categoryID: categoryID)
                case .download:
                    try await repository.addDownload(templateID: post.templateID, categoryID: categoryID)
                }
            } catch {
                // Keep the UI responsive and ignore background counter sync failures.
            }
        }
    }

    private func requestPhotoAccessIfNeeded() async -> Bool {
        await withCheckedContinuation { continuation in
            GalleryManager.shared.checkPermission { isAllowed in
                continuation.resume(returning: isAllowed)
            }
        }
    }

    private func saveImage(_ image: UIImage) async -> Result<Void, Error> {
        await withCheckedContinuation { continuation in
            GalleryManager.shared.saveToPhotosInGallery(image: image) { isSuccess, message in
                if isSuccess {
                    continuation.resume(returning: .success(()))
                } else {
                    continuation.resume(
                        returning: .failure(CommunityInteractionError.saveFailed(message))
                    )
                }
            }
        }
    }

    private func showToast(message: String) {
        toastTask?.cancel()
        withAnimation(.easeInOut(duration: 0.2)) {
            toastMessage = message
        }

        toastTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            guard !Task.isCancelled else { return }
            withAnimation(.easeInOut(duration: 0.2)) {
                toastMessage = nil
            }
        }
    }
}

private enum CommunityCounterAction {
    case love
    case share
    case download
}

#if canImport(UIKit)
import UIKit
#endif

private enum CommunityInteractionError: LocalizedError {
    case postNotFound
    case imageUnavailable
    case photoAccessDenied
    case saveFailed(String)

    var errorDescription: String? {
        switch self {
        case .postNotFound:
            return "Post not found."
        case .imageUnavailable:
            return "Image is unavailable."
        case .photoAccessDenied:
            return "Photo access is required to save the image."
        case .saveFailed(let message):
            return message
        }
    }
}
