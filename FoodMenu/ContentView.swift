//
//  ContentView.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Food.name) private var foods: [Food]
    @State private var isShowingAddFoodSheet = false

    var body: some View {
        NavigationStack {
            Group {
                if foods.isEmpty {
                    ContentUnavailableView(
                        "No Food Items",
                        systemImage: "fork.knife.circle",
                        description: Text("Tap the '+' button to add a new food item to your menu.")
                    )
                } else {
                    List {
                        ForEach(foods) { food in
                            NavigationLink(destination: FoodDetailView(food: food)) {
                                FoodRowView(food: food)
                            }
                        }
                        .onDelete(perform: deleteFood)
                    }
                }
            }
            .navigationTitle("Menu")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        isShowingAddFoodSheet.toggle()
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isShowingAddFoodSheet) {
                AddEditFoodView()
            }
        }
    }
    
    private func deleteFood(at offsets: IndexSet) {
        for index in offsets {
            let foodToDelete = foods[index]
            modelContext.delete(foodToDelete)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Food.self, inMemory: true)
}
