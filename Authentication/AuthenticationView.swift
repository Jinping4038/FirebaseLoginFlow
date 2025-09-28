//
//  Authentication.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import SwiftUI

struct AuthenticationView: View {
    @Binding var showSignInView:Bool
    var body: some View {
        VStack {
            NavigationLink {
                SignInEmailView(showSignInView: $showSignInView)
            } label: {
                Text("Sign In With Email")
                    .font(.title)
            }
            
        }.navigationTitle("Sign In")
        
    }
}

#Preview {
    NavigationStack{
        AuthenticationView(showSignInView: .constant(false))
    }
}
