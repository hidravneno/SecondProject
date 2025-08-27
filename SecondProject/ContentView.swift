//
//  ContentView.swift
//  SecondProject
//
//  Created by francisco eduardo aramburo reyes on 26/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var shoppingItems = ["Eggs", "Apples"] // List initial
    @State private var newItem = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Add new item", text: $newItem)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button(action: addItem) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.title)
                    }
                    .disabled(newItem.isEmpty)
                }
                .padding()
                
                List {
                    ForEach(shoppingItems, id: \.self) { item in
                        Text(item)
                    }
                    .onDelete(perform: deleteItem)
                }
            }
            .navigationTitle("Shopping List")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button("Sort A → Z", action: sortItems)
                        Button("Reverse Order", action: reverseItems)
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title2)
                    }
                }
            }
        }
    }
    
    //  Functions
    func addItem() {
        guard !newItem.isEmpty else { return }
        shoppingItems.append(newItem)
        newItem = ""
    }
    
    func sortItems() {
        shoppingItems.sort()
    }
    
    func reverseItems() {
        shoppingItems.reverse()
    }
    
    func deleteItem(at offsets: IndexSet) {
        shoppingItems.remove(atOffsets: offsets)
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
