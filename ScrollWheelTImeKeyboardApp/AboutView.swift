//
//  AboutView.swift
//  ScrollWheelTImeKeyboardApp
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationView{
            Form{
                Section{
//                    VStack(){
                        Image("InAppIcon")
                            .resizable()
                            .scaledToFit()
                        Text(LocalizedStringKey("Wheel Time Keyboard"))
                        Text(LocalizedStringKey("Version 1.0"))
//                    }
                }
//                Spacer()
                Section{
                    NavigationLink(destination: LicenseView()){
                        Text(LocalizedStringKey("Open Sourse License"))
                    }
                }
            }.navigationBarTitle(LocalizedStringKey("About"))
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
