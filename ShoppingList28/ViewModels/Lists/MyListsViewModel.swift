//
//  MyListsViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI

@MainActor
final class MyListsViewModel: ObservableObject {
    
    @Published var lists: [ListItem]
    @Published var pendingDeleteIndex: Int?
    @Published var isShowingDeleteAlert = false
    
    init(lists: [ListItem] = []) {
        self.lists = lists
    }
    
    func requestDelete(for id: UUID) {
        if let idx = lists.firstIndex(where: { $0.id == id }) {
            pendingDeleteIndex = idx
            isShowingDeleteAlert = true
        }
    }
    
    func deleteList(at index: Int) {
        guard lists.indices.contains(index) else { return }
        lists.remove(at: index)
    }
    
    func sortAlphabetically() {
        lists.sort { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
    }
    
    func duplicate(at index: Int) {
        guard lists.indices.contains(index) else { return }
        let src = lists[index]
        let copy = ListItem(
            title: uniqueTitle(basedOn: src.title),
            color: src.color,
            iconName: src.iconName,
            completed: src.completed,
            total: src.total
        )
        lists.insert(copy, at: index + 1)
    }
    
    func edit(at index: Int) {
        // TODO: открыть экран редактирования списка (роутинг/координатор)
    }
    
    private func uniqueTitle(basedOn title: String) -> String {
        var candidate = "\(title) копия"
        var counter = 2
        let existing = Set(lists.map { $0.title.lowercased() })
        while existing.contains(candidate.lowercased()) {
            candidate = "\(title) копия \(counter)"
            counter += 1
        }
        return candidate
    }
}
