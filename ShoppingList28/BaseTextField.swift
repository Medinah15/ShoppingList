//
//  BaseTextField.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 08.10.25.
//
import SwiftUI

// MARK: - InputType
enum InputType {
    case list
    case product
}

// MARK: - BaseTextField
struct BaseTextField: View {
    
    // MARK: - Properties
    let placeholder: String
    @Binding var text: String
    let existingItems: [String]
    let inputType: InputType
    
    // MARK: - State
    @State private var showError = false
    @FocusState private var isFocused: Bool
    
    // MARK: - Computed
    private var errorMessage: String {
        switch inputType {
        case .list:
            return "Это название уже используется, пожалуйста, измените его."
        case .product:
            return "Этот товар уже есть в списке, добавьте другой"
        }
    }
    
    private var hasError: Bool {
        showError
    }
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ZStack(alignment: .trailing) {
                TextField(placeholder, text: $text,
                          prompt: Text(placeholder).foregroundColor(Color("slHint"))
                )
                .foregroundColor(Color("slTextForegroundSecondary"))
                .tint(hasError ? Color("slSystemRed") : Color("slTurquoise"))
                .font(.regular17)
                .padding(.horizontal, 16)
                .frame(height: 54)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color("slTileBackground"))
                        .stroke(hasError ? Color("slSystemRed") : Color.clear, lineWidth: 1)
                )
                .focused($isFocused)
                .onChange(of: text) { newValue in
                    validateInput(newValue)
                }
                .overlay(
                    HStack {
                        Spacer()
                        if !text.isEmpty {
                            Button {
                                text = ""
                                showError = false
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .symbolRenderingMode(.palette)
                                    .foregroundStyle(
                                        (Color("vector")),
                                        Color("slHint")
                                    )
                            }
                            .padding(.trailing, 16)
                        }
                    }
                )
            }
            
            if hasError {
                Text(errorMessage)
                    .font(.regular13)
                    .foregroundColor(Color("slSystemRed"))
                    .padding(.horizontal, 8)
                    .transition(.opacity.combined(with: .slide))
            }
        }
        .animation(.easeInOut, value: hasError)
    }
    
    // MARK: - Validation
    private func validateInput(_ value: String) {
        if value.isEmpty {
            showError = false
        } else {
            let trimmed = value.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
            showError = existingItems.contains { $0.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) == trimmed }
        }
    }
}

#Preview {
    _BaseTextFieldPreview()
}

private struct _BaseTextFieldPreview: View {
    @State private var text = ""
    var body: some View {
        VStack(spacing: 40) {
            BaseTextField(
                placeholder: "Введите название списка",
                text: $text,
                existingItems: ["Новый год", "Koshke", "Вечеринка малого"],
                inputType: .list
            )
            BaseTextField(
                placeholder: "Введите название товара",
                text: $text,
                existingItems: ["Хлеб", "Молоко", "Чайник"],
                inputType: .product
            )
        }
        .padding()
    }
}
