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

@MainActor
final class AppSettingsViewModel: ObservableObject {
    @Published private(set) var isLoading: Bool = true
    @Published private(set) var didLoadSuccessfully: Bool = false
    @Published var errorMessage: String?

    private let repository: AppSettingsRepositoryProtocol
    private let settingsStore: AppSettingsStoring

    init(
        repository: AppSettingsRepositoryProtocol = AppSettingsRepository(),
        settingsStore: AppSettingsStoring = AppConstantSettingsStore()
    ) {
        self.repository = repository
        self.settingsStore = settingsStore
    }

    func loadSettingsIfNeeded() async {
        guard !didLoadSuccessfully else { return }
        await loadSettings()
    }

    func retryLoading() async {
        await loadSettings()
    }

    private func loadSettings() async {
        isLoading = true
        errorMessage = nil

        do {
            let settings = try await repository.fetchSettings()
            settingsStore.store(settings)
            didLoadSuccessfully = true
        } catch {
            didLoadSuccessfully = false
            errorMessage = "Please connect with internet. \nNeed initial configuration setup."
        }

        isLoading = false
    }
}
