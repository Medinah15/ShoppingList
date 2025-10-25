import SwiftUI

struct MyListsEmptyPlaceholder: View {
    var body: some View {
        VStack(alignment: .center) {
            Image("categoriesListEmpty")
                .resizable()
                .scaledToFit()
                .padding(EdgeInsets(top: 0, leading: 33, bottom: 28, trailing: 33))
            
            Text("Давайте спланируем покупки!")
                .font(.medium20)
                .padding(.bottom, 4)
                .foregroundStyle(.slTextForegroundSecondary)
            
            Text("Создайте свой первый список")
                .font(.regular17)
                .foregroundStyle(.slTextForegroundSecondary)
        }
    }
}

#Preview {
    MyListsEmptyPlaceholder()
}
