//
//  RootView.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import SwiftUI

struct RootView: View {
    @State var showSignInView: Bool = false
    var body: some View {
        ZStack {
        NavigationStack {
            SettingView(showSignInView: $showSignInView)
            }
        }
        .onAppear{
            let authUser = try? AuthenticationManager.shared.getUser()
            
            self.showSignInView = authUser == nil 
        }
        .fullScreenCover(isPresented: $showSignInView){
            NavigationStack {
                AuthenticationView(showSignInView: $showSignInView)
            }
        }
        
    }
}

#Preview {
    RootView()
}
