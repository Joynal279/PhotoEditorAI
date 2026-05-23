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

public enum APIHTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case del = "DELETE"
}

public enum HTTPHeaderField: String {
    case authorization = "Authorization"
    case contentType = "Content-Type"
    case acceptType = "Accept"
    case acceptEncoding = "Accept-Encoding"
    case accessToken = "accesstoken"
    case acceptLanguage = "Accept-Language"
}

public enum Scheme : String {
    case https
    case http
}

public protocol APIRouter {
    
    var base : String {get}
    
    var scheme : Scheme? { get }
    
    var path: String { get}
    
    var commonPath: String { get }
    
    var timeOutInterval: Double? { get }
    
    var params: Dictionary<String,String>? { get}
    
    var body: Dictionary<String,String>? { get}
    
    var method: APIHTTPMethod { get}
    
    var headers: Dictionary<String,String>? { get}
    
    var cachePolicy: URLRequest.CachePolicy? { get }
}

extension APIRouter {
    
    var baseURL: URL? {
        return URL(string: self.base)
    }
    
    var finalURL: URL? {
        
        guard let baseURL else { return nil}
        
        var components = URLComponents()
        components.scheme = self.scheme?.rawValue ?? "https"
        components.host = base
        components.path = "\(commonPath)\(path)"
        
        if let _param = params {
            components.queryItems = _param.sorted(by: { $0.0 < $1.0 }).map { URLQueryItem(name: $0, value: $1) }
        }
        
        guard let url = components.url else {
            return nil
        }
        
        if components.path.isEmpty && components.queryItems?.count ?? 0 == 0  {
            return baseURL
        }
    
        return url
    }
    
    var urlRequest: URLRequest? {
        guard let url = finalURL else { return  nil}
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.timeoutInterval = timeOutInterval ?? 30.0
        headers?.forEach({ urlRequest.addValue($1, forHTTPHeaderField: $0) })
        if let cachePolicy = self.cachePolicy{
            urlRequest.cachePolicy = cachePolicy
        }
        if let body = self.body {
            let httpBody = try? JSONSerialization.data(withJSONObject: body, options: [.fragmentsAllowed])
            urlRequest.httpBody = httpBody
        }
        return urlRequest
    }
}
