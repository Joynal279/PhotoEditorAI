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

//  TrendingVideoPlayerService.swift
//  PhotoEditor
//
//  Lazy, releasable AVPlayer wrapper for the trending mosaic tiles on Home.
//
//  Why this exists:
//  - HomeView lives inside a tab bar that hides tabs via opacity (not
//    destruction), so `.onDisappear` never fires on tab switch. Without an
//    explicit release path, three AVQueuePlayer + AVPlayerLooper instances
//    would keep decoding frames behind hidden tabs — measurable battery,
//    CPU and thermal cost.
//  - The service starts with no player allocated. `play()` lazily prepares
//    the AVQueuePlayer + AVPlayerLooper. `release()` tears them down
//    completely so memory drops back to ~zero. Re-entry to Home calls
//    `play()` and the player is recreated in a frame or two.
//

import AVFoundation
import Combine
import SwiftUI

final class TrendingVideoPlayerService: ObservableObject {

    /// Active queue player. `nil` while torn down. Observers (the SwiftUI
    /// view layer) react to nil/non-nil transitions to swap between
    /// fallback image and live video.
    @Published private(set) var player: AVQueuePlayer?

    private let resourceName: String
    private let fileExtension: String
    private let bundle: Bundle
    private var playerLooper: AVPlayerLooper?

    init(resourceName: String, fileExtension: String, bundle: Bundle = .main) {
        self.resourceName = resourceName
        self.fileExtension = fileExtension
        self.bundle = bundle
    }

    deinit {
        // Best-effort sync cleanup. The class is normally torn down via
        // `release()` before deinit, but cover the path where the owning
        // view simply goes away.
        player?.pause()
        playerLooper = nil
    }

    // MARK: - Lifecycle

    /// Lazily create the player and start playback. Idempotent — if the
    /// player already exists and is paused, simply resumes; if it does not
    /// exist yet, builds it first.
    func play() {
        preparePlayerIfNeeded()
        player?.play()
    }

    /// Stop playback but keep the player allocated. Use for short
    /// transitions where we expect to resume quickly (e.g. presenting a
    /// modal over Home).
    func pause() {
        player?.pause()
    }

    /// Stop playback and tear down the player completely so its memory,
    /// decoder, and any background work are released. Use when the view
    /// is genuinely off-screen (tab switched away, app backgrounded for
    /// long, trending section scrolled out of sight).
    func release() {
        player?.pause()
        player?.removeAllItems()
        playerLooper = nil
        player = nil
    }

    // MARK: - Internals

    private func preparePlayerIfNeeded() {
        guard player == nil else { return }
        guard let url = bundle.url(forResource: resourceName, withExtension: fileExtension) else {
            return
        }

        let item = AVPlayerItem(url: url)
        let queuePlayer = AVQueuePlayer()
        queuePlayer.isMuted = true
        queuePlayer.actionAtItemEnd = .none

        // Local short clip: don't stall waiting on the buffer — start
        // immediately. This makes returning to Home feel instant.
        queuePlayer.automaticallyWaitsToMinimizeStalling = false

        // Battery: trending videos are background eye-candy, never the
        // user's focus, so don't keep the display awake for them.
        queuePlayer.preventsDisplaySleepDuringVideoPlayback = false

        // Gap-free loop without re-queuing on each end-of-item.
        playerLooper = AVPlayerLooper(player: queuePlayer, templateItem: item)
        player = queuePlayer
    }
}

// MARK: - SwiftUI wrapper

struct TrendingLoopingVideoView: UIViewRepresentable {
    let player: AVQueuePlayer?

    func makeUIView(context: Context) -> PlayerContainerView {
        let view = PlayerContainerView()
        view.playerLayer.videoGravity = .resizeAspectFill
        view.playerLayer.player = player
        return view
    }

    func updateUIView(_ uiView: PlayerContainerView, context: Context) {
        // Only swap the player when it actually changes — avoids the
        // layer dropping its current frame on every SwiftUI redraw.
        if uiView.playerLayer.player !== player {
            uiView.playerLayer.player = player
        }
    }

    static func dismantleUIView(_ uiView: PlayerContainerView, coordinator: Coordinator) {
        // Detach the player when the view is removed from the hierarchy so
        // the layer doesn't hold onto a paused player.
        uiView.playerLayer.player = nil
    }
}

final class PlayerContainerView: UIView {
    override static var layerClass: AnyClass {
        AVPlayerLayer.self
    }

    var playerLayer: AVPlayerLayer {
        layer as! AVPlayerLayer
    }
}
