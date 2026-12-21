import SwiftUI

struct ShoppingItemCell: View {
    @Environment(\.colorScheme) private var colorScheme
    
    let item: ShoppingItem
    
    private var checkboxIcon: String {
        item.isPurchased ? "checkmark.square.fill" : "square"
    }
    
    private var checkboxColor: Color {
        if item.isPurchased {
            return Color(.slWhite)
        }

        return colorScheme == .dark ? Color(.slGrey80) : Color(.slGreyList)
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
                .symbolRenderingMode(.palette)
                .foregroundStyle(checkboxColor, Color(.slTurquoise))
                .frame(width: 44, height: 44)
            
            Text(item.name)
            
            Spacer()
            
            Text("\(item.quantity, format: .number) \(item.unit.rawValue)")
        }
        .padding(.vertical, 4)
        .font(SLFonts.body)
        .foregroundStyle(textColor)
        .lineLimit(1)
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
