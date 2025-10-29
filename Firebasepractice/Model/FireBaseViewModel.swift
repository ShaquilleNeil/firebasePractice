//
//  FireBaseViewModel.swift
//  Firebasepractice
//
//  Created by Shaquille O Neil on 2025-10-28.
//

import Foundation
import FirebaseFirestore
import Combine

class FireBaseViewModel: ObservableObject {
    
    static let shared = FireBaseViewModel()
    
    private let db = Firestore.firestore()
    
    @Published var users: [Users] = []
    
    init() {
        fetchUsers()
    }
    
    func fetchUsers() {
        db.collection("users").addSnapshotListener { (snapshot, error) in
            if let error = error {
                print("Error fetching users: \(error)")
                return
            }
            
            self.users = snapshot?.documents.compactMap({ document in
                try? document.data(as: Users.self)
            }) ?? []
        }
    }
    
    func addUser(user: Users) {
        let newUser = Users(id: nil, email: user.email, DisplayName: user.DisplayName)
        do{
            try db.collection("users").addDocument(from: newUser)
        }catch {
            print(error.localizedDescription)
        }
        
    }
    
    func updateProfile(user: Users, displayName: String) {
        guard let userid = user.id else { return }
        
        do{
            try db.collection("users").document(userid).updateData(["DisplayName": displayName])
        }catch {
            print(error.localizedDescription)
        }
    }
    
}
