//
//  AddEditFoodView.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import SwiftUI
import SwiftData

struct AddEditFoodView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var foodToEdit: Food?

    @State private var name: String = ""
    @State private var info: String = ""
    @State private var priceString: String = ""
    
    @State private var isShowingAlert = false
    @State private var alertMessage = ""
    
    private var navigationTitle: String {
        foodToEdit == nil ? "Add Food" : "Edit Food"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Food Details")) {
                    TextField("Name", text: $name)
                    TextField("Description", text: $info)
                    TextField("Price (MXN)", text: $priceString)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle(navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                    }
                }
            }
            .onAppear {
                if let food = foodToEdit {
                    name = food.name
                    info = food.info
                    priceString = "\(food.price)"
                }
            }
            .alert("Invalid Input", isPresented: $isShowingAlert) {
                Button("OK") {}
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    // MARK: Functions
    
    private func save() {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertMessage = "Name cannot be empty."
            isShowingAlert = true
            return
        }
        
        guard let price = Int(priceString), price > 0 else {
            alertMessage = "Please enter a valid, positive number for the price."
            isShowingAlert = true
            return
        }
        
        if let foodToEdit {
            foodToEdit.name = name
            foodToEdit.info = info
            foodToEdit.price = price
        } else {
            let newFood = Food(id: UUID(), name: name, price: price, info: info)
            modelContext.insert(newFood)
        }
        
        dismiss()
    }
}

#Preview("Add Mode") {
    AddEditFoodView()
}

#Preview("Edit Mode") {
    AddEditFoodView(foodToEdit: Food(id: UUID(), name: "Tacos", price: 80, info: "Order of 3 tacos."))
}
