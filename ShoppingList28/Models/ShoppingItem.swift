import SwiftUI
import SwiftData

@Observable
class ShoppingItem {
    let id: UUID
    var title: String
    var quantity: Int
    var isPurchased: Bool
    
    init(
        id: UUID = UUID(),
        title: String,
        quantity: Int,
        isPurchased: Bool
    ) {
        self.id = id
        self.title = title
        self.quantity = quantity
        self.isPurchased = isPurchased
    }
}
