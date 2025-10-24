//
//  ShoppingItemListViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI

@MainActor
final class ShoppingItemListViewModel: ObservableObject {
    
    @Published var searchText: String = ""
    @Published var items: [ShoppingItem]
    @Published var pendingDeleteIndex: Int?
    @Published var isShowingDeleteAlert = false
    @Published var isShowingBulkDeleteConfirm = false
    
    @Published private(set) var navTitle: String
    
    init(items: [ShoppingItem] = [], navTitle: String = "Новый год") {
        self.items = items
        self.navTitle = navTitle
    }
    
    var filteredIndices: [Int] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !query.isEmpty else { return Array(items.indices) }
        return items.indices.filter { items[$0].title.lowercased().contains(query) }
    }
    
    var exportText: String {
        items.map { item in
            let mark = item.isPurchased ? "✓" : "◻︎"
            return "\(mark) \(item.title) — \(item.quantity) шт."
        }
        .joined(separator: "\n")
    }
    
    func requestDelete(at index: Int) {
        pendingDeleteIndex = index
        isShowingDeleteAlert = true
    }
    
    func confirmDelete(at index: Int) {
        deleteItem(at: index)
    }
    
    func deleteItem(at index: Int) {
        guard items.indices.contains(index) else { return }
        items.remove(at: index)
    }
    
    func addItem() {
        items.append(ShoppingItem(title: "Новый товар", quantity: 1, isPurchased: false))
    }
    
    func editItem(at index: Int) {
        // TODO: роутинг на экран редактирования
    }
    
    func sortAlphabetically() {
        items.sort { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
    }
    
    func uncheckAllItems() {
        for item in items.indices { items[item].isPurchased = false }
    }
    
    func deletePurchasedItems() {
        items.removeAll { $0.isPurchased }
    }
}
