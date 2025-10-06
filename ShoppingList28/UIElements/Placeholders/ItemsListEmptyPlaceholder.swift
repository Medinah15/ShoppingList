import SwiftUI

struct ItemsListEmptyPlaceholder: View {
    var body: some View {
        VStack(alignment: .center) {
            Image("itemsListEmpty")
                .resizable()
                .scaledToFit()
                .padding(EdgeInsets(top: 0, leading: 16, bottom: 28, trailing: 16))
            
            Text("Давайте спланируем покупки!")
                .font(.medium20)
            
            Text("Создайте свой первый список")
                .font(.regular17)
        }
    }
}

#Preview {
    ItemsListEmptyPlaceholder()
}
