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

// This `CGFloat+Extension.swift` file created on 27/10/24 AT 10:18 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import UIKit

//MARK: - CGFloat
extension CGFloat{
    init(width: CGFloat, for height: CGFloat = 0){
        if UIDevice.current.userInterfaceIdiom == .pad {
            if height > 0 {
                self.init(.init(height: height) * width / height)
            }else{
                self.init(width / 810 * UIScreen.main.bounds.size.width)
            }
        }else{
            if height > 0{
                self.init(.init(height: height) * width / height)
            }else{
                self.init(width / 414 * UIScreen.main.bounds.size.width)
            }
        }
    }
    
    init(height: CGFloat, for width: CGFloat = 0){
        if UIDevice.current.userInterfaceIdiom == .pad {
            if width > 0 {
                self.init(.init(width: width) * height / width)
            }else{
                self.init(height / 1080 * UIScreen.main.bounds.size.height)
            }
        }else{
            if width > 0{
                self.init(.init(width: width) * height / width)
            }else{
                self.init(height / 896 * UIScreen.main.bounds.size.height)
            }
        }
    }
}

public extension CGFloat {
    
    static func leadingRatio(_ iPhone: CGFloat) -> CGFloat {
        if UIDevice.current.userInterfaceIdiom == .pad {
            return (iPhone * 1.5) / 1024 * UIScreen.main.bounds.width
        } else {
            return iPhone / 414 * UIScreen.main.bounds.width
        }
    }
    
    static func trailingRatio(_ iPhone: CGFloat) -> CGFloat {
        return -leadingRatio(iPhone)
    }
    
    static func widthRatio(_ iPhone: CGFloat) -> CGFloat {
        return leadingRatio(iPhone)
    }
    
    static func topRatio(_ iPhone: CGFloat) -> CGFloat {
        if UIDevice.current.userInterfaceIdiom == .pad {
            return (iPhone * 1.5) / 1366 * UIScreen.main.bounds.height
        } else {
            return iPhone / 896 * UIScreen.main.bounds.height
        }
    }
    
    static func bottomRatio(_ iPhone: CGFloat) -> CGFloat {
        return -topRatio(iPhone)
    }
    
    static func heightRatio(_ iPhone: CGFloat) -> CGFloat {
        return topRatio(iPhone)
    }
}
