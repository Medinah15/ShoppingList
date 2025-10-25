//
//   ListItem.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 15.10.25.
//
import SwiftUI

struct ListItem: Identifiable, Hashable, Equatable {
    let id: UUID
    let title: String
    let color: Color
    let iconName: String
    let completed: Int
    let total: Int
    
    init(
        id: UUID = UUID(),
        title: String,
        color: Color,
        iconName: String,
        completed: Int,
        total: Int
    ) {
        self.id = id
        self.title = title
        self.color = color
        self.iconName = iconName
        self.completed = completed
        self.total = total
    }
    
    static func == (lhs: ListItem, rhs: ListItem) -> Bool {
        return lhs.id == rhs.id &&
        lhs.title == rhs.title &&
        lhs.color == rhs.color &&
        lhs.iconName == rhs.iconName &&
        lhs.completed == rhs.completed &&
        rhs.total == lhs.total
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension ListItem {
    static let newYear = ListItem(
        title: "Новый год",
        color: .slAdditionalBlue,
        iconName: "calendar",
        completed: 10,
        total: 20
    )
    
    static let cat = ListItem(
        title: "Кошке",
        color: .slAdditionalGreen,
        iconName: "paw",
        completed: 1,
        total: 4
    )
    
    static let party = ListItem(
        title: "Вечеринка малого",
        color: .slAdditionalYellow,
        iconName: "gameController",
        completed: 9,
        total: 20
    )
    
    static let mock = newYear
    
    static let mockList: [ListItem] = [newYear, cat, party]
}
