//
//  LandingPage.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import SwiftUI

struct LandingPage: View {
    @Binding var isAuthenticated: Bool
    @State private var showEmailLogin = false
    
    var body: some View {
        VStack {
            Button("Login With Email") {
                showEmailLogin = true
            }
            .font(.title)
            .fullScreenCover(isPresented: $showEmailLogin) {
                SignInEmailView(isAuthenticated: $isAuthenticated)
            }
        }
        .navigationTitle("Welcome")
    }
}

#Preview {
    NavigationStack {
        LandingPage(isAuthenticated: .constant(false))
    }
}
