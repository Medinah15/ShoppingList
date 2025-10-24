//
//  MyListsViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI
import SwiftData

@MainActor
final class MyListsViewModel: ObservableObject {
    @Published var lists: [ListItem]
    @Published var pendingDeleteIndex: Int?
    @Published var isShowingDeleteAlert = false
    
    init(lists: [ListItem] = []) {
        self.lists = lists
    }
    
    func loadFromStore(context: ModelContext) {
        let descriptor = FetchDescriptor<ListEntity>(
            sortBy: [SortDescriptor(\.title, order: .forward)]
        )
        if let entities = try? context.fetch(descriptor) {
            self.lists = entities.map(ListItem.init(entity:))
        }
    }
    
    func createList(title: String, color: Color, icon: String, context: ModelContext) {
        let entity = ListEntity(title: title, colorToken: color.tokenName, iconName: icon)
        context.insert(entity)
        try? context.save()
        self.lists.append(ListItem(entity: entity))
    }
    
    func updateList(id: UUID, title: String, color: Color, icon: String, context: ModelContext) {
        guard let list = fetchListEntity(id: id, in: context) else { return }
        list.title = title
        list.colorToken = color.tokenName
        list.iconName = icon
        try? context.save()
        if let idx = lists.firstIndex(where: { $0.id == id }) {
            lists[idx] = ListItem(entity: list)
        }
    }
    
    func requestDelete(for id: UUID) {
        if let idx = lists.firstIndex(where: { $0.id == id }) {
            pendingDeleteIndex = idx
            isShowingDeleteAlert = true
        }
    }
    
    func deleteList(at index: Int, context: ModelContext) {
        guard lists.indices.contains(index) else { return }
        let id = lists[index].id
        if let entity = fetchListEntity(id: id, in: context) {
            context.delete(entity)
            try? context.save()
        }
        lists.remove(at: index)
    }
    
    func sortAlphabetically() {
        lists.sort { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
    }
    
    func duplicate(at index: Int, context: ModelContext) {
        guard lists.indices.contains(index) else { return }
        let src = lists[index]
        guard let entity = fetchListEntity(id: src.id, in: context) else { return }
        
        let copy = ListEntity(
            title: src.title,
            colorToken: entity.colorToken,
            iconName: entity.iconName
        )
        
        for item in entity.items {
            let clone = ShoppingItemEntity(
                title: item.title,
                quantity: item.quantity,
                unit: item.unit,
                isPurchased: item.isPurchased,
                list: copy
            )
            copy.items.append(clone)
        }
        
        context.insert(copy)
        try? context.save()
        lists.insert(ListItem(entity: copy), at: index + 1)
    }
    
    @inline(__always)
    private func fetchListEntity(id: UUID, in context: ModelContext) -> ListEntity? {
        let descriptor = FetchDescriptor<ListEntity>(
            predicate: #Predicate { $0.id == id }
        )
        return (try? context.fetch(descriptor))?.first
    }
}
