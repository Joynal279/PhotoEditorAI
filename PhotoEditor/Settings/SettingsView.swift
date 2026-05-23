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
 
 // This `SettingsView.swift` file created on 14/12/24 AT 1:42 PM.
 // Using Swift `5.0`
 // Running on iOS `14.5`
 - `Product`: AI Photo
 */


import SwiftUI

struct SettingsView: View {
    
    @StateObject private var viewModel = SettingsViewModel()
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var colorScheme // Detect light or dark mode
    
    var body: some View {
        NavigationView {
            ZStack {
                colorScheme == .dark ? Color.black.edgesIgnoringSafeArea(.all) : Color.white.edgesIgnoringSafeArea(.all)
                VStack {
                    settingsListView
                        .padding(.bottom, .heightRatio(50))
                }
            }
            .navigationBarTitleDisplayMode(.automatic)
            .navigationTitle(LocalizedKey.settingsTitle.localized)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(UIColor.systemBackground))
        }
        .navigationViewStyle(.stack)
        
    }///``end some view``
    ///
    private func backButtonPressed(){
        presentationMode.wrappedValue.dismiss()
    }
    
    ///list
    private var settingsListView: some View {
        VStack {
            List {

                // Section 2: General Settings
                Section(header: Text(.settingsGeneral).foregroundColor(colorScheme == .dark ? .white : .black)) {
                    SettingsRow(icon: "arrowshape.turn.up.forward.circle.fill", title: .localized(.settingsTellAFriend), iconColor: .red, type: .share)
                    SettingsRow(icon: "star.circle.fill", title: .localized(.settingsRateUs), iconColor: .blue, type: .rate)
                    SettingsRow(icon: "envelope.circle.fill", title: .localized(.settingsContactUs), iconColor: .green, type: .contact)
                }

                // Section 3: App-Specific Settings
                Section(header: Text(.settingsApplications).foregroundColor(colorScheme == .dark ? .white : .black)) {
                    SettingsRow(icon: "doc.text", title: .localized(.settingsTerms), iconColor: .blue, type: .terms)
                    SettingsRow(icon: "lock.fill", title: .localized(.settingsPrivacy), iconColor: .blue, type: .privacy)
                }
            }
            .listStyle(InsetGroupedListStyle())
            .background(colorScheme == .dark ? Color.black : Color.white) // List background
        }
    }

    private var premiumSection: some View {
        HStack(alignment: .top) {
            Image(systemName: "dollarsign.circle.fill")
                .resizable()
                .frame(width: .heightRatio(60), height: .heightRatio(60))
                .foregroundColor(.blue)

            VStack(alignment: .leading, spacing: 6) {
                Text(.settingsBePremium)
                    .font(.headline)
                    .foregroundColor(colorScheme == .dark ? .white : .black)

                Text(.settingsBePremiumDescription)
                    .font(.subheadline)
                    .foregroundColor(.gray)

                HStack {
                    Button(LocalizedKey.settingsUnlockAll.localized) {
                        guard InternetManager.shared.isConnected else {
                            showNoInternetAlert()
                            return
                        }

                        viewModel.unlockAllFeaturesTapped()
                    }
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .background(Color.blue)
                    .cornerRadius(5)
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.top)
            }
        }
        .padding(.vertical, 8)
    }
}

extension SettingsView {
    private func showNoInternetAlert(){
        UIViewController.showAlert(title: .localized(.commonNoInternetTitle), message: "")
    }
}

//MARK: - Previews
struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            SettingsView()
                .environment(\.colorScheme, .light)
                .previewDevice("iPhone 11 Pro Max")
            SettingsView()
                .environment(\.colorScheme, .dark)
                .previewDevice("iPad Pro (12.9-inch) (6th generation)")
        }
    }
}
