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
    
    @State private var pendingDeleteIndex: Int? = nil
    @State private var isShowingDeleteAlert = false
    
    @State private var isShowingBulkDeleteConfirm = false
    
    init(items: [ShoppingItem] = []) {
        _items = State(initialValue: items)
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            
            if items.isEmpty { emptyState } else { contentList }
        }
        .tint(.slTurquoise)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) {
            VStack(spacing: 15) {
                header
                searchField
            }
            .background(Color.slBackground)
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
       
        .alert("Удаление товара", isPresented: $isShowingDeleteAlert, presenting: pendingDeleteIndex) { idx in
                    Button("Отменить", role: .cancel) {}
               
                    Button("Удалить", role: .destructive) {
                        deleteItem(at: idx)
                    }
                } message: { _ in
                    Text("Вы действительно хотите удалить товар?")
                }
                .alert("Удаление купленных товаров", isPresented: $isShowingBulkDeleteConfirm) {
                            Button("Отменить", role: .cancel) {}
                            Button("Удалить", role: .destructive) { deletePurchasedItems() }
                        } message: {
                            Text("Вы действительно хотите\n удалить все купленные товары?")
                        }
                    }
    
    private var emptyState: some View {
        GeometryReader { proxy in
            VStack {
                Spacer(minLength: 0)
                
                ItemsListEmptyPlaceholder()
                    .frame(maxWidth: min(proxy.size.width * 0.9, 360))
                    .padding(.horizontal, 16)
                
                Spacer(minLength: 100)
            }
            .frame(width: proxy.size.width, height: proxy.size.height, alignment: .center)
        }
    }
    
    private var header: some View {
        HStack(spacing: 18) {
            Button { /* back */ } label: { Image(systemName: "chevron.left") }
                .frame(width: 8, height: 16)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Text("Новый год")
                .font(.medium17)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Spacer()
            
            Menu {
                           // 1) Сортировка по алфавиту
                           Button {
                               sortAlphabetically()
                           } label: {
                               Label("Сортировать по Алфавиту", systemImage: "arrow.up.arrow.down")
                           }

                           // 2) Поделиться
                           ShareLink(item: exportText) {
                               Label("Поделиться", systemImage: "square.and.arrow.up")
                           }

                           // 3) Снять отметки со всех товаров
                           Button {
                               uncheckAllItems()
                           } label: {
                               Label("Снять отметки со всех товаров", systemImage: "arrow.2.circlepath")
                           }

                           // 4) Удалить купленные товары (destructive)
                           Button(role: .destructive) {
                               isShowingBulkDeleteConfirm = true
                           } label: {
                               Label("Удалить купленные товары", systemImage: "trash")
                           }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.system(size: 24))
            }
            .foregroundStyle(.slTextForegroundMainInverted)
        }
        .padding(.top, 11)
        .padding(.horizontal, 26)
        .background(Color.slBackground)
    }
    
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
    
    private var contentList: some View {
        List {
            ForEach(filteredIndices, id: \.self) { idx in
                ShoppingItemCell(item: $items[idx])
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            pendingDeleteIndex = idx
                                                        isShowingDeleteAlert = true
                        } label: {
                            Image("trash")
                                .tint(.slSystemRed)
                        }
                        
                        Button {
                            editItem(at: idx)
                        } label: {
                            Image(systemName: "square.and.pencil")
                        }
                        .tint(.slSystemGrey)
                    }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .listRowSpacing(12)
        .padding(.top, 10)
    }
    
    private var exportText: String {
           // текст для ShareLink
           let lines = items.map { item in
               let mark = item.isPurchased ? "✓" : "◻︎"
               return "\(mark) \(item.title) — \(item.quantity) шт."
           }
           return lines.joined(separator: "\n")
       }

       private func sortAlphabetically() {
           items.sort { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
       }

       private func uncheckAllItems() {
           for item in items.indices { items[item].isPurchased = false }
       }

       private func deletePurchasedItems() {
           items.removeAll { $0.isPurchased }
       }
    
    private var filteredIndices: [Int] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if query.isEmpty { return Array(items.indices) }
        return items.indices.filter { items[$0].title.lowercased().contains(query) }
    }
    
    private func addItem() {
        items.append(ShoppingItem(title: "Новый товар", quantity: 1, isPurchased: false))
    }
    
    private func editItem(at index: Int) {
    }
    
    private func deleteItem(at index: Int) {
        items.remove(at: index)
    }
}

#Preview("Empty – Light") {
    ShoppingItemListView(items: [])
        .preferredColorScheme(.light)
}

#Preview("Empty – Dark") {
    ShoppingItemListView(items: [])
        .preferredColorScheme(.dark)
}

#Preview("Data - Light ") {
    ShoppingItemListView(items: [
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "Чайник", quantity: 2, isPurchased: true)
    ])
    .preferredColorScheme(.light)
}

#Preview("Data - Dark") {
    ShoppingItemListView(items: [
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "текст", quantity: 2, isPurchased: false),
        ShoppingItem(title: "Чайник", quantity: 2, isPurchased: true)
    ])
    .preferredColorScheme(.dark)
}
