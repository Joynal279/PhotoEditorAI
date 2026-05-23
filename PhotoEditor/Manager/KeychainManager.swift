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
//  KeychainManager.swift
//  PhotoEditor
//

import Foundation
import Security

protocol KeychainManaging {
    func save<T: Codable>(_ value: T, for key: String) throws
    func update<T: Codable>(_ value: T, for key: String) throws
    func value<T: Codable>(for key: String, as type: T.Type) throws -> T?
    func removeValue(for key: String) throws
    func containsValue(for key: String) -> Bool
    func setCoins(_ coins: Int, for deviceID: String) throws
    func updateCoins(for deviceID: String, using transform: (Int) -> Int) throws -> Int
    func coins(for deviceID: String) throws -> Int
}

final class KeychainManager: KeychainManaging {
    static let shared = KeychainManager()

    private let service: String
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init(
        service: String = Bundle.main.bundleIdentifier ?? "PhotoEditor.Keychain",
        encoder: JSONEncoder = JSONEncoder(),
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.service = service
        self.encoder = encoder
        self.decoder = decoder
    }

    func save<T: Codable>(_ value: T, for key: String) throws {
        let data = try encoder.encode(value)
        let query = makeBaseQuery(for: key)

        let status = SecItemCopyMatching(query as CFDictionary, nil)
        switch status {
        case errSecSuccess:
            try update(data, for: key)
        case errSecItemNotFound:
            var addQuery = query
            addQuery[kSecValueData as String] = data
            let addStatus = SecItemAdd(addQuery as CFDictionary, nil)
            try validate(status: addStatus)
        default:
            try validate(status: status)
        }
    }

    func update<T: Codable>(_ value: T, for key: String) throws {
        let data = try encoder.encode(value)
        try update(data, for: key)
    }

    func value<T: Codable>(for key: String, as type: T.Type) throws -> T? {
        var query = makeBaseQuery(for: key)
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)

        switch status {
        case errSecSuccess:
            guard let data = item as? Data else { return nil }
            return try decoder.decode(type, from: data)
        case errSecItemNotFound:
            return nil
        default:
            try validate(status: status)
            return nil
        }
    }

    func removeValue(for key: String) throws {
        let status = SecItemDelete(makeBaseQuery(for: key) as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            try validate(status: status)
            return
        }
    }

    func containsValue(for key: String) -> Bool {
        var query = makeBaseQuery(for: key)
        query[kSecReturnData as String] = false
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        let status = SecItemCopyMatching(query as CFDictionary, nil)
        return status == errSecSuccess
    }

    func setCoins(_ coins: Int, for deviceID: String) throws {
        try save(coins, for: coinsKey(for: deviceID))
    }

    func updateCoins(for deviceID: String, using transform: (Int) -> Int) throws -> Int {
        let currentCoins = try coins(for: deviceID)
        let updatedCoins = max(0, transform(currentCoins))
        try update(updatedCoins, for: coinsKey(for: deviceID))
        return updatedCoins
    }

    func coins(for deviceID: String) throws -> Int {
        try value(for: coinsKey(for: deviceID), as: Int.self) ?? 0
    }
}

private extension KeychainManager {
    func makeBaseQuery(for key: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
        ]
    }

    func update(_ data: Data, for key: String) throws {
        let attributesToUpdate = [kSecValueData as String: data]
        let status = SecItemUpdate(
            makeBaseQuery(for: key) as CFDictionary,
            attributesToUpdate as CFDictionary
        )

        switch status {
        case errSecSuccess:
            return
        case errSecItemNotFound:
            var addQuery = makeBaseQuery(for: key)
            addQuery[kSecValueData as String] = data
            let addStatus = SecItemAdd(addQuery as CFDictionary, nil)
            try validate(status: addStatus)
        default:
            try validate(status: status)
        }
    }

    func coinsKey(for deviceID: String) -> String {
        "coins.\(deviceID)"
    }

    func validate(status: OSStatus) throws {
        guard status == errSecSuccess else {
            throw KeychainError(status: status)
        }
    }
}

struct KeychainError: LocalizedError {
    let status: OSStatus

    var errorDescription: String? {
        if let message = SecCopyErrorMessageString(status, nil) as String? {
            return message
        }
        return "Keychain operation failed with status \(status)."
    }
}

///`Uses example code`

/*
 // Save initial coins
 try? KeychainManager.shared.setCoins(1000, for: deviceID)

 // Read coins
 let coins = try? KeychainManager.shared.coins(for: deviceID)

 // Update coins
 let updatedCoins = try? KeychainManager.shared.updateCoins(for: deviceID) { current in
     current + 250
 }
 */

/*
 try? KeychainManager.shared.save("john@example.com", for: "user.email")

 let email = try? KeychainManager.shared.value(for: "user.email", as: String.self)

 try? KeychainManager.shared.update("new@example.com", for: "user.email")
 */
