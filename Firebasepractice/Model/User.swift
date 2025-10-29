//
//  User.swift
//  Firebasepractice
//
//  Created by Shaquille O Neil on 2025-10-28.
//

import Foundation
import FirebaseFirestore

struct Users: Identifiable, Codable {
    @DocumentID var id: String?
    var email: String
    var DisplayName: String
    var isActive: Bool = true
}
