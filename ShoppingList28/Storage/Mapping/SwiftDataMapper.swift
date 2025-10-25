//
//  SwiftDataMapper.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI

extension ListItem {
    init(entity: ListEntity) {
        self.init(
            id: entity.id,
            title: entity.title,
            color: Color.fromToken(entity.colorToken),
            iconName: entity.iconName,
            completed: entity.completedCount,
            total: entity.totalCount
        )
    }
}

extension ShoppingItem {
    convenience init(entity: ShoppingItemEntity) {
        self.init(
            id: entity.id,
            title: entity.title,
            quantity: entity.quantity,
            isPurchased: entity.isPurchased,
            unit: entity.unit
        )
    }
}
