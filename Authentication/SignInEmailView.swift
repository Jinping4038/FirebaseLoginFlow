//
//  SignInEmailView.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import SwiftUI

final class SignInEmailViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    
    func signUp() async throws {
        guard !email.isEmpty, !password.isEmpty else {
            print("No email or password found.")
            return
        }
        let returnedData = try await AuthenticationManager.shared.createUser(email: email, password: password)
                print(returnedData)
                print("Success")
    }
    
    func signIn() async throws {
        guard !email.isEmpty, !password.isEmpty else {
            print("No email or password found.")
            return
        }
        let returnedData = try await AuthenticationManager.shared.signIn(email: email, password: password)
                print(returnedData)
                print("Success")
    }
}

struct SignInEmailView: View {
    @StateObject var signInEmailViewModel = SignInEmailViewModel()
    @Binding var showSignInView: Bool
    
    
    var body: some View {
        VStack {
            TextField("Email",text: $signInEmailViewModel.email)
            
            SecureField("Password",text: $signInEmailViewModel.password)
            
            Button{
                Task {
                    do {
                        try await signInEmailViewModel.signIn()
                        showSignInView = false
                        return
                    } catch {
                        print(error)
                    }
                    
                    
                    do {
                        try await signInEmailViewModel.signUp()
                        showSignInView = false
                        return
                    } catch {
                        print(error)
                    }
                    
                    
                    
                   
                }
                
            } label: {
                Text("Sign In")
            }
            
            Spacer()
            
        }
    }
}

#Preview {
    SignInEmailView(showSignInView: .constant(false))
}
