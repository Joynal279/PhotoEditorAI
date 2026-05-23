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
//  HomeView.swift
//  PhotoEditor
//

import SwiftUI
import PhotosUI
import RevenueCatUI

struct HomeView: View {
    
    @StateObject private var homeVM = HomeVM()
    @StateObject private var trendingVideoPlayer = TrendingVideoPlayerService(resourceName: "420_2", fileExtension: "mp4")
    @StateObject private var trendingTopRightVideoPlayer = TrendingVideoPlayerService(resourceName: "420_2", fileExtension: "mp4")
    @StateObject private var trendingBottomRightVideoPlayer = TrendingVideoPlayerService(resourceName: "420_2", fileExtension: "mp4")
    @Environment(\.isTabActive) private var isTabActive
    // Stop work when the app backgrounds.
    @Environment(\.scenePhase) private var scenePhase
    // Whether the trending mosaic is currently on-screen in the scroll
    // view. Allocating + decoding video only while visible.
    @State private var isTrendingSectionVisible = false
    
    @State private var currentSlide: Int = 0
    private let slides = ["top_slider_5", "top_slider_5", "top_slider_5", "top_slider_5", "top_slider_5", "top_slider_5"]
    private let slideTimer = Timer.publish(every: 5, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Color.theme._000606.ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: .heightRatio(0)) {
                    heroSlider
                    quickActionsRow
                    trendingSection
                    Color.clear.frame(height: 12)
                }
            }
            
        }
        .ignoresSafeArea(edges: .top)
        .onAppear {
            homeVM.loadCoinBalance()
            syncTrendingPlayback()
        }
        .onDisappear {
            // Fully tear down when Home leaves the navigation stack so
            // memory and decoder work return to zero.
            releaseTrendingVideos()
        }
        .onChange(of: isTabActive) { _, _ in
            syncTrendingPlayback()
        }
        .onChange(of: scenePhase) { _, _ in
            syncTrendingPlayback()
        }
        .onChange(of: isTrendingSectionVisible) { _, _ in
            syncTrendingPlayback()
        }
        .onReceive(slideTimer) { _ in
            withAnimation(.easeInOut(duration: 0.5)) {
                currentSlide = (currentSlide + 1) % slides.count
            }
        }
    }
}

// MARK: - Trending video lifecycle
private extension HomeView {
    /// Single source of truth for whether the trending players should be
    /// running right now. Driven by: tab active state, scene phase, and
    /// scroll visibility of the trending section.
    var shouldPlayTrendingVideos: Bool {
        isTabActive && scenePhase == .active && isTrendingSectionVisible
    }
    
    /// Called from every lifecycle hook. Plays or releases the trending
    /// players to match `shouldPlayTrendingVideos`. Releasing (vs. just
    /// pausing) means hidden tabs / backgrounded app cost ~0 RAM and CPU
    /// for these players; re-entry rebuilds them lazily in a frame or two.
    func syncTrendingPlayback() {
        if shouldPlayTrendingVideos {
            playTrendingVideos()
        } else {
            releaseTrendingVideos()
        }
    }
    
    func playTrendingVideos() {
        trendingVideoPlayer.play()
        trendingTopRightVideoPlayer.play()
        trendingBottomRightVideoPlayer.play()
    }
    
    func releaseTrendingVideos() {
        trendingVideoPlayer.release()
        trendingTopRightVideoPlayer.release()
        trendingBottomRightVideoPlayer.release()
    }
}

// MARK: - Sections
private extension HomeView {
    
