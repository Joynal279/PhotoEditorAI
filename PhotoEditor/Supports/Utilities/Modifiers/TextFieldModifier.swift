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

// This `TextFieldModifier.swift` file created on 27/10/24 AT 10:26 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI

struct TextFieldModifier: ViewModifier {
    
    let backgroundColor: Color
    let textColor: Color
    let font: Font
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .padding([.bottom, .top])
            .background(RoundedRectangle(cornerRadius: 0).fill(backgroundColor))
            .foregroundColor(textColor)
            .padding([.bottom, .top])
    }
}

extension View {
    func textFieldModifier(backgroundColor: Color = .black, textColor: Color = .white, font: Font = Font.system(size: 14)) -> some View {
        self.modifier(TextFieldModifier(backgroundColor: backgroundColor, textColor: textColor, font: font))
    }
}

