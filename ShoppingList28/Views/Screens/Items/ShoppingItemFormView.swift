import SwiftUI

struct ShoppingItemFormView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: ShoppingItemFormViewModel
    
    init(
        mode: ShoppingItemFormMode,
        existingItems: [String],
        initialText: String = "",
        initialQuantity: String = "",
        initialUnit: String = "шт",
        onSubmit: ((String, Double, String) -> Void)? = nil
    ) {
        _viewModel = StateObject(
            wrappedValue: ShoppingItemFormViewModel(
                mode: mode,
                existingItems: existingItems,
                initialText: initialText,
                initialQuantity: initialQuantity,
                initialUnit: initialUnit,
                onSubmit: onSubmit
            )
        )
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            
            VStack(spacing: 20) {
                header
                shoppingItemTitleTextField
                
                if !viewModel.suggestions.isEmpty {
                    suggestionList
                } else {
                    HStack(spacing: 16) {
                        numberTextField
                        unitSelector
                    }
                }
                
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
    
    private var header: some View {
        VStack(spacing: 12) {
            
            RoundedRectangle(cornerRadius: 2.5)
                .fill(.slLightGray)
                .frame(width: 36, height: 5)
                .padding(.top, 8)
            
            HStack {
                Button { dismiss() } label: {
                    Text("Отменить")
                        .font(.regular17)
                        .foregroundStyle(.slHint)
                }
                
                Spacer()
                
                Text(viewModel.mode.title)
                    .font(.semibold17)
                    .foregroundStyle(.slTextForegroundSecondary)
                
                Spacer()
                
                Button {
                    if viewModel.save() { dismiss() }
                } label: {
                    Text("Готово")
                        .font(.semibold17)
                        .foregroundStyle(viewModel.isFormValid ? .slTurquoise : .slHint)
                }
                .disabled(!viewModel.isFormValid)
            }
        }
        .padding(.top, 4)
    }
    
    private var shoppingItemTitleTextField: some View {
        BaseTextField(
            text: $viewModel.text,
            existingItems: viewModel.existingItems,
            inputType: .product,
            onValidationChange: { viewModel.onTitleValidationChange($0) }
        )
    }
    
    private var numberTextField: some View {
        TextField(
            "",
            text: $viewModel.quantity,
            prompt: Text("Количество").foregroundStyle(.slHint)
        )
        .keyboardType(.numberPad)
        .font(.regular17)
        .foregroundStyle(.slTextForegroundSecondary)
        .padding(.horizontal, 16)
        .frame(height: 54)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.slTileBackground)
        )
        .onChange(of: viewModel.quantity) { _, newValue in
            viewModel.onQuantityChange(newValue)
        }
    }
    
    private var unitSelector: some View {
        Menu {
            Picker("Ед. изм.", selection: $viewModel.unit) {
                ForEach(viewModel.allUnits, id: \.self) { unit in
                    Text(unit).tag(unit)
                }
            }
        } label: {
            HStack {
                Text("Ед.изм.:")
                    .font(.regular17)
                    .foregroundStyle(.slHint)
                Spacer()
                Text(viewModel.unit)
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
            ForEach(viewModel.suggestions, id: \.self) { item in
                Button {
                    viewModel.applySuggestion(item)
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
        .background(Color.slTileBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview("Create Item • Light") {
    ZStack {
        Color.black.opacity(0.3).ignoresSafeArea()
        VStack(spacing: 8) {
            ShoppingItemFormView(
                mode: .create,
                existingItems: ["House", "Tree", "Child", "Child dream", "Child book"]
            )
            Spacer()
        }
        .background(Color.slBackground)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .frame(maxHeight: .infinity, alignment: .bottom)
        .shadow(radius: 10)
        .ignoresSafeArea(edges: .bottom)
    }
    .preferredColorScheme(.light)
}

#Preview("Create Item • Dark") {
    ZStack {
        Color.black.opacity(0.3).ignoresSafeArea()
        VStack(spacing: 8) {
            ShoppingItemFormView(
                mode: .create,
                existingItems: ["House", "Tree", "Child"]
            )
            Spacer()
        }
        .background(Color.slBackground)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .frame(maxHeight: .infinity, alignment: .bottom)
        .shadow(radius: 10)
        .ignoresSafeArea(edges: .bottom)
    }
    .preferredColorScheme(.dark)
}
