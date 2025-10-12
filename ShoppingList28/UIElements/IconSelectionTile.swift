import SwiftUI

/// Displays a grid of selectable icons.
///
/// Accepts:
/// - `selectedColor`: color used to highlight the selected icon (`Color?`)
///
/// Outputs:
/// - the name of the selected icon via the `selectedIcon` binding
struct IconSelectionTile: View {
    @Binding var selectedIcon: String?
    
    @State private var selectedIndex: Int?
    
    var selectedColor: Color?
    
    private let categoryIcons = [
        "airplane", "alert", "balloon", "bandage", "barbell",
        "bed", "briefcase", "build", "business", "calendar",
        "car", "cart", "colorPalette", "fastfood", "gameController",
        "gift", "paw", "snow"
    ]
    
    init(
        selectedIcon: Binding<String?> = .constant(nil),
        selectedColor: Color? = nil
    ) {
        self._selectedIcon = selectedIcon
        self.selectedColor = selectedColor
    }
    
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
    
    var titleSection: some View {
        Text("Выберите дизайн")
            .font(.regular16)
            .foregroundStyle(.slTextForegroundSecondary)
            .padding([.horizontal, .top], 12)
    }
    
    var iconSelectionSection: some View {
        Grid(horizontalSpacing: 8, verticalSpacing: 12) {
            ForEach(0..<3) { index in
                GridRow {
                    ForEach(0..<6) { column in
                        let itemIndex = index * 6 + column
                        if itemIndex < categoryIcons.count {
                            iconCell(for: itemIndex)
                        }
                    }
                }
            }
        }
        .padding([.horizontal, .bottom], 12)
    }
    
    @ViewBuilder
    private func iconCell(for index: Int) -> some View {
        CategoryIconCell(
            imageName: categoryIcons[index],
            isSelected: selectedIndex == index,
            selectionColor: selectedColor
        )
        .onTapGesture {
            if selectedIndex == index {
                selectedIndex = nil
                selectedIcon = nil
            } else {
                selectedIndex = index
                selectedIcon = categoryIcons[index]
            }
        }
    }
}

#Preview("Icon Selection Light") {
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        IconSelectionTile()
            .padding()
    }
}

#Preview("Icon Selection Dark") {
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        IconSelectionTile(selectedColor: .slAdditionalBlue)
            .padding()
    }
    .preferredColorScheme(.dark)
}
