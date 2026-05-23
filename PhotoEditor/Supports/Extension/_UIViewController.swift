//
/**
// Copyright (c) 1/13/26  Joyanal Abedin. All rights reserved.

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

// This `DontTouchPhn.swift` file created on 1/13/26 AT 12:46 am.
// Using Swift `5.0`
// Running on iOS `14.5`
- `Product`: Photo editor
*/

import UIKit
import MessageUI
import StoreKit
import SafariServices

extension UIViewController {
    
    func openShareSheet(with link: URL, from viewController: UIViewController? = UIApplication.shared.topViewController, sourceView: UIView? = nil) {
        
        guard let viewController = viewController else { return }
        
        // Create the activity view controller
        let activityViewController = UIActivityViewController(activityItems: [link], applicationActivities: nil)
        
        // Configure for iPads
        if let popoverController = activityViewController.popoverPresentationController {
            if let sourceView = sourceView {
                // If a specific source view is provided, use it
                popoverController.sourceView = sourceView
                popoverController.sourceRect = sourceView.bounds
            } else {
                // Default to centering the popover in the view
                popoverController.sourceView = viewController.view
                popoverController.sourceRect = CGRect(
                    x: viewController.view.bounds.midX,
                    y: viewController.view.bounds.midY,
                    width: 0,
                    height: 0
                )
            }
            popoverController.permittedArrowDirections = []
        }
        
        // Present the share sheet
        viewController.present(activityViewController, animated: true)
    }
    
    func openShareSheet(text: String, from viewController: UIViewController? = UIApplication.shared.topViewController, sourceView: UIView? = nil) {
        
        guard let viewController = viewController else { return }
        
        // Create the activity view controller
        let activityViewController = UIActivityViewController(activityItems: [text], applicationActivities: nil)
        
        // Configure for iPads
        if let popoverController = activityViewController.popoverPresentationController {
            if let sourceView = sourceView {
                // If a specific source view is provided, use it
                popoverController.sourceView = sourceView
                popoverController.sourceRect = sourceView.bounds
            } else {
                // Default to centering the popover in the view
                popoverController.sourceView = viewController.view
                popoverController.sourceRect = CGRect(
                    x: viewController.view.bounds.midX,
                    y: viewController.view.bounds.midY,
                    width: 0,
                    height: 0
                )
            }
            popoverController.permittedArrowDirections = []
        }
        
        // Present the share sheet
        viewController.present(activityViewController, animated: true)
    }
    
}

extension UIViewController: @retroactive MFMessageComposeViewControllerDelegate {
    
    func openMessages(recipient: String? = nil, body: String) {
        if UIDevice.current.userInterfaceIdiom == .pad {
            // Use MFMessageComposeViewController for iPad
            openMessageComposer(recipient: recipient, body: body)
        } else {
            // Use URL scheme for iPhone
            openMessagesApp(recipient: recipient,body: body)
        }
    }
    
    private func openMessagesApp(recipient: String?, body: String?) {
        var urlString = "sms:"
        
        // Append recipient if provided
        if let recipient = recipient {
            urlString += recipient
        }
        
        // Append body if provided
        if let body = body {
            // Ensure the body text is URL-encoded
            if let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
                urlString += "&body=\(encodedBody)"
            }
        }
        
        // Create the URL
        if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            print("Cannot open Messages app.")
        }
    }
    
    
    private func openMessageComposer(recipient: String?, body: String) {
        guard MFMessageComposeViewController.canSendText() else {
            print("Messaging not supported on this device.")
            return
        }
        
        let messageVC = MFMessageComposeViewController()
        messageVC.messageComposeDelegate = self
        if let recipient = recipient {
            messageVC.recipients = [recipient]
        }
        messageVC.body = body
        
        present(messageVC, animated: true, completion: nil)
    }
    
    // MARK: - MFMessageComposeViewControllerDelegate
    public func messageComposeViewController(_ controller: MFMessageComposeViewController, didFinishWith result: MessageComposeResult) {
        switch result {
        case .cancelled:
            print("Message cancelled.")
        case .sent:
            print("Message sent.")
        case .failed:
            print("Message failed to send.")
        @unknown default:
            print("Unknown result.")
        }
        controller.dismiss(animated: true, completion: nil)
    }
}


//MARK: Rate us
extension UIViewController {

    /// Convenience wrapper for UIKit-side callers. Funnels through the
    /// shared `StoreReviewManager` so Apple's prompt-rate guidelines
    /// stay in one place.
    func promptForRating() {
        StoreReviewManager.shared.showRatePrompt()
    }
}

