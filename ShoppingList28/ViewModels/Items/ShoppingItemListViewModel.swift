//
//  ShoppingItemListViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//
import SwiftUI
import SwiftData

@MainActor
final class ShoppingItemListViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var items: [ShoppingItem]
    @Published var pendingDeleteIndex: Int?
    @Published var isShowingDeleteAlert = false
    @Published var isShowingBulkDeleteConfirm = false
    
    @Published private(set) var navTitle: String
    private let listId: UUID?
    
    init(items: [ShoppingItem] = [], navTitle: String = "Новый год", listId: UUID? = nil) {
        self.items = items
        self.navTitle = navTitle
        self.listId = listId
    }
    
    func loadFromStore(context: ModelContext) {
        guard let listId else { return }
        let fetchDescriptor = FetchDescriptor<ListEntity>(predicate: #Predicate { $0.id == listId })
        if let list = (try? context.fetch(fetchDescriptor))?.first {
            self.items = list.items
                .map(ShoppingItem.init(entity:))
                .sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
        }
    }
    
    func addItem(context: ModelContext) {
        guard let listId else { return }
        guard let list = fetchListEntity(id: listId, in: context) else { return }
        
        let newEntity = ShoppingItemEntity(
            title: "Новый товар",
            quantity: 1,
            unit: "шт",
            isPurchased: false,
            list: list
        )
        list.items.append(newEntity)
        try? context.save()
        
        self.items.append(ShoppingItem(entity: newEntity))
    }
    
    func insertItem(_ item: ShoppingItem, context: ModelContext) {
        guard let listId else { return }
        guard let list = fetchListEntity(id: listId, in: context) else { return }
        
        let newEntity = ShoppingItemEntity(
            id: item.id,
            title: item.title,
            quantity: item.quantity,
            unit: item.unit,
            isPurchased: item.isPurchased,
            list: list
        )
        list.items.append(newEntity)
        try? context.save()
        self.items.append(item)
    }
    
    func updateItem(at index: Int, title: String, quantity: Int, unit: String, context: ModelContext) {
        guard items.indices.contains(index) else { return }
        let id = items[index].id
        guard let entity = fetchItemEntity(id: id, in: context) else { return }
        
        entity.title = title
        entity.quantity = quantity
        entity.unit = unit
        try? context.save()
        
        items[index].title = title
        items[index].quantity = quantity
        items[index].unit = unit
    }
    
    func togglePurchased(at index: Int, context: ModelContext) {
        guard items.indices.contains(index) else { return }
        let id = items[index].id
        guard let entity = fetchItemEntity(id: id, in: context) else { return }
        
        entity.isPurchased.toggle()
        try? context.save()
        items[index].isPurchased = entity.isPurchased
    }
    
    func deleteItem(at index: Int, context: ModelContext) {
        guard items.indices.contains(index) else { return }
        let id = items[index].id
        if let entity = fetchItemEntity(id: id, in: context) {
            context.delete(entity)
            try? context.save()
        }
        items.remove(at: index)
    }
    
    func uncheckAllItems(context: ModelContext) {
        let ids = items.map { $0.id }
        let fetchDescriptor = FetchDescriptor<ShoppingItemEntity>(predicate: #Predicate { ids.contains($0.id) })
        if let entities = try? context.fetch(fetchDescriptor) {
            entities.forEach { $0.isPurchased = false }
            try? context.save()
            for item in items.indices { items[item].isPurchased = false }
        }
    }
    
    func deletePurchasedItems(context: ModelContext) {
        let purchasedIds = items.filter { $0.isPurchased }.map { $0.id }
        guard !purchasedIds.isEmpty else { return }
        let fetchDescriptor = FetchDescriptor<ShoppingItemEntity>(predicate: #Predicate { purchasedIds.contains($0.id) })
        if let entities = try? context.fetch(fetchDescriptor) {
            entities.forEach { context.delete($0) }
            try? context.save()
            items.removeAll { $0.isPurchased }
        }
    }
    
    var filteredIndices: [Int] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !query.isEmpty else { return Array(items.indices) }
        return items.indices.filter { items[$0].title.lowercased().contains(query) }
    }
    
    var exportText: String {
        items.map { item in
            let mark = item.isPurchased ? "✓" : "◻︎"
            return "\(mark) \(item.title) — \(item.quantity) \(item.unit)"
        }
        .joined(separator: "\n")
    }
    
    func requestDelete(at index: Int) { pendingDeleteIndex = index; isShowingDeleteAlert = true }
    func confirmDelete(at index: Int, context: ModelContext) { deleteItem(at: index, context: context) }
    
    func sortAlphabetically() {
        items.sort { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
    }
    
    @inline(__always)
    private func fetchListEntity(id: UUID, in context: ModelContext) -> ListEntity? {
        let fetchDescriptor = FetchDescriptor<ListEntity>(predicate: #Predicate { $0.id == id })
        return (try? context.fetch(fetchDescriptor))?.first
    }
    
    @inline(__always)
    private func fetchItemEntity(id: UUID, in context: ModelContext) -> ShoppingItemEntity? {
        let fetchDescriptor = FetchDescriptor<ShoppingItemEntity>(predicate: #Predicate { $0.id == id })
        return (try? context.fetch(fetchDescriptor))?.first
    }
}
