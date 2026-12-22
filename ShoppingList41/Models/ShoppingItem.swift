import SwiftData

@Model
final class ShoppingItem {
    var name: String
    var quantity: Double
    var unit: MeasurementUnit
    var isPurchased: Bool
    
    init(
        name: String,
        quantity: Double,
        unit: MeasurementUnit,
        isPurchased: Bool = false
    ) {
        self.name = name
        self.quantity = quantity
        self.unit = unit
        self.isPurchased = isPurchased
    }
}

extension ShoppingItem {
    static var mock: ShoppingItem {
        ShoppingItem(
            name: "Чайник",
            quantity: 2,
            unit: .piece
        )
    }
}
