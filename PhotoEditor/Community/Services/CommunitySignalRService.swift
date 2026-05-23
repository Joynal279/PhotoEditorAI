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
//  CommunitySignalRService.swift
//  PhotoEditor
//

import Foundation
import UIKit
import SignalRClient

@MainActor
protocol CommunitySignalRServiceProtocol: AnyObject {
    var totalConnectedUsers: Int { get }
    var onTotalConnectedUsersChange: ((Int) -> Void)? { get set }
    func start() async
    func stop() async
}

@MainActor
final class CommunitySignalRService: CommunitySignalRServiceProtocol {

    static let shared = CommunitySignalRService()

    private(set) var totalConnectedUsers: Int = 0
    var onTotalConnectedUsersChange: ((Int) -> Void)?

    private var connection: HubConnection?
    private let hubURL: String
    private var isStarting: Bool = false
    private var lifecycleObservers: [NSObjectProtocol] = []

    init(hubURL: String = "baseURL/AIImageEditorHub") {
        self.hubURL = hubURL
        registerForLifecycleEvents()
    }

    deinit {
        lifecycleObservers.forEach { NotificationCenter.default.removeObserver($0) }
    }

    func start() async {
        guard connection == nil, !isStarting else { return }
        isStarting = true
        defer { isStarting = false }

        let connection = HubConnectionBuilder()
            .withUrl(url: hubURL)
            .withAutomaticReconnect()
            .build()

        await connection.on("ReceiveTotalConnectedUsers") { [weak self] (count: Int) in
            Task { @MainActor in
                guard let self else { return }
                self.totalConnectedUsers = count
                self.onTotalConnectedUsersChange?(count)
            }
        }

        do {
            try await connection.start()
            self.connection = connection
            await fetchInitialTotalConnectedUsers(connection: connection)
        } catch {
            #if DEBUG
            print("SignalR connection failed: \(error)")
            #endif
        }
    }

    func stop() async {
        guard let connection else { return }
        await connection.stop()
        self.connection = nil
    }

    private func fetchInitialTotalConnectedUsers(connection: HubConnection) async {
        do {
            let count: Int = try await connection.invoke(method: "GetTotalConnectedUsers")
            totalConnectedUsers = count
            onTotalConnectedUsersChange?(count)
        } catch {
            #if DEBUG
            print("SignalR initial users fetch failed: \(error)")
            #endif
        }
    }

    private func registerForLifecycleEvents() {
        let willTerminate = NotificationCenter.default.addObserver(
            forName: UIApplication.willTerminateNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                await self?.stop()
            }
        }

        let didEnterBackground = NotificationCenter.default.addObserver(
            forName: UIApplication.didEnterBackgroundNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                await self?.stop()
            }
        }

        let willEnterForeground = NotificationCenter.default.addObserver(
            forName: UIApplication.willEnterForegroundNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                await self?.start()
            }
        }

        lifecycleObservers = [willTerminate, didEnterBackground, willEnterForeground]
    }
}
