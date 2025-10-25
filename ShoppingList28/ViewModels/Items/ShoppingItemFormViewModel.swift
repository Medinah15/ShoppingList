//
//  ShoppingItemFormViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI
import Combine

@MainActor
final class ShoppingItemFormViewModel: ObservableObject {
    
    @Published var text: String
    @Published var quantity: String
    @Published var unit: String
    @Published var hasValidationError: Bool = false
    
    let mode: ShoppingItemFormMode
    let existingItems: [String]
    let allUnits = ["шт", "кг", "г", "л", "мл"]
    
    var isFormValid: Bool {
        !text.trimmingCharacters(in: .whitespaces).isEmpty &&
        !quantity.trimmingCharacters(in: .whitespaces).isEmpty &&
        !hasValidationError
    }
    
    var suggestions: [String] {
        guard !text.isEmpty else { return [] }
        return existingItems.filter {
            $0.localizedCaseInsensitiveContains(text) &&
            !$0.isEmpty && $0 != text
        }
    }
    
    var onSubmit: ((String, Double, String) -> Void)?
    
    init(
        mode: ShoppingItemFormMode,
        existingItems: [String],
        initialText: String = "",
        initialQuantity: String = "",
        initialUnit: String = "шт",
        onSubmit: ((String, Double, String) -> Void)? = nil
    ) {
        self.mode = mode
        self.existingItems = existingItems
        self.text = initialText
        self.quantity = initialQuantity
        self.unit = initialUnit
        self.onSubmit = onSubmit
    }
    
    func onTitleValidationChange(_ isError: Bool) {
        hasValidationError = isError
    }
    
    func onQuantityChange(_ newValue: String) {
        quantity = newValue.validatedAsDecimalInput()
    }
    
    func selectUnit(_ value: String) {
        unit = value
    }
    
    @discardableResult
    func save() -> Bool {
        guard isFormValid else { return false }
        let qty = Double(quantity) ?? 0
        onSubmit?(text.trimmingCharacters(in: .whitespacesAndNewlines), qty, unit)
        return true
    }
    
    func applySuggestion(_ value: String) {
        text = value
    }
}
