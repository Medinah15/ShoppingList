//
//  ListCreationOrEditingView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//
import SwiftUI

struct ListCreationOrEditingView: View {
    @ObservedObject var viewModel: ListEditorViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 16) {
                    BaseTextField(
                        text: $viewModel.titleText,
                        existingItems: viewModel.existingListTitles,
                        inputType: .list,
                        onValidationChange: { viewModel.hasValidationError = $0 }
                    )
                    .onChange(of: viewModel.titleText) { _, new in
                        viewModel.validateDuplicate(new)
                    }
                    
                    ColorSelectionTile(selectedColor: $viewModel.selectedColor)
                    IconSelectionTile(
                        selectedIcon: $viewModel.selectedIcon,
                        selectedColor: viewModel.selectedColor
                    )
                    
                    Spacer(minLength: 12)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 12) { header }
        .safeAreaInset(edge: .bottom) { ctaBar }
        .onAppear {
            viewModel.validateDuplicate(viewModel.titleText)
        }
    }
    
    private var header: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .foregroundStyle(.slTextForegroundMainInverted)
            }
            Text(viewModel.navTitle)
                .font(.medium17)
                .foregroundStyle(.slTextForegroundMainInverted)
                .padding(.leading, 6)
            Spacer()
        }
        .padding(.top, 11)
        .padding(.horizontal, 26)
        .background(Color.slBackground)
    }
    
    private var ctaBar: some View {
        BaseButton(title: viewModel.ctaTitle, isActive: viewModel.isCTAEnabled) {
            guard viewModel.isCTAEnabled else { return }
            viewModel.submit()
            dismiss()
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
        .background(Color.slBackground)
    }
}

#Preview("Create • Light") {
    ListCreationOrEditingView(
        viewModel: ListEditorViewModel(
            mode: .create,
            existingListTitles: ["Новый год", "Кошке", "Вечеринка малого"],
            onSubmit: { print("Create:", $0, $1, $2) }
        )
    )
    .preferredColorScheme(.light)
}

#Preview("Edit • Dark") {
    ListCreationOrEditingView(
        viewModel: ListEditorViewModel(
            mode: .edit(.newYear),
            existingListTitles: ["Кошке", "Вечеринка малого"],
            onSubmit: { print("Edit:", $0, $1, $2) }
        )
    )
    .preferredColorScheme(.dark)
}
