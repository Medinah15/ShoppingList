//
//  ListEditorViewModel.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//
import SwiftUI
import Combine

final class ListEditorViewModel: ObservableObject {
    enum Mode {
        case create
        case edit(ListItem)
        
        var title: String {
            switch self {
            case .create: return "Создать список"
            case .edit:   return "Редактировать список"
            }
        }
        var cta: String {
            switch self {
            case .create: return "Создать"
            case .edit:   return "Сохранить"
            }
        }
    }
    
    @Published var titleText: String = ""
    @Published var selectedColor: Color?
    @Published var selectedIcon: String?
    @Published var hasValidationError: Bool = false  
    @Published private(set) var navTitle: String
    @Published private(set) var ctaTitle: String
    @Published private(set) var isCTAEnabled: Bool = false
    
    let mode: Mode
    private let existingListTitles: [String]
    
    var onSubmit: ((_ title: String, _ color: Color, _ icon: String) -> Void)?
    
    private var bag = Set<AnyCancellable>()
    
    init(
        mode: Mode,
        existingListTitles: [String],
        onSubmit: ((_ title: String, _ color: Color, _ icon: String) -> Void)? = nil
    ) {
        self.mode = mode
        self.existingListTitles = existingListTitles
        self.onSubmit = onSubmit
        
        self.navTitle = mode.title
        self.ctaTitle = mode.cta
        
        if case let .edit(item) = mode {
            self.titleText = item.title
            self.selectedColor = item.color
            self.selectedIcon = item.iconName
        }
        
        Publishers.CombineLatest3($titleText, $selectedColor, $selectedIcon)
            .combineLatest($hasValidationError)
            .map { (triple, hasError) in
                let (title, color, icon) = triple
                return !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                color != nil && icon != nil && !hasError
            }
            .removeDuplicates()
            .assign(to: &$isCTAEnabled)
    }
    
    func submit() {
        guard isCTAEnabled,
              let color = selectedColor,
              let icon = selectedIcon
        else { return }
        onSubmit?(titleText.trimmingCharacters(in: .whitespacesAndNewlines), color, icon)
    }
    
    func validateDuplicate(_ value: String) {
        let trimmed = value.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        hasValidationError = existingListTitles.contains {
            $0.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) == trimmed
        }
    }
}
