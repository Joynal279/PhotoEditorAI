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

import SwiftUI

@MainActor
struct AppSettingsView: View {
    @StateObject private var viewModel: AppSettingsViewModel
    @State private var isContentVisible: Bool = false

    private let onFinished: () -> Void

    init(onFinished: @escaping () -> Void) {
        _viewModel = StateObject(wrappedValue: AppSettingsViewModel())
        self.onFinished = onFinished
    }

    var body: some View {
        ZStack {
            Color.black
                .opacity(0.8)
                .opacity(isContentVisible ? 1 : 0)
                .ignoresSafeArea()

            contentView
                .opacity(isContentVisible ? 1 : 0)
        }
        .presentationBackground(Color.clear)
        .interactiveDismissDisabled()
        .task {
            withAnimation(.easeInOut(duration: 0.25)) {
                isContentVisible = true
            }

            await performInitialLoad()
        }
    }

    @ViewBuilder
    private var contentView: some View {
        if viewModel.isLoading {
            AppLottieView(animationName: "loaderLottie")
                .frame(width: .widthRatio(200), height: .widthRatio(200))
                .allowsHitTesting(false)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        } else {
            if !InternetManager.shared.isConnected && viewModel.errorMessage != nil {
                retryStateView
                    .padding(.horizontal, .widthRatio(24))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            }
        }
    }

    private var retryStateView: some View {
        VStack(spacing: .heightRatio(20)) {
            Text(viewModel.errorMessage ?? "Please connect with internet. \nNeed initial configuration setup.")
                .font(.system(size: .heightRatio(16), weight: .medium))
                .foregroundStyle(Color.theme._FFFFFF)
                .multilineTextAlignment(.center)

            Button(action: {
                Task {
                    await retryFetch()
                }
            }) {
                Text("Retry")
                    .font(.system(size: .heightRatio(16), weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, .heightRatio(14))
                    .background(Color.theme._C35656)
                    .clipShape(RoundedRectangle(cornerRadius: .widthRatio(14), style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, .widthRatio(20))
    }

    private func performInitialLoad() async {
        await viewModel.loadSettingsIfNeeded()

        if viewModel.didLoadSuccessfully {
            await dismissView()
        }
    }

    private func retryFetch() async {
        await viewModel.retryLoading()

        if viewModel.didLoadSuccessfully {
            await dismissView()
        }
    }

    private func dismissView() async {
        withAnimation(.easeInOut(duration: 0.25)) {
            isContentVisible = false
        }

        try? await Task.sleep(nanoseconds: 250_000_000)
        onFinished()
    }
}

#Preview {
    AppSettingsView(onFinished: {})
}
