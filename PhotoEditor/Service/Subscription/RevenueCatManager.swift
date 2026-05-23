//
/**
// Copyright (c) 2025 Joynal Abedin. All rights reserved.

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

// This `RevenueCatManager.swift` file created on 15/12/25 AT 3:53 PM.
// Using Swift `6.0`
// Running on iOS `15.5`
- `Product`: AI Editor App
*/
	

import Foundation
import RevenueCat
import SwiftUI
import Combine

final class RevenueCatManager: ObservableObject {
    
    static let shared = RevenueCatManager()
    
    @Published var offerings: Offerings?
    @Published var isPremium: Bool = false
    @Published var errorMessage: String?
    
    private init() {
        fetchOfferings()
        updateCustomerInfo()
    }
    
    // MARK: - Fetch Offerings
    func fetchOfferings() {
        Purchases.shared.getOfferings { [weak self] (offerings, error) in
            if let error = error {
                self?.errorMessage = error.localizedDescription
            } else {
                self?.offerings = offerings
            }
        }
    }
    
    // MARK: - Purchase
    func purchase(product: StoreProduct, completion: @escaping (Bool) -> Void) {
        Purchases.shared.purchase(product: product) { [weak self] (transaction, customerInfo, error, userCancelled) in
            if let error = error {
                self?.errorMessage = error.localizedDescription
                completion(false)
                return
            }
            
            if userCancelled {
                self?.errorMessage = "Purchase cancelled"
                completion(false)
                return
            }
            
            // Check if user now has active subscription
            self?.isPremium = customerInfo?.entitlements.all["premium"]?.isActive ?? false
            completion(self?.isPremium ?? false)
        }
    }
    
    // MARK: - Check Subscription
    func updateCustomerInfo() {
        Purchases.shared.getCustomerInfo { [weak self] customerInfo, error in
            if let error = error {
                self?.errorMessage = error.localizedDescription
            } else {
                self?.isPremium = customerInfo?.entitlements.all["premium"]?.isActive ?? false
            }
        }
    }
}

extension RevenueCatManager {
    
    var oneDollarProduct: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
    var twoDollarProduct: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
    var threeDollarProduct: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }

}

extension RevenueCatManager {
    var coins_1000_Product: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
    var coins_5000_Product: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
    var coins_7000_Product: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
    var coins_10000_Product: StoreProduct? {
        offerings?.current?.availablePackages.first {
            $0.storeProduct.productType == .consumable && $0.storeProduct.productIdentifier == ""
        }?.storeProduct
    }
    
}
