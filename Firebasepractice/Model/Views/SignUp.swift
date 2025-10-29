//
//  SignUp.swift
//  Firebasepractice
//
//  Created by Shaquille O Neil on 2025-10-28.
//

import SwiftUI

struct SignUp: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var name: String = ""
    @State private var error: String?
    @EnvironmentObject var authManager: AuthManager
    @StateObject private var firebaseManager = FireBaseViewModel.shared
    
    var body: some View {
        VStack{
            TextField("Display Name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocapitalization(.none)
            
            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocapitalization(.none)
            
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            
            if let error = error {
                Text(error)
                    .foregroundColor(.red)
            }
            
            //register button
            
            Button("Register"){
                
                if email.isEmpty || password.isEmpty {
                    self.error = "Please fill in all fields"
                }
                
                
                authManager.signUp(email: email, password: password){
                    result in
                    switch result {
                    case .success(let success):
                        print("User Registered")
                        let newUser = Users( // to the user in authentication
                            email: email,
                            DisplayName: name,
                            isActive: true
                        )
                        firebaseManager.addUser(user: newUser)
                    case .failure(let error):
                        self.error = error.localizedDescription
                        print("\(error.localizedDescription)")
                    }
                }
            }
            
            NavigationLink(destination: Login()) {
                Text("Already have an account? Login")
            }
        }
        .padding(.horizontal, 32)
    }
}

#Preview {
    SignUp()
}
