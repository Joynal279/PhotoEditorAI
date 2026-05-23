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
//  PaywallModifier.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/11/26.
//

import SwiftUI
import RevenueCatUI

struct PaywallModifier: ViewModifier {

    @Binding var isPresented: Bool
    var completed: (() -> Void)?

    func body(content: Content) -> some View {
        content
            .fullScreenCover(isPresented: $isPresented) {
                PaywallView()
                    .onPurchaseCompleted { transaction, customerInfo in
                        PaywallManager.shared.handlePurchaseCompleted(transaction, customerInfo)
                        completed?()
                    }
                    .onPurchaseFailure { error in
                        PaywallManager.shared.handlePurchaseFailure(error)
                    }
                    .onRestoreCompleted { customerInfo in
                        PaywallManager.shared.handleRestoreCompleted(customerInfo)
                    }
                    .onRestoreFailure { error in
                        PaywallManager.shared.handleRestoreFailure(error)
                    }
            }
    }
}

///`extension view`
extension View {
    func paywall(isPresented: Binding<Bool>, completed: (() -> Void)? = nil) -> some View {
        modifier(PaywallModifier(isPresented: isPresented, completed: completed))
    }
}
