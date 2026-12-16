//
//  HomeView.swift
//  ScrollWheelTImeKeyboardApp
//

import SwiftUI

func isKeyboardExtensionEnabled() -> Bool {
    guard let appBundleIdentifier = Bundle.main.bundleIdentifier else {
        fatalError("isKeyboardExtensionEnabled(): Cannot retrieve bundle identifier.")
    }

    guard let keyboards = UserDefaults.standard.dictionaryRepresentation()["AppleKeyboards"] as? [String] else {
        // There is no key `AppleKeyboards` in NSUserDefaults. That happens sometimes.
        return false
    }

    let keyboardExtensionBundleIdentifierPrefix = appBundleIdentifier + "."
    for keyboard in keyboards {
        //print(keyboard)

        if keyboard.hasPrefix(keyboardExtensionBundleIdentifierPrefix) {
            return true
        }
    }

    return false
}

struct HomeView: View {
    @State var isKeyboardActivated:Bool?
    @State var keyboardExperienceText:String = ""
    
    var body: some View {
//        if #available(iOS 14.0, *) {
            NavigationView{
                ScrollView{
                    //新增功能 清空剪贴板
                    Button(action: {
                        UIPasteboard.general.string = ""
                    }, label: {
                        ZStack{
                            Color.orange
                            Text("清空剪贴板")
                        }
                        .frame(height:60)
                        .cornerRadius(30)
                        .padding(.horizontal)
                    })
                    
                    if isKeyboardActivated == true{
                        ZStack{
                            Color.green
                            HStack(){
                                Text("😊")
                                    .font(.title)
                                Text(LocalizedStringKey("Keyboard Enabled"))
                                    .font(.title)
                            }
                        }
                        .frame(height: 80)
                        .cornerRadius(30)
                        .padding(.horizontal)
                        //.padding(.vertical,350.0)
                        .foregroundColor(.blue)
                    }else{
                        ZStack{
                            Color.red
                            HStack(){
                                Text("🥺")
                                    .font(.title)
                                Text(LocalizedStringKey("Keyboard Disabled"))
                                    .font(.title)
                            }
                        }
                        .frame(height: 80)
                        .cornerRadius(30)
                        .padding(.horizontal)
                        //.padding(.vertical,350.0)
                        .foregroundColor(.blue)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        if let url = URL(string: UIApplication.openSettingsURLString){
                            if (UIApplication.shared.canOpenURL(url)){
                                UIApplication.shared.openURL(url)
                            }
                        }
                    }, label: {
                        ZStack{
                            Color.gray
                            Text(LocalizedStringKey("Go to 'Settings' to enable keyboard"))
                        }
                        .frame(height:60)
                        .cornerRadius(30)
                        .padding(.horizontal)
                        .foregroundColor(.black)
                    })
                    
                    Spacer()
                    
                    ZStack{
                        Color.blue
                        TextField(LocalizedStringKey("Try this keyboard"), text: $keyboardExperienceText)
                    }
                    .frame(height:60)
                    .cornerRadius(30)
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    NavigationLink(destination: NoticeView()){
                        ZStack{
                            Color.yellow
                            VStack{
                                Text(LocalizedStringKey("Learn about the notices about using the keyboard."))
                                Image("HomePageNoticeImage")
                                    .resizable()
                                    .scaledToFit()
                            }
                        }
                        .frame(height:330)
                        .cornerRadius(30)
                        .padding(.horizontal)
                    }
                }
                .onAppear(){
                    isKeyboardActivated = isKeyboardExtensionEnabled()
                }
                .navigationBarTitle(LocalizedStringKey("Wheel Time Keyboard"))
                .frame(alignment: .leading)
            }
            .navigationViewStyle(StackNavigationViewStyle())
//        } else {
//            // Fallback on earlier versions
//            Text(LocalizedStringKey("Sorry, this software doesn't support your system version for a while"))
//        }
    }
}


struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
