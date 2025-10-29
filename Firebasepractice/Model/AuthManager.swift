//
//  AuthManager.swift
//  Firebasepractice
//
//  Created by Shaquille O Neil on 2025-10-28.
//

import Foundation
import FirebaseAuth
import Combine


class AuthManager: ObservableObject {
    
    @Published var user: Users?
    
    init() {
        self.user = Auth.auth().currentUser
    }
    
    //sign up
    func signUp(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let user = result?.user else {
                fatalError("Could not create user")
            }
        }
    }
    
    
    //login
    func login(email: String, password: String, completion: @escaping (Result<Users, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let firebaseUser = result?.user else {
                completion(.failure(NSError(domain: "No Firebase user", code: 0)))
                return
            }
            
          
            let customUser = Users(
                id: firebaseUser.uid,
                email: firebaseUser.email ?? "",
                DisplayName: firebaseUser.displayName ?? "User",
                isActive: true
            )
            
            self.user = customUser
            completion(.success(customUser))
        }
    }
    
    
    //sign out
    func signOut() {
        do {
            try Auth.auth().signOut()
            self.user = nil
        } catch {
            print("Error signing out: \(error)")
        }
    }
    

        
}
    
    
    
    
    
    
    
    
    