//MARK: Open Safari
extension UIViewController {
    func presentSafariViewController(with url: URL) {
        let safariVC = SFSafariViewController(url: url)
        present(safariVC, animated: true, completion: nil)
    }
}

//MARK: Open mail
extension UIViewController{
    
    func openMailApp(recipient: String?, subject: String?, body: String?) {
        var urlString = "mailto:"
        
        // Append recipient if provided
        if let recipient = recipient {
            urlString += recipient
        }
        
        // Append subject if provided
        if let subject = subject {
            if let encodedSubject = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
                urlString += "?subject=\(encodedSubject)"
            }
        }
        
        // Append body if provided
        if let body = body {
            if let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
                if urlString.contains("?") {
                    urlString += "&body=\(encodedBody)"
                } else {
                    urlString += "?body=\(encodedBody)"
                }
            }
        }
        
        // Create the URL
        if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        } else {
            print("Cannot open Mail app.")
        }
    }
}

//MARK: Feedback
extension UIViewController {
    
    func provideHapticFeedback(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let feedbackGenerator = UIImpactFeedbackGenerator(style: style)
        feedbackGenerator.impactOccurred()
    }
}

///`Show Default Alert`
extension UIViewController {
    //Default alert
    func showAlert(twoButton: Bool = false, withTitle title: String, withMessage message:String, actionButtonTitle: String = "OK", completion: @escaping(_ okPressed: Bool)->()) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let ok = UIAlertAction(title: actionButtonTitle, style: .default, handler: { action in
            completion(true)
        })
        alert.addAction(ok)
        if twoButton {
            let cancel = UIAlertAction(title: "Cancel", style: .cancel, handler: { action in
                completion(false)
            })
            alert.addAction(cancel)
        }
        DispatchQueue.main.async(execute: {
            self.present(alert, animated: true)
        })
    }
}

///`make font size constant`
///`no change font size when update system font`
extension UIViewController {
    static let makeFontSizeConstant: Void = {
        let originalSelector = #selector(UIViewController.viewDidLoad)
        let fixTraitSelector = #selector(UIViewController.fixedTrait_viewDidLoad)
        
        guard
            let originalMethod = class_getInstanceMethod(UIViewController.self, originalSelector),
            let traitMethod = class_getInstanceMethod(UIViewController.self, fixTraitSelector)
        else { return }
        
        method_exchangeImplementations(originalMethod, traitMethod)
    }()
    
    @objc func fixedTrait_viewDidLoad() {
        // This actually calls the *original* viewDidLoad, because of the swap
        fixedTrait_viewDidLoad()
        
        let fixedTraits = UITraitCollection(preferredContentSizeCategory: .medium)
        self.setOverrideTraitCollection(fixedTraits, forChild: self)
    }
}

@available(iOS 15.0, *)
public extension UIViewController {

    /// Show a simple alert from anywhere in the app
    static func showAlert(
        title: String,
        message: String,
        buttonTitle: String = "OK",
        completion: (() -> Void)? = nil
    ) {
        DispatchQueue.main.async {
            guard let topVC = UIApplication.topViewController() else { return }

            let alert = UIAlertController(
                title: title,
                message: message,
                preferredStyle: .alert
            )

            let action = UIAlertAction(title: buttonTitle, style: .default) { _ in
                completion?()
            }

            alert.addAction(action)
            topVC.present(alert, animated: true)
        }
    }
}

///`Uses`

/*
 ///`1`
 UIViewController.showAlert(
     title: "Success",
     message: "Purchase completed successfully!"
 )

 ///2
 UIViewController.showAlert(
     title: "Error",
     message: "Something went wrong"
 ) {
     print("Alert dismissed")
 }

 */



//MARK: - Two-button alert version
@available(iOS 15.0, *)
public extension UIViewController {

    static func showConfirmAlert(
        title: String,
        message: String,
        confirmTitle: String = "OK",
        cancelTitle: String = "Cancel",
        onConfirm: (() -> Void)? = nil
    ) {
        DispatchQueue.main.async {
            guard let topVC = UIApplication.topViewController() else { return }

            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)

            alert.addAction(UIAlertAction(title: cancelTitle, style: .cancel))
            alert.addAction(UIAlertAction(title: confirmTitle, style: .default) { _ in
                onConfirm?()
            })

            topVC.present(alert, animated: true)
        }
    }
}

///`Uses`

/*
 Button("Show Alert") {
     UIViewController.showAlert(
         title: "Hello",
         message: "This is a UIKit alert"
     )
 }

 */
