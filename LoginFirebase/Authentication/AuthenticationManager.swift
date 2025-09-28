//
//  AuthenticationManager.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import Foundation
import FirebaseAuth

struct AuthData {
    let uid: String
    let email: String?
    let photoURL: String?
    
    init(user: User) {
        self.uid = user.uid
        self.email = user.email
        self.photoURL = user.photoURL?.absoluteString
    }
}

final class AuthenticationManager {
    static let shared = AuthenticationManager()
    private init() {
        
    }
    
    func getUser() throws -> AuthData{
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badURL)
        }
        return AuthData(user: user)
    }
    

    func createUser(email: String, password: String) async throws -> AuthData {
        let authResult = try await Auth.auth().createUser(withEmail: email, password: password)
        
        return AuthData(user: authResult.user)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    
    func signIn(email: String, password: String) async throws -> AuthData {
        let authResult = try await Auth.auth().signIn(withEmail: email, password: password)
        
        return AuthData(user: authResult.user)
        
    }
}
