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
//  CommunityView.swift
//  PhotoEditor
//

import SwiftUI

struct CommunityView: View {
    private struct RetryPresentation: Identifiable, Hashable {
        let id: String
        let prompt: String
        let imageName: String?
        let imageURLString: String?
    }

    @StateObject private var viewModel = CommunityViewModel()
    @StateObject private var internetManager = InternetManager.shared
    @State private var isNewPostPresented = false
    @State private var presentedAuthor: CommunityAuthor? = nil
    @State private var retryPresentation: RetryPresentation? = nil

    var body: some View {
        ZStack {
            Color.theme._000606.ignoresSafeArea()
            backgroundGlow

            VStack(spacing: .heightRatio(12)) {
                feed
            }
        }
        .overlay(alignment: .top) {
            if let toastMessage = viewModel.toastMessage {
                CommunityToastView(message: toastMessage)
                    .padding(.top, .heightRatio(16))
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .task {
            viewModel.loadInitialDataIfNeeded()
            viewModel.startActiveUsersTracking()
        }
    }

    private var feed: some View {
        ScrollView(.vertical, showsIndicators: false) {
            if !internetManager.isConnected && viewModel.posts.isEmpty {
                noInternetState
            } else if let errorMessage = viewModel.errorMessage, viewModel.posts.isEmpty {
                errorState(message: errorMessage)
            } else if viewModel.isLoading && viewModel.posts.isEmpty {
                centeredLoader
            } else if viewModel.posts.isEmpty {
                emptyState
            } else {
                LazyVStack(spacing: .heightRatio(14)) {
                    ForEach(viewModel.posts) { post in
                        EmptyView()
                    }
                }
            }
        }
        .overlay {
            if viewModel.isLoading && !viewModel.posts.isEmpty {
                centeredLoader
            }
        }
        .padding(.horizontal, .leadingRatio(16))
        .padding(.bottom, .heightRatio(0))
    }

    private var backgroundGlow: some View {
        RadialGradient(
            colors: [
                Color.theme._C35656.opacity(0.22),
                Color.theme._C35656.opacity(0.0)
            ],
            center: .topLeading,
            startRadius: 0,
            endRadius: .widthRatio(420)
        )
        .ignoresSafeArea()
    }

    private var noInternetState: some View {
        VStack(spacing: .heightRatio(14)) {
            AppLottieView(animationName: "NoInternet")
                .frame(width: .widthRatio(210), height: .widthRatio(210))
                .allowsHitTesting(false)

            Text(.commonNoInternet)
                .font(.system(size: .heightRatio(15), weight: .semibold))
                .foregroundStyle(Color.theme._FFFFFF)
        }
        .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height * 0.55)
    }

    private var centeredLoader: some View {
        AppLottieView(animationName: "loaderLottie")
            .frame(width: .widthRatio(240), height: .widthRatio(240))
            .allowsHitTesting(false)
            .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height * 0.55)
    }

    private var emptyState: some View {
        VStack(spacing: .heightRatio(0)) {
            AppLottieView(animationName: "emptyData")
                .frame(width: .widthRatio(210), height: .widthRatio(234))
                .allowsHitTesting(false)

            Text(.commonDataNotAvailable)
                .font(.system(size: .heightRatio(14), weight: .medium))
                .foregroundStyle(Color.theme._99989F)
        }
        .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height * 0.55)
    }

    private func errorState(message: String) -> some View {
        VStack(spacing: .heightRatio(14)) {
            AppLottieView(animationName: "NoInternet")
                .frame(width: .widthRatio(210), height: .widthRatio(210))
                .allowsHitTesting(false)

            Text(message)
                .font(.system(size: .heightRatio(13), weight: .medium))
                .foregroundStyle(Color.theme._99989F)
                .multilineTextAlignment(.center)

            Button(action: viewModel.retryLoading) {
                Text(.commonTryAgain)
                    .font(.system(size: .heightRatio(14), weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
                    .frame(height: .heightRatio(44))
                    .frame(minWidth: .widthRatio(132))
                    .padding(.horizontal, .leadingRatio(18))
                    .background(Color.theme._C35656)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height * 0.55)
    }
}

#Preview {
    CommunityView()
}

private struct CommunityToastView: View {
    let message: String

    var body: some View {
        Text(message)
            .font(.system(size: .heightRatio(13), weight: .semibold))
            .foregroundStyle(Color.theme._FFFFFF)
            .padding(.horizontal, .leadingRatio(16))
            .padding(.vertical, .heightRatio(10))
            .background(Color.black.opacity(0.85), in: Capsule())
            .overlay(Capsule().stroke(Color.white.opacity(0.12), lineWidth: 1))
            .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 4)
    }
}
