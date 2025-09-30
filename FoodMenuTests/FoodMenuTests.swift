//
//  FoodMenuTests.swift
//  FoodMenuTests
//
//  Created by Bruno Rivera on 29/09/25.
//

import Foundation
import Testing
import SwiftData
@testable import FoodMenu

struct FoodMenuTests {
    let container: ModelContainer
    let context: ModelContext

    init() {
        do {
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            container = try ModelContainer(for: Food.self, configurations: config)
            context = ModelContext(container)
        } catch {
            fatalError("Failed to create in-memory model container: \(error.localizedDescription)")
        }
    }
    
    @Test("CRUD Lifecycle Test")
    func testFoodCRUD() throws {
        // --- CREATE ---
        let initialFood = Food(id: UUID(), name: "Torta de Jamón", price: 100, info: "Delicious ham torta.")
        context.insert(initialFood)
        try context.save()
        
        var fetchDescriptor = FetchDescriptor<Food>(predicate: #Predicate { $0.name == "Torta de Jamón" })
        var fetchedFoods = try context.fetch(fetchDescriptor)
        #expect(fetchedFoods.count == 1, "After creation, exactly one food item should exist.")
        let createdFood = try #require(fetchedFoods.first)
        
        // --- READ ---
        #expect(createdFood.name == "Torta de Jamón")
        #expect(createdFood.price == 100)
        #expect(createdFood.info == "Delicious ham torta.")
        
        // --- UPDATE ---
        createdFood.name = "Super Torta"
        createdFood.price = 125
        try context.save()
        
        fetchDescriptor = FetchDescriptor<Food>(predicate: #Predicate { $0.name == "Super Torta" })
        fetchedFoods = try context.fetch(fetchDescriptor)
        #expect(fetchedFoods.count == 1, "After updating, exactly one food item with the new name should exist.")
        let updatedFood = try #require(fetchedFoods.first)
        #expect(updatedFood.price == 125, "The price should be updated.")
        
        // --- DELETE ---
        context.delete(updatedFood)
        try context.save()
        
        fetchDescriptor = FetchDescriptor<Food>()
        fetchedFoods = try context.fetch(fetchDescriptor)
        #expect(fetchedFoods.isEmpty, "After deletion, the database should be empty.")
    }

    @Test("Model Initialization Test")
    func testFoodModelInitialization() {
        let name = "Enchiladas Suizas"
        let price = 150
        let info = "Green salsa enchiladas with chicken and cheese."
        
        let food = Food(id: UUID(), name: name, price: price, info: info)
        
        #expect(food.name == name)
        #expect(food.price == price)
        #expect(food.info == info)
        #expect(food.id != UUID(), "A valid UUID should be generated upon initialization.")
    }
}
