import SwiftUI

struct IconSelectionTile: View {
    @Binding var selectedIcon: String?
    var selectedColor: Color?
    
    private let categoryIcons = [
        "airplane", "alert", "balloon", "bandage", "barbell",
        "bed", "briefcase", "build", "business", "calendar",
        "car", "cart", "colorPalette", "fastfood", "gameController",
        "gift", "paw", "snow"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            titleSection
            iconSelectionSection
        }
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.slTileBackground)
        )
    }
    
    private var titleSection: some View {
        Text("Выберите дизайн")
            .font(.regular16)
            .foregroundStyle(.slTextForegroundSecondary)
            .padding([.horizontal, .top], 12)
    }
    
    private var iconSelectionSection: some View {
        Grid(horizontalSpacing: 8, verticalSpacing: 12) {
            ForEach(0..<3) { row in
                GridRow {
                    ForEach(0..<6) { col in
                        let idx = row * 6 + col
                        if idx < categoryIcons.count {
                            iconCell(for: idx)
                        }
                    }
                }
            }
        }
        .padding([.horizontal, .bottom], 12)
    }
    
    @ViewBuilder
    private func iconCell(for index: Int) -> some View {
        let name = categoryIcons[index]
        let isSelected = (selectedIcon == name)
        
        CategoryIconCell(
            imageName: name,
            isSelected: isSelected,
            selectionColor: selectedColor
        )
        .onTapGesture {
            selectedIcon = (selectedIcon == name) ? nil : name
        }
    }
}

#Preview("Icon Selection Light") {
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        IconSelectionTile(selectedIcon: .constant(nil), selectedColor: .slAdditionalRed)
            .padding()
    }
}

#Preview("Icon Selection Dark") {
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        IconSelectionTile(selectedIcon: .constant(nil), selectedColor: .slAdditionalBlue)
            .padding()
    }
    .preferredColorScheme(.dark)
}
