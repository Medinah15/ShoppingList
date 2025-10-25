//
//  Route.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI

enum Route: Hashable, Identifiable {
    case myLists
    case listEditorCreate
    case listEditorEdit(ListItem)
    case shoppingItems(ListItem)
    case itemFormCreate(existing: [String])
    case itemFormEdit(existing: [String], index: Int)
    
    var id: String {
        switch self {
        case .myLists: return "myLists"
        case .listEditorCreate: return "listEditorCreate"
        case .listEditorEdit(let item): return "listEditorEdit-\(item.id)"
        case .shoppingItems(let item): return "shoppingItems-\(item.id)"
        case .itemFormCreate: return "itemFormCreate"
        case .itemFormEdit(_, let idx): return "itemFormEdit-\(idx)"
        }
    }
}
