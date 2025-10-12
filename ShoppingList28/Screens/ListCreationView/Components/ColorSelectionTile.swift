import SwiftUI

struct ColorSelectionTile: View {
    private let colors: [Color] = [.slAdditionalBlue,
                                   .slAdditionalGreen,
                                   .slAdditionalPurple,
                                   .slAdditionalRed,
                                   .slAdditionalYellow]
    
    let title: String
    @Binding var selectedColor: Color?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.regular16)
                .foregroundStyle(.slTextForegroundSecondary)
            
            Grid(horizontalSpacing: 12) {
                GridRow {
                    ForEach(colors, id: \.self) { color in
                        Circle()
                            .fill(.clear)
                            .stroke(selectedColor == color ? Color.slTurquoise : Color.clear, lineWidth: 2)
                            .frame(width: 48, height: 48)
                            .overlay(
                                Circle()
                                    .fill(color)
                                    .frame(width: 40, height: 40)
                                    .onTapGesture {
                                        selectedColor = selectedColor == color ? nil : color
                                    }
                            )
                    }
                }
            }
            .padding(.horizontal, 15.5)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.slTileBackground)
        )
    }
}

#Preview {
    @Previewable @State var selectedColor: Color?
    
    Color.gray
        .ignoresSafeArea()
        .overlay {
            ColorSelectionTile(title: "Выберите цвет", selectedColor: $selectedColor)
        }
}
