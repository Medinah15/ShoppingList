//
//  BaseTextField.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 08.10.25.
//
import SwiftUI

enum InputType {
    case list
    case product
}

struct BaseTextField: View {
    
    @Binding var text: String
    let existingItems: [String]
    let inputType: InputType
    
    @State private var showError = false
    @FocusState private var isFocused: Bool
    
    var onValidationChange: ((Bool) -> Void)?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            inputField
            errorLabel
        }
        .animation(.easeInOut, value: showError)
    }
    
    // MARK: - Subviews
    private var inputField: some View {
        TextField("", text: $text,
                  prompt: Text(placeholder).foregroundStyle(.slHint)
        )
        .foregroundStyle(.slTextForegroundSecondary)
        .tint(showError ? .slSystemRed : .slTurquoise)
        .font(.regular17)
        .padding(.horizontal, 16)
        .frame(height: 54)
        .background(fieldBackground)
        .focused($isFocused)
        .onChange(of: text, initial: false) { _, newValue in
            validateInput(newValue)
        }
        .overlay(alignment: .trailing) { trailingClearButton }
    }
    
    private var trailingClearButton: some View {
        Group {
            if !text.isEmpty {
                Button {
                    text = ""
                    showError = false
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.slClearIconGlyph, .slHint)
                }
                .padding(.trailing, 16)
            }
        }
    }
    
    private var fieldBackground: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(.slTileBackground)
            .stroke(showError ? .slSystemRed : .clear, lineWidth: 1)
    }
    
    private var errorLabel: some View {
        Group {
            if showError {
                Text(errorMessage)
                    .font(.regular13)
                    .foregroundStyle(.slSystemRed)
                    .padding(.horizontal, 8)
                    .transition(.opacity.combined(with: .slide))
            }
        }
    }
    
    private var errorMessage: String {
        switch inputType {
        case .list:
            return "Это название уже используется, пожалуйста, измените его."
        case .product:
            return "Этот товар уже есть в списке, добавьте другой"
        }
    }
    
    private var placeholder: LocalizedStringKey {
        switch inputType {
        case .list:    "Введите название списка"
        case .product: "Введите название товара"
        }
    }
    
    private func validateInput(_ value: String) {
        if value.isEmpty {
            showError = false
            onValidationChange?(false)
        } else {
            let trimmed = value.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
            let isError = existingItems.contains { $0.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) == trimmed }
            showError = isError
            onValidationChange?(isError)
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
                text: $text,
                existingItems: ["Новый год", "Кошке", "Вечеринка малого"],
                inputType: .list
            )
            BaseTextField(
                text: $text,
                existingItems: ["Хлеб", "Молоко", "Чайник"],
                inputType: .product
            )
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.slBackground)
    }
}

#Preview("Light") {
    _BaseTextFieldPreview()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.slBackground)
}

#Preview("Dark") {
    _BaseTextFieldPreview()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.slBackground)
        .preferredColorScheme(.dark)
}
