//
//  ContentView.swift
//  ShoppingList28
//
//  Created by Nikita Tsomuk on 29.09.2025.
//
import SwiftUI

struct ContentView: View {
    @StateObject private var router = AppRouter()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            MyListsView(lists: [])
                .environmentObject(router)
                .navigationBarBackButtonHidden(true)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .myLists:
                        MyListsView(lists: [])
                            .environmentObject(router)
                        
                    case .shoppingItems(let list):
                        ShoppingItemListView(items: [], navTitle: list.title, listId: list.id)
                            .environmentObject(router)
                        
                    case .listEditorCreate:
                        ListCreationOrEditingView(
                            viewModel: ListEditorViewModel(
                                mode: .create,
                                existingListTitles: router.existingListTitles,
                                onSubmit: { title, color, icon in
                                    let item = ListItem(
                                        title: title,
                                        color: color,
                                        iconName: icon,
                                        completed: 0,
                                        total: 0
                                    )
                                    router.onListEditorSubmit?(item)
                                }
                            )
                        )
                        .environmentObject(router)
                        
                    case .listEditorEdit(let item):
                        ListCreationOrEditingView(
                            viewModel: ListEditorViewModel(
                                mode: .edit(item),
                                existingListTitles: router.existingListTitles,
                                onSubmit: { title, color, icon in
                                    router.onListEditorUpdate?(item.id, title, color, icon)
                                }
                            )
                        )
                        .environmentObject(router)
                        
                    case .itemFormCreate, .itemFormEdit:
                        
                        EmptyView()
                    }
                }
            
                .sheet(item: $router.sheet) { route in
                    switch route {
                    case .itemFormCreate(let existing):
                        
                        ShoppingItemFormView(
                            mode: .create,
                            existingItems: existing,
                            onSubmit: { title, qty, unit in
                                let item = ShoppingItem(
                                    title: title,
                                    quantity: Int(qty),
                                    isPurchased: false,
                                    unit: unit
                                )
                                router.onItemFormSubmit?(item)
                                router.dismiss()
                            }
                        )
                        
                    case .itemFormEdit(let existing, let index):
                        
                        let editing = router.tempEditingItem
                        ShoppingItemFormView(
                            mode: .edit,
                            existingItems: existing,
                            initialText: editing?.title ?? "",
                            initialQuantity: editing.map { String($0.quantity) } ?? "",
                            initialUnit: editing?.unit ?? "шт",
                            onSubmit: { title, qty, unit in
                                router.onItemFormUpdate?(index, title, Int(qty), unit)
                                router.dismiss()
                            }
                        )
                        
                    default:
                        EmptyView()
                    }
                }
        }
    }
}
