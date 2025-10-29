//
//  ContentView.swift
//  Firebasepractice
//
//  Created by Shaquille O Neil on 2025-10-28.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        NavigationView {
            if authManager.user != nil {
                HomeView()
                
            } else {
                // show your main app content
                SignUp()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthManager())
}

