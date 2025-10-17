//
//   ListItem.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 15.10.25.
//
import SwiftUI

struct ListItem: Identifiable {
    let id = UUID()
    let title: String
    let color: Color
    let iconName: String
    let completed: Int
    let total: Int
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
