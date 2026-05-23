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

protocol AppSettingsRepositoryProtocol {
    func fetchSettings() async throws -> AppSettingsData
}

actor AppSettingsRepository: AppSettingsRepositoryProtocol {
    private let requestManager: RequestManager
    private var cachedSettings: AppSettingsData?
    private var fetchTask: Task<AppSettingsData, Error>?

    init(requestManager: RequestManager = APIRequestManager()) {
        self.requestManager = requestManager
    }

    func fetchSettings() async throws -> AppSettingsData {
        if let cachedSettings {
            return cachedSettings
        }

        if let fetchTask {
            return try await fetchTask.value
        }

        let task = Task<AppSettingsData, Error> {
            let response: AppSettingsResponse = try await requestManager.perform(AppSettingsApiRouter.fetch)

            guard response.statusCode == 200 else {
                throw NetworkError.invalidServerResponse
            }

            return response.data
        }
        fetchTask = task

        do {
            let settings = try await task.value
            cachedSettings = settings
            fetchTask = nil
            return settings
        } catch {
            fetchTask = nil
            throw error
        }
    }
}
