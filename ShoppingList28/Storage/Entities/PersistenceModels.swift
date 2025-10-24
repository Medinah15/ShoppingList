//
//  PersistenceModels.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI
import SwiftData

@Model
final class ListEntity {
    @Attribute(.unique) var id: UUID
    var title: String
    var colorToken: String
    var iconName: String
    @Relationship(deleteRule: .cascade, inverse: \ShoppingItemEntity.list)
    var items: [ShoppingItemEntity] = []
    
    init(id: UUID = UUID(), title: String, colorToken: String, iconName: String) {
        self.id = id
        self.title = title
        self.colorToken = colorToken
        self.iconName = iconName
    }
    
    var completedCount: Int { items.filter { $0.isPurchased }.count }
    var totalCount: Int { items.count }
}

@Model
final class ShoppingItemEntity {
    @Attribute(.unique) var id: UUID
    var title: String
    var quantity: Int
    var unit: String
    var isPurchased: Bool
    var list: ListEntity?
    
    init(id: UUID = UUID(), title: String, quantity: Int, unit: String, isPurchased: Bool, list: ListEntity?) {
        self.id = id
        self.title = title
        self.quantity = quantity
        self.unit = unit
        self.isPurchased = isPurchased
        self.list = list
    }
}
