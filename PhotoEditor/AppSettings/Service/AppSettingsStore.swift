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

protocol AppSettingsStoring {
    func store(_ settings: AppSettingsData)
}

struct AppConstantSettingsStore: AppSettingsStoring {
    func store(_ settings: AppSettingsData) {
        AppConstant.appSettingsID = settings.id
        AppConstant.coinPerRequest = settings.coinPerRequest
        AppConstant.premiumUserInitialCoin = settings.premiumUserInitialCoin
        AppConstant.imageGenerateModelName = settings.imageGenerateModelName
        AppConstant.imageEditLow1KCoin = settings.imageEditData.low1KCoin
        AppConstant.imageEditMedium1KCoin = settings.imageEditData.medium1KCoin
        AppConstant.imageEditHigh1KCoin = settings.imageEditData.high1KCoin
        AppConstant.imageEditLow2KCoin = settings.imageEditData.low2KCoin
        AppConstant.imageEditMedium2KCoin = settings.imageEditData.medium2KCoin
        AppConstant.imageEditHigh2KCoin = settings.imageEditData.high2KCoin
        AppConstant.imageEditLow4KCoin = settings.imageEditData.low4KCoin
        AppConstant.imageEditMedium4KCoin = settings.imageEditData.medium4KCoin
        AppConstant.imageEditHigh4KCoin = settings.imageEditData.high4KCoin
        AppConstant.imageGenerateLow1KCoin = settings.imageGenerateData.low1KCoin
        AppConstant.imageGenerateMedium1KCoin = settings.imageGenerateData.medium1KCoin
        AppConstant.imageGenerateHigh1KCoin = settings.imageGenerateData.high1KCoin
        AppConstant.imageGenerateLow2KCoin = settings.imageGenerateData.low2KCoin
        AppConstant.imageGenerateMedium2KCoin = settings.imageGenerateData.medium2KCoin
        AppConstant.imageGenerateHigh2KCoin = settings.imageGenerateData.high2KCoin
        AppConstant.imageGenerateLow4KCoin = settings.imageGenerateData.low4KCoin
        AppConstant.imageGenerateMedium4KCoin = settings.imageGenerateData.medium4KCoin
        AppConstant.imageGenerateHigh4KCoin = settings.imageGenerateData.high4KCoin
    }
}
