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
//  AIEditRepository.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/7/26.
//

import Foundation

public enum NetworkError : Error {
    case dataNotFound
    case internalServerError
    case httpResponseNotFound
    case decodingError
    case error(error: Error?)
    case urlRequestNotFound
    case invalidServerResponse
    case noInternet
    case serverError
    case noContentFound
    case clientError
    case redirectURL
    case invalidInput
    case timedOut
    case tooManyAttempts
    case tooManyRequest(response: HTTPURLResponse)
}

public protocol RequestManager {
    func perform<T: Decodable>(_ urlRouter: APIRouter) async throws -> T
}

public final class APIRequestManager: RequestManager {
    private let apiManager: NetworkManagerAPI
    private let parser: DataParserProtocol
    
    public init(
    ) {
        self.apiManager = NetworkDefaultManager()
        self.parser =  DataParser()
    }
    
    public func perform<T: Decodable>(_ urlRouter: APIRouter) async throws -> T {
        do {
            let data = try await apiManager.perform(urlRouter)
            let decoded: T = try parser.parse(data: data)
            return decoded
        }catch let error {
            throw error
        }
    }
}

fileprivate protocol NetworkManagerAPI {
    func perform(_ request: APIRouter) async throws -> Data
}

fileprivate class NetworkDefaultManager: NetworkManagerAPI {
    
    private let urlSession: URLSession
    
    init(urlSession: URLSession = URLSession.shared) {
        self.urlSession = urlSession
    }
    
    public func perform(_ router: APIRouter) async throws -> Data {
        guard let request = router.urlRequest else {
            throw NetworkError.urlRequestNotFound
        }

        do {

            let (data, response) = try await urlSession.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else { throw NetworkError.httpResponseNotFound}

            switch httpResponse.statusCode {

            case 200:
                return data
            case 204:
                throw NetworkError.noContentFound
            case 422:
                throw NetworkError.invalidInput
            case 429:
                throw NetworkError.tooManyAttempts
            case 500:
                throw NetworkError.internalServerError
            default:
                throw NetworkError.invalidServerResponse
            }

        } catch let error {
            if let url_error = error as? URLError {
                switch url_error.code {
                case .notConnectedToInternet:
                    throw NetworkError.noInternet
                case .timedOut:
                    throw NetworkError.timedOut
                default:
                    throw NetworkError.error(error: url_error)
                }
            } else if let networkError = error as? NetworkError {
                throw networkError
            } else {
                throw NetworkError.error(error: error as NSError)
            }
        }
    }
    
}

