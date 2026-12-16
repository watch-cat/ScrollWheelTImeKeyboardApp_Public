//
//  NoticeView.swift
//  ScrollWheelTImeKeyboardApp
//

import SwiftUI

struct NoticeView: View {
    var body: some View {
        ScrollView{
            VStack{
                Spacer()
                Text(LocalizedStringKey("1.In the 12-hour mode, you still need to manually select the AM/PM option next to the time input box."))
                    .padding(.horizontal)
                Image("Notice1Image")
                    .resizable()
                    .scaledToFit()
                    .padding()
                Spacer()
                Text(LocalizedStringKey("2.Due to system constraints, you can't switch the keyboard when evokes it in the time input box. You need to switch the keyboard in the text input box first."))
                    .padding(.horizontal)
                Image("Notice2Image1")
                    .resizable()
                    .scaledToFit()
                    .padding()
                Image("Notice2Image2")
                    .resizable()
                    .scaledToFit()
                    .padding()
            }
        }.navigationBarTitle(LocalizedStringKey("Notices"), displayMode: .inline)
    }
}

struct NoticeView_Previews: PreviewProvider {
    static var previews: some View {
        NoticeView()
    }
}
