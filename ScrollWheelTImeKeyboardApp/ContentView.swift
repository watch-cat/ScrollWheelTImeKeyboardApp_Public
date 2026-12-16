//
//  ContentView.swift
//  ScrollWheelTImeKeyboardApp
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text(LocalizedStringKey("Home"))
                }
            
            AboutView()
                .tabItem {
                    Image(systemName: "info.circle")
                    Text(LocalizedStringKey("About"))
                }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
