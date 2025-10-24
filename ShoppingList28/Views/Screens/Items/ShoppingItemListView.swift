//
//  ShoppingListView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 23.10.25.
//
// ShoppingItemListView.swift
import SwiftUI
import SwiftData

struct ShoppingItemListView: View {
    @EnvironmentObject private var router: AppRouter
    @Environment(\.modelContext) private var context
    
    @StateObject private var viewModel: ShoppingItemListViewModel
    
    init(items: [ShoppingItem] = [], navTitle: String = "Новый год", listId: UUID? = nil) {
        _viewModel = StateObject(
            wrappedValue: ShoppingItemListViewModel(items: items, navTitle: navTitle, listId: listId)
        )
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            if viewModel.items.isEmpty { emptyState } else { contentList }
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
                presentCreateItem()
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 20)
            .background(Color.slBackground)
        }
        .alert(
            "Удаление товара",
            isPresented: $viewModel.isShowingDeleteAlert,
            presenting: viewModel.pendingDeleteIndex
        ) { idx in
            Button("Отменить", role: .cancel) {}
            Button("Удалить", role: .destructive) {
                viewModel.confirmDelete(at: idx, context: context)
            }
        } message: { _ in
            Text("Вы действительно хотите удалить товар?")
        }
        .alert("Удаление купленных товаров", isPresented: $viewModel.isShowingBulkDeleteConfirm) {
            Button("Отменить", role: .cancel) {}
            Button("Удалить", role: .destructive) { viewModel.deletePurchasedItems(context: context) }
        } message: {
            Text("Вы действительно хотите\n удалить все купленные товары?")
        }
        .onAppear {
            
            viewModel.loadFromStore(context: context)
            
            router.onItemFormSubmit = { newItem in
                viewModel.insertItem(newItem, context: context)
            }
            
            router.onItemFormUpdate = { index, newTitle, newQty, newUnit in
                viewModel.updateItem(at: index, title: newTitle, quantity: newQty, unit: newUnit, context: context)
            }
        }
    }
    
    private var header: some View {
        HStack(spacing: 18) {
            Button { router.pop() } label: {
                Image(systemName: "chevron.left")
            }
            .frame(width: 8, height: 16)
            .foregroundStyle(.slTextForegroundMainInverted)
            
            Text(viewModel.navTitle)
                .font(.medium17)
                .foregroundStyle(.slTextForegroundMainInverted)
            
            Spacer()
            
            Menu {
                Button { viewModel.sortAlphabetically() } label: {
                    Label("Сортировать по Алфавиту", systemImage: "arrow.up.arrow.down")
                }
                ShareLink(item: viewModel.exportText) {
                    Label("Поделиться", systemImage: "square.and.arrow.up")
                }
                Button { viewModel.uncheckAllItems(context: context) } label: {
                    Label("Снять отметки со всех товаров", systemImage: "arrow.2.circlepath")
                }
                Button(role: .destructive) {
                    viewModel.isShowingBulkDeleteConfirm = true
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
            TextField("Поиск", text: $viewModel.searchText)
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
    
    private var emptyState: some View {
        GeometryReader { proxy in
            VStack(spacing: 16) {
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
            ForEach(viewModel.filteredIndices, id: \.self) { idx in
                ShoppingItemCell(
                    item: $viewModel.items[idx],
                    onTogglePurchased: { viewModel.togglePurchased(at: idx, context: context) } 
                )
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    
                    Button {
                        viewModel.requestDelete(at: idx)
                    } label: {
                        Image("trash")
                    }
                    .tint(.slSystemRed)
                    
                    Button {
                        router.tempEditingItem = viewModel.items[idx]
                        router.present(
                            .itemFormEdit(
                                existing: viewModel.items.map { $0.title },
                                index: idx
                            )
                        )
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
    
    private func presentCreateItem() {
        let existing = viewModel.items.map { $0.title }
        router.present(.itemFormCreate(existing: existing))
    }
}
