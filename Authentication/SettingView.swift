//
//  SettingView.swift
//  LoginFirebase
//
//  Created by Jin Zhang on 9/27/25.
//

import SwiftUI

final class SettingViewModel: ObservableObject {
    
    func logOut() throws {
        try AuthenticationManager.shared.signOut()
        
    }
}

struct SettingView: View {
    
    @StateObject var settingViewModel = SettingViewModel()
    @Binding var showSignInView: Bool
    var body: some View {
        List {
            Button("Log Out"){
                Task {
                    do {
                        try settingViewModel.logOut()
                       showSignInView = true
                    } catch {
                      print(error)
                        
                    }
                }
            }
        }
    }
}

#Preview {
    SettingView(showSignInView: .constant(false))
}
