import SwiftUI

enum ShoppingItemFormMode {
    case create
    case edit
    
    var title: String {
        switch self {
        case .create: return "Создание товара"
        case .edit: return "Редактировать"
        }
    }
}

/// Displays a structured form for creating or editing a shopping list item with fields for item name, quantity, and unit of measurement.
///
/// ### Features
/// - Text field with duplicate name validation.
/// - Numeric input field allowing integers and decimals.
/// - Inline validation feedback and dynamic button state.
///
/// ### Parameters
/// - `mode`: Defines whether the view is used for creating or editing an item.
/// - `existingItems`: A list of existing item names used to validate against duplicates.
///
/// ### Behavior
/// - Automatically validates the name and quantity fields.
/// - Prevents saving until the input is valid.
/// - Calls `saveItem()` on confirmation and dismisses itself using the environment’s `dismiss()`.
struct ShoppingItemFormView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var text: String = ""
    @State private var quantity: String = ""
    @State private var unit: String = "шт"
    @State private var hasValidationError = false
    
    let mode: ShoppingItemFormMode
    let existingItems: [String]
    let allUnits = ["шт", "кг", "г", "л", "мл"]
    
    var body: some View {
        VStack(spacing: 20) {
            header
            shoppingItemTitleTextField
            
            if !suggestions.isEmpty {
                suggestionList
            } else {
                HStack(spacing: 16) {
                    numberTextField
                    unitSelector
                }
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var header: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 2.5)
                .fill(.slLightGray)
                .frame(width: 36, height: 5)
                .padding(.top, 4)
            
            HStack {
                Button {
                    dismiss()
                } label: {
                    Text("Отменить")
                        .font(.regular17)
                        .foregroundStyle(.slHint)
                }
                
                Spacer()
                
                Text(mode.title)
                    .font(.semibold17)
                    .foregroundStyle(.slTextForegroundSecondary)
                
                Spacer()
                
                Button {
                    saveItem()
                    dismiss()
                } label: {
                    Text("Готово")
                        .font(.semibold17)
                        .foregroundStyle(isFormValid ? .slTurquoise : .slHint)
                }
                .disabled(!isFormValid)
            }
        }
    }
    
    private var shoppingItemTitleTextField: some View {
        BaseTextField(
            text: $text,
            existingItems: existingItems,
            inputType: .product,
            onValidationChange: { isError in hasValidationError = isError}
        )
    }
    
    private var numberTextField: some View {
        TextField("", text: $quantity, prompt: Text("Количество").foregroundStyle(.slHint))
            .keyboardType(.numberPad)
            .font(.regular17)
            .foregroundStyle(.slTextForegroundSecondary)
            .padding(.horizontal, 16)
            .frame(height: 54)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.slTileBackground)
            )
            .onChange(of: quantity) { _, newValue in
                quantity = newValue.validatedAsDecimalInput()
            }
    }
    
    private var unitSelector: some View {
        Menu {
            ForEach(allUnits, id: \.self) { unitOption in
                Button {
                    unit = unitOption
                } label: {
                    Label(unitOption, systemImage: unit == unitOption ? "checkmark" : "")
                }
            }
        } label: {
            HStack {
                Text("Ед.изм.:")
                    .font(.regular17)
                    .foregroundStyle(.slHint)
                
                Spacer()
                
                Text(unit)
                    .font(.regular17)
                    .foregroundStyle(.slTurquoise)
                
                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: 17, weight: .regular))
                    .foregroundStyle(.slTurquoise)
            }
            .padding(.horizontal, 16)
            .frame(height: 54)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.slTileBackground)
            )
        }
    }
    
    private var suggestionList: some View {
        VStack(spacing: 4) {
            ForEach(suggestions, id: \.self) { item in
                Button {
                    text = item
                } label: {
                    HStack {
                        Text(item)
                            .foregroundStyle(.slTextForegroundSecondary)
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 44)
                }
                Divider()
                    .padding(.horizontal, 16)
            }
        }
        .background(Color(.slTileBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
    private var suggestions: [String] {
        existingItems.filter {
            $0.localizedCaseInsensitiveContains(text) &&
            !$0.isEmpty && $0 != text
        }
    }
    
    private var isFormValid: Bool {
        !text.trimmingCharacters(in: .whitespaces).isEmpty &&
        !quantity.trimmingCharacters(in: .whitespaces).isEmpty &&
        !hasValidationError
    }
    
    private func saveItem() {
        print("Item saved.") // TODO: implement saving to DB
    }
}

// MARK: - Previews
struct ShoppingItemFormPreview: View {
    var mode: ShoppingItemFormMode
    var existingItems: [String]
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            
            VStack(spacing: 8) {
                ShoppingItemFormView(
                    mode: mode,
                    existingItems: existingItems
                )
                Spacer()
            }
            .background(Color(.slBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .frame(maxHeight: .infinity, alignment: .bottom)
            .shadow(radius: 10)
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview("Create Item light") {
    ShoppingItemFormPreview(
        mode: .create,
        existingItems: ["House", "Tree", "Child", "Child dream", "Child book"]
    )
}

#Preview("Create Item dark") {
    ShoppingItemFormPreview(
        mode: .create,
        existingItems: ["House", "Tree", "Child"]
    )
    .preferredColorScheme(.dark)
}
