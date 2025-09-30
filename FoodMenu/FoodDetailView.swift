//
//  FoodDetailView.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import SwiftUI

struct FoodDetailView: View {
    @Bindable var food: Food
    
    @State private var isShowingEditSheet = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                Text(food.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("$\(food.price) MXN")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .fontWeight(.medium)
                
                Divider()
                
                Text(food.info)
                    .font(.body)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") {
                    isShowingEditSheet.toggle()
                }
            }
        }
        .sheet(isPresented: $isShowingEditSheet) {
            AddEditFoodView(foodToEdit: food)
        }
    }
}

#Preview {
    let tempFood = Food(id: UUID(), name: "Deluxe Burger", price: 159, info: "Juicy beef patty with cheese, lettuce, tomato, and our special sauce.")
    
    NavigationStack {
        FoodDetailView(food: tempFood)
    }
}
