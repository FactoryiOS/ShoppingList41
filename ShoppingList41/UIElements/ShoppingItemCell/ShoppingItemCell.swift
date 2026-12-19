import SwiftUI

struct ShoppingItemCell: View {
    let item: ShoppingItem
    
    private var checkboxIcon: String {
        item.isPurchased ? "checkmark.square.fill" : "square"
    }
    
    private var checkboxColor: Color {
        item.isPurchased ? Color(.slTurquoise) : Color(.slGreyList)
    }
    
    private var textColor: Color {
        item.isPurchased ? Color(.slGreyList) : Color(.slPrimaryText)
    }
    
    var body: some View {
        HStack(spacing: 8) {
            
            Image(systemName: checkboxIcon)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .foregroundStyle(checkboxColor)
                .frame(width: 44, height: 44)
            
            Text(item.name)
                .frame(height: 22)
            
            Spacer()
            
            Text("\(item.quantity, format: .number) \(item.unit.rawValue)")
                .frame(height: 22)
            
        }
        .font(SLFonts.body)
        .foregroundStyle(textColor)
    }
}

#Preview("Light") {
    VStack(spacing: 0) {
        ShoppingItemCell(item: ShoppingItem.mock)
        Divider()
        ShoppingItemCell(item: ShoppingItem(
            name: "Яблоки",
            quantity: 4,
            unit: .kilogram,
            isPurchased: true
        )
        )
    }
    .background(Color(.slBackground))
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack(spacing: 0) {
        ShoppingItemCell(item: ShoppingItem.mock)
        Divider()
        ShoppingItemCell(item: ShoppingItem(
            name: "Яблоки",
            quantity: 4,
            unit: .kilogram,
            isPurchased: true
        )
        )
    }
    .background(Color(.slBackground))
    .preferredColorScheme(.dark)
}
