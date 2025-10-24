//
//  AppRouter.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//
import SwiftUI

@MainActor
final class AppRouter: ObservableObject {
    
    @Published var path: [Route] = []
    @Published var sheet: Route?
    @Published var existingListTitles: [String] = []
    
    var onListEditorSubmit: ((ListItem) -> Void)?
    var onListEditorUpdate: ((UUID, String, Color, String) -> Void)?
    var onItemFormSubmit: ((ShoppingItem) -> Void)?
    var onItemFormUpdate: ((Int, String, Int, String) -> Void)?
    var tempEditingItem: ShoppingItem?
    
    func push(_ route: Route) { path.append(route) }
    func pop() { _ = path.popLast() }
    func popToRoot() { path.removeAll() }
    
    func present(_ route: Route) { sheet = route }
    func dismiss() { sheet = nil }
}
