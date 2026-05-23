//
/**
// Copyright (c) 2024 Joynal Abedin. All rights reserved.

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

// This `Fonts.swift` file created on 27/10/24 AT 10:36 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI

//MARK: - Enum
enum Fonts {
    
    case Poppins(size: CGFloat)
    case Roboto(size: CGFloat)
    case SairaStencilOne(size: CGFloat)
    
    var regular: Font {
        switch self {
        case .Poppins(let size):
            return .custom("Poppins-Regular", fixedSize: size)
        case .Roboto(let size):
            return .custom("Roboto-Regular", fixedSize: size)
        case .SairaStencilOne(let size):
            return .custom("SairaStencilOne-Regular", fixedSize: size)
        }
    }
    
    var medium: Font {
        switch self {
        case .Poppins(let size):
            return .custom("Poppins-Medium", fixedSize: size)
        case .Roboto(let size):
            return .custom("Roboto-Medium", fixedSize: size)
        case .SairaStencilOne(let size):
            return .custom("SairaStencilOne-Regular", fixedSize: size)
        }
    }
    
    var semiBold: Font {
        switch self {
        case .Poppins(let size):
            return .custom("Poppins-SemiBold", fixedSize: size)
        case .Roboto(let size):
            return .custom("Roboto-SemiBold", fixedSize: size)
        case .SairaStencilOne(let size):
            return .custom("SairaStencilOne-Regular", fixedSize: size)
        }
    }
    
    var bold: Font {
        switch self {
        case .Poppins(let size):
            return .custom("Poppins-Bold", fixedSize: size)
        case .Roboto(let size):
            return .custom("Roboto-Bold", fixedSize: size)
        case .SairaStencilOne(let size):
            return .custom("SairaStencilOne-Regular", fixedSize: size)
        }
    }
}

