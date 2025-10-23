//
//  ShoppingListView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 23.10.25.
//
import SwiftUI

struct ShoppingItemListView: View {
    
    @State private var searchText: String = ""
    @State private var items: [ShoppingItem]
    
    init(items: [ShoppingItem] = [
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "Чайник", quantity: 2, isPurchased: true)
    ]) {
        _items = State(initialValue: items)
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            
            List {
                ForEach(filteredIndices, id: \.self) { idx in
                    ShoppingItemCell(item: $items[idx])
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                            } label: { Image( "trash") }
                                .tint(.slSystemRed)
                            
                            Button {
                            } label: { Image(systemName: "square.and.pencil") }
                                .tint(.slSystemGrey)
                        }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        
        .safeAreaInset(edge: .bottom) {
            BaseButton(title: "Добавить товар", isActive: true) {
                addItem()
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 20)
            .background(Color.slBackground)
        }
        
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) {
            VStack(spacing: 15) {
                header
                searchField
            }
        }
    }
    // MARK: - Header
    private var header: some View {
        HStack(spacing: 12) {
            Button { /* back */ } label: { Image(systemName: "chevron.left") }
                .frame(width: 8, height: 16)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Text("Новый год")
                .font(.medium17)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Spacer()
            Button { /* menu */ } label: { Image(systemName: "ellipsis.circle") }
                .font(.system(size: 24))
                .foregroundStyle(.slTextForegroundMainInverted)
        }
        .padding(.top, 8)
        .padding(.horizontal, 26)
        .padding(.bottom, 8)
        .background(Color.slBackground)
    }
    
    // MARK: - Search
    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.slHint)
            TextField("Поиск", text: $searchText)
                .font(.regular17)
                .foregroundStyle(.slHint)
        }
        .padding(.horizontal, 12)
        .frame(height: 44)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.slSearchFieldBackground)
        )
        .padding(.horizontal, 16)
        .padding(.bottom, 8)
        .background(Color.slBackground)
    }
    
    // MARK: - Filtering
    private var filteredIndices: [Int] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if query.isEmpty { return Array(items.indices) }
        return items.indices.filter { items[$0].title.lowercased().contains(query) }
    }
    
    // MARK: - Actions
    private func addItem() {
        items.append(ShoppingItem(title: "Новый товар", quantity: 1, isPurchased: false))
    }
    
    private func editItem(at index: Int) {
        
    }
    
    private func deleteItem(at index: Int) {
        
    }
}

#Preview("ShoppingList Light") {
    ShoppingItemListView()
        .preferredColorScheme(.light)
}

#Preview("ShoppingList Dark") {
    ShoppingItemListView()
        .preferredColorScheme(.dark)
}
