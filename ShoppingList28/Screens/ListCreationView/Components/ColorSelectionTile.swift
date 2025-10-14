import SwiftUI

struct ColorSelectionTile: View {
    private let colors: [Color] = [.slAdditionalBlue,
                                   .slAdditionalGreen,
                                   .slAdditionalPurple,
                                   .slAdditionalRed,
                                   .slAdditionalYellow]
    
    @Binding var selectedColor: Color?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            titleView
            colorsRowView
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.slTileBackground)
        )
    }
    
    private var titleView: some View {
        Text("Выберите цвет")
            .font(.regular16)
            .foregroundStyle(.slTextForegroundSecondary)
    }
    
    private var colorsRowView: some View {
        HStack {
            Spacer()
            
            ForEach(colors, id: \.self) { color in
                Button {
                    selectColor(color)
                } label: {
                    Circle()
                        .fill(.clear)
                        .stroke(selectedColor == color ? Color.slTurquoise : Color.clear, lineWidth: 2)
                        .frame(width: 48, height: 48)
                        .overlay(
                            Circle()
                                .fill(color)
                                .frame(width: 40, height: 40)
                        )
                }
                .buttonStyle(.plain)
                
                Spacer()
            }
        }
    }
    
    private func selectColor(_ color: Color) {
        selectedColor = color
    }
}

#Preview("Color Selection Light") {
    @Previewable @State var selectedColor: Color?
    
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        ColorSelectionTile(selectedColor: $selectedColor)
            .padding()
    }
    .preferredColorScheme(.light)
}

#Preview("Color Selection Dark") {
    @Previewable @State var selectedColor: Color?
    
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        ColorSelectionTile(selectedColor: $selectedColor)
            .padding()
    }
    .preferredColorScheme(.dark)
}
