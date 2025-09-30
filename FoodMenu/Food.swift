//
//  Food.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import Foundation
import SwiftData

@Model
final class Food : Identifiable {
    var id = UUID()
    var name : String
    var price : Int
    var info : String
    
    init(id: UUID, name: String, price: Int, info: String) {
        self.id = id
        self.name = name
        self.price = price
        self.info = info
    }
}
