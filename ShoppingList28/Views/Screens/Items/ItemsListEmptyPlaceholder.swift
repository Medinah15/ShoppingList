import SwiftUI

struct ItemsListEmptyPlaceholder: View {
    var body: some View {
        VStack(alignment: .center) {
            Image("itemsListEmpty")
                .resizable()
                .scaledToFit()
                .padding(.bottom, 28)
            
            Text("Давайте спланируем покупки!")
                .font(.medium20)
                .padding(.bottom, 4)
                .foregroundStyle(.slTextForegroundSecondary)
            
            Text("Начните добавлять товары")
                .font(.regular17)
                .foregroundStyle(.slTextForegroundSecondary)
        }
    }
}

#Preview {
    ItemsListEmptyPlaceholder()
}
