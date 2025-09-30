//
//  FoodMenu.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import SwiftUI
import SwiftData

@main
struct FoodMenuApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Food.self)
    }
}