    var heroSlider: some View {
        GeometryReader { proxy in
            let minY = proxy.frame(in: .global).minY
            let baseHeight: CGFloat = .heightRatio(400)
            let stretch = max(0, minY)
            let height = baseHeight + stretch
            
            TabView(selection: $currentSlide) {
                ForEach(0..<slides.count, id: \.self) { index in
                    Image(slides[index])
                        .resizable()
                        .scaledToFill()
                        .frame(width: proxy.size.width, height: height)
                        .clipped()
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(width: proxy.size.width, height: height)
            .offset(y: -stretch)
            .overlay(alignment: .bottomLeading) {
                
            }
            .overlay(alignment: .bottomTrailing) {
                
            }
        }
        .frame(height: .heightRatio(400))
    }
    
    var slideDots: some View {
        HStack(spacing: 6) {
            ForEach(0..<slides.count, id: \.self) { index in
                Circle()
                    .fill(index == currentSlide ? Color.theme._C35656 : Color.white.opacity(0.4))
                    .frame(width: 6, height: 6)
            }
        }
    }
    
    var quickActionsRow: some View {
        
        VStack(spacing: 0) {
            
            aigenSection
            
            HStack(spacing: 10) {
                primaryActionCard(title: .localized(.homePhotoEdit), systemIcon: "photo") {
                    
                }
                primaryActionCard(title: .localized(.homePhotoEdit), systemIcon: "photo") {
                    
                }
                primaryActionCard(title: .localized(.homePhotoEdit), systemIcon: "photo") {
                    
                }
            }
            .frame(height: 96)
            .padding(.horizontal, 16)
        }
        .offset(y: -.heightRatio(130))
    }
    
    var aigenSection: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(.homeAIGen)
                    .font(Fonts.Poppins(size: 28).bold)
                    .foregroundStyle(Color.theme._FFFFFF)
                slideDots
            }
            .padding(.leading, .leadingRatio(30))
            .padding(.bottom, -.bottomRatio(30))
            
            Spacer()
            
            Button(action: {
                ///
            }) {
                Text(.homeTry)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial, in: Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.4), lineWidth: 1))
            }
            .padding(.trailing, -.trailingRatio(30))
            .padding(.bottom, -.bottomRatio(30))
        }
    }
    
    
    func primaryActionCard(title: String, systemIcon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: systemIcon)
                    .font(.system(size: 22, weight: .regular))
                    .foregroundStyle(Color.theme._FFFFFF)
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color.theme._FFFFFF)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.theme._C35656)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }
    
    var trendingSection: some View {
        VStack(spacing: 14) {
            HStack {
                Text(.homeTrending)
                    .font(Fonts.Roboto(size: 20).bold)
                    .foregroundStyle(Color.theme._FFFFFF)
                Spacer()
                Button(action: {
                    ///
                }) {
                    HStack(spacing: 4) {
                        Text(.homeSeeAll)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(Color.theme._FFFFFF)
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Color.theme._FFFFFF)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .overlay(Capsule().stroke(Color.white.opacity(0.4), lineWidth: 1))
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 16)
            
            trendingMosaic
                .padding(.horizontal, 16)
                .onAppear { isTrendingSectionVisible = true }
                .onDisappear { isTrendingSectionVisible = false }
        }
        .padding(.top, -.heightRatio(103))
    }
    
    var trendingMosaic: some View {
        let trending = ["slider_2", "slider_3", "slider_4", "slider_5", "slider_6", "slider_1"]
        
        return GeometryReader { geo in
            let spacing: CGFloat = 10
            let totalWidth = geo.size.width
            
            // Each small square size (3 columns layout)
            let smallSize = (totalWidth - (spacing * 2)) / 3
            let largeTileSize = smallSize * 2 + spacing
            
            VStack(spacing: spacing) {
                // Top section
                HStack(alignment: .top, spacing: spacing) {
                    // Big left (2 rows height)
                    trendingVideoTile
                        .frame(width: largeTileSize, height: largeTileSize)
                    
                    // Right stacked 3 items
                    VStack(spacing: spacing) {
                        trendingVideoTile(
                            playerService: trendingTopRightVideoPlayer,
                            fallbackImageName: trending[1]
                        )
                        .frame(height: smallSize)
                        
                        trendingVideoTile(
                            playerService: trendingBottomRightVideoPlayer,
                            fallbackImageName: trending[2]
                        )
                        .frame(height: smallSize)
                    }
                    .frame(width: smallSize)
                }
            }
        }
        .frame(height: ((UIScreen.main.bounds.width - 32 - 20) / 3 * 2) + 10)
    }
    
    func trendingTile(_ name: String) -> some View {
        Image(name)
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
    
    func trendingVideoTile(
        playerService: TrendingVideoPlayerService,
        fallbackImageName: String
    ) -> some View {
        ZStack {
            if playerService.player != nil {
                TrendingLoopingVideoView(player: playerService.player)
            } else {
                Image(fallbackImageName)
                    .resizable()
                    .scaledToFill()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
    
    var trendingVideoTile: some View {
        trendingVideoTile(
            playerService: trendingVideoPlayer,
            fallbackImageName: "slider_2"
        )
    }
}


//MARK: - PREVIEWS
#Preview {
    HomeView()
}
