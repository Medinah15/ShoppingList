import SwiftUI

/// Displays a single shopping list item with a checkbox, title, and quantity.
///
/// Accepts:
/// - `item`: a binding to a model representing a shopping list entry (`ShoppingItem`)
///
/// Behavior:
/// - toggles `isPurchased` when the checkbox is tapped
struct ShoppingItemCell: View {
    @Binding var item: ShoppingItem
    
    var body: some View {
        VStack {
            HStack {
                markPurchasedButton
                itemTitle
                Spacer()
                itemQuantity
            }
            .frame(maxHeight: .infinity)
            
            Rectangle()
                .frame(height: 1)
                .foregroundStyle(.slStrokePanel)
        }
        .frame(height: 52)
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
        .listRowInsets(EdgeInsets())
    }
    
    var markPurchasedButton: some View {
        Button {
            item.isPurchased.toggle()
        } label: {
            Image(systemName: item.isPurchased ? "checkmark.square.fill" : "square")
                .symbolRenderingMode(.palette)
                .foregroundStyle(
                    item.isPurchased ? .slWhite : .slCheckboxBorder,
                    item.isPurchased ? .slTurquoise : .clear
                )
                .font(.system(size: 22))
        }
        .buttonStyle(.plain)
        .padding(.top, 8)
        .padding(.leading, 28)
    }
    
    var itemTitle: some View {
        Text(item.title)
            .font(.regular17)
            .foregroundStyle(item.isPurchased ? .slShoppingItemPurchased : .slTextForegroundSecondary)
            .lineLimit(1)
            .padding(.top, 8)
    }
    
    var itemQuantity: some View {
        Text("\(item.quantity) шт.")
            .font(.regular17)
            .foregroundStyle(item.isPurchased ? .slShoppingItemPurchased : .slTextForegroundSecondary)
            .lineLimit(1)
            .padding(.top, 8)
            .padding(.trailing, 16)
    }
}

#Preview("Item List Light") {
    @Previewable @State var item1 = ShoppingItem(
        id: UUID(),
        title: "Чайник",
        quantity: 2,
        isPurchased: true
    )
    
    @Previewable @State var item2 = ShoppingItem(
        id: UUID(),
        title: "Чашка",
        quantity: 11,
        isPurchased: false
    )
    
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        List {
            Section(header:
                        Text("Новый год")
                .font(.medium17)
                .foregroundStyle(.slTextForegroundSecondary)
                .padding(.top, 12)
            ) {
                ShoppingItemCell(item: $item1)
                ShoppingItemCell(item: $item2)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
    .preferredColorScheme(.light)
}

#Preview("Item List Dark") {
    @Previewable @State var item1 = ShoppingItem(
        id: UUID(),
        title: "Корм для кота",
        quantity: 6,
        isPurchased: false
    )
    
    @Previewable @State var item2 = ShoppingItem(
        id: UUID(),
        title: "Наполнитель для туалета кота",
        quantity: 2,
        isPurchased: true
    )
    
    ZStack {
        Color.slBackground
            .ignoresSafeArea()
        
        List {
            Section(header:
                        Text("Кошке")
                .font(.medium17)
                .foregroundStyle(.slTextForegroundSecondary)
                .padding(.top, 12)
            ) {
                ShoppingItemCell(item: $item1)
                ShoppingItemCell(item: $item2)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
    .preferredColorScheme(.dark)
}
