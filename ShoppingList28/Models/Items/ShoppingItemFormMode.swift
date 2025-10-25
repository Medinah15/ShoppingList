//
//  ShoppingItemFormMode.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import Foundation

enum ShoppingItemFormMode {
    case create
    case edit
    
    var title: String {
        switch self {
        case .create: return "Создание товара"
        case .edit:   return "Редактировать"
        }
    }
}
