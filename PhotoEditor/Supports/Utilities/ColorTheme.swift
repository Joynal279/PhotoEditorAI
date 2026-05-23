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

// This `ColorTheme.swift` file created on 27/10/24 AT 10:36 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI

//MARK: - Color
extension Color{
    init(hexString: String){
        self.init(UIColor(hexString: hexString))
    }
}

//MARK: - Color
extension Color{
    static let theme = ColorTheme()
}

//MARK: - UIColor
extension UIColor{
    static let theme = ColorTheme()
}

struct ColorTheme{
    let _FFFFFF = Color(uiColor: UIColor(hexString: "#FFFFFF"))
    let _000000 = Color(uiColor: UIColor(hexString: "#000000"))
    let _1C1C1E = Color(uiColor: UIColor(hexString: "#1C1C1E"))
    let _D9D9D9 = Color(uiColor: UIColor(hexString: "#D9D9D9"))
    let _99989F = Color(uiColor: UIColor(hexString: "#99989F"))
    let _000606 = Color(uiColor: UIColor(hexString: "#000606"))
    let _C35656 = Color(uiColor: UIColor(hexString: "#DC2B2B"))
    let _C4C4C4 = Color(uiColor: UIColor(hexString: "#C4C4C4"))
    let _7D7D7D = Color(uiColor: UIColor(hexString: "#7D7D7D"))
    let _1E1E30 = Color(uiColor: UIColor(hexString: "#1E1E30"))
}

