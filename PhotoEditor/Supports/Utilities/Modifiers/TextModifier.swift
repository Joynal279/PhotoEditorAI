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

// This `TextModifier.swift` file created on 27/10/24 AT 10:25 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI

///Text `modifier`
struct TextModifier: ViewModifier {
    
    let multiTextAlignment: TextAlignment
    let font: Font
    let foregroundStyle: Color
    let lineLimit: Int
    
    func body(content: Content) -> some View {
        content
            .multilineTextAlignment(multiTextAlignment)
            .font(font)
            .foregroundColor(foregroundStyle)
            .lineLimit(lineLimit)
    }
}

///View extension
extension View {
    
    func textVM(
        multiTextAlignment: TextAlignment,
        font: Font,
        foregroundStyle: Color,
        lineLimit: Int = 0
        
    ) -> some View {
        
        modifier(TextModifier(
            multiTextAlignment: multiTextAlignment,
            font: font,
            foregroundStyle: foregroundStyle,
            lineLimit: lineLimit
        ))
        
    }
}
