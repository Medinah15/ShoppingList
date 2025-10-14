//
//  ListItem.swift
//  ShoppingList28
//
//  Created by Rodion Kim on 2025/10/14.
//

import SwiftUI
import SwiftData

@Observable
class ListItem {
    let id: UUID
    var title: String
    var quantity: Int
    var isPurchased: Bool
    
    init(
        id: UUID,
        title: String,
        quantity: Int,
        isPurchased: Bool
    ) {
        self.id = id
        self.title = title
        self.quantity = quantity
        self.isPurchased = isPurchased
    }
}
