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
//  PaywallManager.swift
//  PhotoEditor
//
//  Created by JOHN JACKLES on 5/11/26.
//

import SwiftUI
import RevenueCat
import RevenueCatUI

final class PaywallManager {

    static let shared = PaywallManager()

    private init() {
    }

    func handlePurchaseCompleted(_ transaction: StoreTransaction?, _ customerInfo: CustomerInfo) {
        if let entitlement = customerInfo.entitlements.all["premium"]?.isActive {
            AppConstant.isPremium = entitlement
            
        }else{
            UIViewController.showAlert(
                title: "Failed",
                message: "Purchase Failed. Please try again."
            )
        }
    }

    func handlePurchaseFailure(_ error: Error) {
        UIViewController.showAlert(
            title: "Failed",
            message: error.localizedDescription
        )
    }

    func handleRestoreCompleted(_ customerInfo: CustomerInfo) {
        if customerInfo.entitlements.active.keys.contains("premium") {
            AppConstant.isPremium = true

            UIViewController.showAlert(
                title: "Restored",
                message: "Restored purchase. Enjoy the premium features!"
            )
        } else {
            UIViewController.showAlert(
                title: "Empty",
                message: "No active premium subscription found."
            )
        }
    }

    func handleRestoreFailure(_ error: Error) {
        UIViewController.showAlert(
            title: "Failed",
            message: error.localizedDescription
        )
    }
}
