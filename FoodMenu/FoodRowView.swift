//
//  FoodRowView.swift
//  FoodMenu
//
//  Created by Bruno Rivera on 29/09/25.
//

import SwiftUI

struct FoodRowView: View {
    let food: Food

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text(food.name)
                    .font(.headline)
                    .lineLimit(1)

                Text(food.info)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()
            
            Text("$\(food.price) MXN")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 3)
    }
}

#Preview {
    FoodRowView(food: Food(id: UUID(), name: "Burger", price: 109, info: "This is a placeholder"))
}
