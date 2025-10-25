import SwiftUI

struct BaseButton: View {
    let title: String
    let isActive: Bool
    let action: () -> Void
    
    init(title: String, isActive: Bool = true, action: @escaping () -> Void) {
        self.title = title
        self.isActive = isActive
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.medium17)
                .foregroundColor(isActive ? .slWhite : .slHint)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(isActive ? .slTurquoise : .slButtonInactive)
                .cornerRadius(22)
        }
        .disabled(!isActive)
    }
}

#Preview {
    BaseButton(title: "Создать", isActive: true) {}
        .padding(16)
    BaseButton(title: "Добавить", isActive: false) {}
        .padding(.horizontal, 16)
}
