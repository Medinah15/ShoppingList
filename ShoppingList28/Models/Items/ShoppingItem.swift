import Foundation

@Observable
final class ShoppingItem: Identifiable, Equatable, Hashable {
    let id: UUID
    var title: String
    var quantity: Int
    var isPurchased: Bool
    var unit: String
    
    init(
        id: UUID = UUID(),
        title: String,
        quantity: Int,
        isPurchased: Bool,
        unit: String = "шт"               
    ) {
        self.id = id
        self.title = title
        self.quantity = quantity
        self.isPurchased = isPurchased
        self.unit = unit
    }
    
    static func == (lhs: ShoppingItem, rhs: ShoppingItem) -> Bool {
        lhs.id == rhs.id &&
        lhs.title == rhs.title &&
        lhs.quantity == rhs.quantity &&
        lhs.isPurchased == rhs.isPurchased &&
        lhs.unit == rhs.unit
    }
    
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
