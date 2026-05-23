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

// This `HomeVM.swift` file created on 27/10/24 AT 11:33 PM.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: PhotoEditor
*/
	

import SwiftUI
import Combine


enum QuickAccessEnum {
    case crop
    case filter
    case tune
    case colorSaturation
    case addText
    case sticker
    case blurPixel
    case collage
}

struct QuickAccessModel: Identifiable {
    var id = UUID().uuidString
    let name: String
    let image: String
    let type: QuickAccessEnum
}

struct GetInspiredModel: Identifiable {
    var id = UUID().uuidString
    let image: String
}

struct MyProjectModel: Identifiable {
    var id = UUID().uuidString
    let image: String
}

class HomeVM: ObservableObject {
    
    let quickAccessCellRow = [GridItem(.flexible())]
    let inspiredCellRow = [GridItem(.flexible())]
    let myProjectCellRow = [GridItem(.flexible())]
    @Published var quickAccessArray: [QuickAccessModel] = []
    @Published var inspiredImageArray: [GetInspiredModel] = []
    @Published var myProjectImageArray: [MyProjectModel] = []
    
    @Published private(set) var currentBalance: Int = 0
    
    init() {
        self.loadCoinBalance()
        ///1
        quickAccessArray = [
            QuickAccessModel(name: "Add Text", image: "addText_quick_icon", type: .addText),
            QuickAccessModel(name: "Crop", image: "crop_quick_icon", type: .crop),
            QuickAccessModel(name: "Sticker", image: "sticker_quick_icon", type: .sticker),
            QuickAccessModel(name: "Collage", image: "collage_quick_icon", type: .collage),
            QuickAccessModel(name: "Filter", image: "filter_quick_icon", type: .filter),
            QuickAccessModel(name: "Blur & Pixel", image: "blurPixel_quick_icon", type: .blurPixel),
            QuickAccessModel(name: "Tune", image: "saturation_quick_icon", type: .tune),
        ]
        ///2
        inspiredImageArray = [GetInspiredModel(image: "dddd"),
                              GetInspiredModel(image: "dddd"),
                              GetInspiredModel(image: "dddd"),
                              GetInspiredModel(image: "dddd"),
                              GetInspiredModel(image: "dddd"),
        ]
        ///3
        myProjectImageArray = [MyProjectModel(image: "dddd"),
                               MyProjectModel(image: "dddd"),
                               MyProjectModel(image: "dddd"),
                               MyProjectModel(image: "dddd"),
                               MyProjectModel(image: "dddd"),
        ]
    }
    
    func loadCoinBalance() {

    }
    
}
