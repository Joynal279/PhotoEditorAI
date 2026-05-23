//
/**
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
 
 // This `SettingsRow.swift` file created on 5/1/26 AT 1:37 PM.
 // Using Swift `6.0`
 // Running on iOS `26.2`
 - `Product`: AI Photo
 */


import SwiftUI
import StoreKit

enum SettingsType {
    case share
    case rate
    case contact
    case terms
    case privacy
}

//MARK: - Cell
struct SettingsRow: View {
    @Environment(\.colorScheme) var colorScheme // Adjust row colors based on mode
    let icon: String
    let title: String
    let iconColor: Color
    let type: SettingsType
    
    var callBack: (() -> Void)?
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: .init(height: 30), height: .init(height: 30))
                .foregroundColor(.white)
                .background(iconColor)
                .clipShape(Circle())
            Text(title)
                .foregroundColor(colorScheme == .dark ? .white : .black)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding(.vertical, .init(height: 5))
        .background(.black.opacity(0.01))
        .onTapGesture {
            settingsCellTapped(type: type)
        }
    }
}

extension SettingsRow {
    private func settingsCellTapped(type: SettingsType) {
        switch type {
        case .share:
            shareApp()
        case .rate:
            rateApp()
        case .contact:
            contactSupport()
        case .terms:
            if let url =  AppConstant.termsAndConditionsURL {
                UIApplication.shared.open(url)
            }
        case .privacy:
            if let url = AppConstant.privacyPolicyURL {
                UIApplication.shared.open(url)
            }
        }
    }
    
    private func shareApp() {
        guard let url = URL(string: AppConstant.shareApp) else { return }
        let activityVC = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        
        // Present the activity view controller
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let root = scene.windows.first?.rootViewController {
            root.present(activityVC, animated: true, completion: nil)
        }
    }
    
    private func rateApp() {
        // Explicit user gesture — open the App Store write-review
        // page directly so the user can actually leave a rating.
        // (`SKStoreReviewController.requestReview` is throttled by
        // iOS to ~3/year and the system decides whether to show it,
        // which is wrong for a button the user just tapped.)
        StoreReviewManager.shared.openAppStoreForRating()
    }
    
    private func contactSupport() {
        let email = AppConstant.contactUs
        let subject = "Support Request – \(AppConstant.appName)"
        let body = "Hello,\n\nI need help with the \(AppConstant.appName) app.\n\nDetails:\n"
        
        let encodedSubject = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        
        if let url = URL(string: "mailto:\(email)?subject=\(encodedSubject)&body=\(encodedBody)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                let alert = UIAlertController(title: .localized(.settingsMailNotFoundTitle),
                                              message: .localized(.settingsMailNotFoundMessage),
                                              preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: .localized(.commonOk), style: .default))
                UIApplication.shared.windows.first?.rootViewController?.present(alert, animated: true)
            }
        }
    }
    
}
