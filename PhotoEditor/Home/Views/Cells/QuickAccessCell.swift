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

// This `QuickAccessCell.swift` file created on 29/10/24 AT 11:53 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI

struct QuickAccessCell: View {
    
    var data: QuickAccessModel
    
    var body: some View {
        ZStack(content: {
            Rectangle()
                .background(Color(hexString: "#C35656").opacity(0.8))
                .frame(width: .init(width: 138), height: .init(height: 198))
                .overlay(alignment: .top) {
                    ZStack(alignment: .center) {
                        Image(data.image)
                            .imageVM(contentMode: .fill, width: .init(width: 100), height: .init(height: 120))
                            .cornerRadius(.init(height: 15))
                            .padding(.vertical, .init(height: 20))
                            .clipped()

                    }
                }
                .clipped()
            
            VStack(alignment: .center, content: {
                Spacer()
                HStack(alignment: .center) {
                    Text("\(data.name)")
                        .textVM(multiTextAlignment: .center, font: Fonts.Roboto(size: .init(height: 18)).bold, foregroundStyle: Color.theme._C35656, lineLimit: 1)
                        .padding(.init(height: 15))
                }
                .frame(maxWidth: .infinity)
            })

        })
        .cornerRadius(.heightRatio(15))
    }
}
