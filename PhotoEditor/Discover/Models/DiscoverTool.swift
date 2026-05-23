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
//  DiscoverTool.swift
//  PhotoEditor
//

import SwiftUI

enum DiscoverTool: String, CaseIterable, Identifiable, Hashable {
    case aiImageEditor
    case aiImageGenerator
    case aiPhotoStyle
    case aiMockupGenerator
    case imageUpscaler
    case backgroundRemover
    case aiLogoCreator

    var id: String { rawValue }

    var title: String {
        switch self {
        case .aiImageEditor:      return LocalizedKey.discoverToolAIImageEditorTitle.localized
        case .aiImageGenerator:   return LocalizedKey.discoverToolAIImageGeneratorTitle.localized
        case .aiPhotoStyle:       return LocalizedKey.discoverToolAIPhotoStyleTitle.localized
        case .aiMockupGenerator:  return LocalizedKey.discoverToolAIMockupGeneratorTitle.localized
        case .imageUpscaler:      return LocalizedKey.discoverToolImageUpscalerTitle.localized
        case .backgroundRemover:  return LocalizedKey.discoverToolBackgroundRemoverTitle.localized
        case .aiLogoCreator:      return LocalizedKey.discoverToolAILogoCreatorTitle.localized
        }
    }

    var subtitle: String {
        switch self {
        case .aiImageEditor:      return LocalizedKey.discoverToolAIImageEditorSubtitle.localized
        case .aiImageGenerator:   return LocalizedKey.discoverToolAIImageGeneratorSubtitle.localized
        case .aiPhotoStyle:       return LocalizedKey.discoverToolAIPhotoStyleSubtitle.localized
        case .aiMockupGenerator:  return LocalizedKey.discoverToolAIMockupGeneratorSubtitle.localized
        case .imageUpscaler:      return LocalizedKey.discoverToolImageUpscalerSubtitle.localized
        case .backgroundRemover:  return LocalizedKey.discoverToolBackgroundRemoverSubtitle.localized
        case .aiLogoCreator:      return LocalizedKey.discoverToolAILogoCreatorSubtitle.localized
        }
    }

    var iconSystemName: String {
        switch self {
        case .aiImageEditor:      return "paintpalette"
        case .aiImageGenerator:   return "paintpalette"
        case .aiPhotoStyle:       return "paintpalette"
        case .aiMockupGenerator:  return "paintpalette"
        case .imageUpscaler:      return "paintpalette"
        case .backgroundRemover:  return "paintpalette"
        case .aiLogoCreator:      return "paintpalette"
        }
    }
}
