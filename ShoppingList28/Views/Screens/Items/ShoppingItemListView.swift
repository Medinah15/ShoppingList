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
    
    private var header: some View {
        HStack(spacing: 18) {
            Button { /* back */ } label: { Image(systemName: "chevron.left") }
                .frame(width: 8, height: 16)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Text("Новый год")
                .font(.medium17)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Spacer()
            
            Button { /* menu */ } label: {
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
