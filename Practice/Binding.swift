//
//  BindingExampleView.swift
//  SecondProject
//
//  Created by francisco eduardo aramburo reyes on 28/08/25.
//

import SwiftUI

// MARK: - Two Way Binding - $variableName
struct NameView: View {
    @State var name: String = ""
    
    var body: some View {
        Form {
            Text("What is your name?")
            TextField("Write your name", text: $name)
            Text("Your name is \(name)")
        }
    }
}

// MARK: -Binding Wrapper -> @Binding
//  it is used when you want to have miltiple viewa
//  the child view will acces (read and write) the parent variable


/// Parent View
struct SwitchView: View {
    @State private var isOn = false
    
    var body: some View {
        VStack {
            //Ternary condition
            Text(isOn ? "Switch is On" : "Switch is Off")
            
            // Toggle view -> child view
            ToggleView(isOn : $isOn)
            
        }
    }
}

// Child View
struct ToggleView: View {
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle("Switch", isOn:$isOn )
            .padding()
    }
}

#Preview {
    //NameView()
    SwitchView()
}

