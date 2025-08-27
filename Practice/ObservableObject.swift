//
//  ObservableObject.swift
//  SecondProject
//
//  Created by francisco eduardo aramburo reyes on 28/08/25.
//

import SwiftUI

// Model -> ObservableObject
class UserModel: ObservableObject {
    @Published var name: String = "Francisco Eduardo"
    @Published var age: Int = 20
    
}

struct MainView: View {
    
    @StateObject private var userModel = UserModel()
    
    var body: some View {
        // Call the view
        ProfileView(user: userModel)
        
        EditProfileView(user: userModel)
    }
}

// ProfileView
struct ProfileView: View {
    
    @ObservedObject var user: UserModel
    
    var body: some View {
        VStack {
            Text("User Profile")
                .font(.headline)
            
            Text("Name: \(user.name)")
            Text("Age: \(user.age)")
        }
        .padding()
        .background(Color.blue.opacity(0.5))
    }
}

// EditProfileView
struct EditProfileView: View {
    @ObservedObject var user: UserModel
    
    var body: some View {
        VStack {
            Text("Edit Pofile")
                .font(.headline)
            
            TextField("Enter your name", text: $user.name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Stepper("Age: \(user.age)", value: $user.age, in: 0...100)
                .padding()
        }
    }
}



#Preview {
    MainView()
}
