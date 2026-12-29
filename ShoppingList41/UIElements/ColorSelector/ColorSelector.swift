import SwiftUI

struct ColorSelector: View {
    @Binding var selection: ColorOption?
    var title: String = "Выберите цвет"
    var columnsCount: Int = Constants.defaultColumnsCount

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: 12),
            count: columnsCount
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(SLFonts.callout)
                .foregroundStyle(Color(.slPrimaryText))

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(ColorOption.allCases) { item in
                    ColorCell(
                        color: item.color,
                        isSelected: selection == item
                    ) {
                        selection = item
                    }
                }
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.slCardBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    // MARK: - Constants
    private enum Constants {
        static let defaultColumnsCount = 5
    }

    // MARK: - Color Cell
    private struct ColorCell: View {
        let color: Color
        let isSelected: Bool
        let action: () -> Void

        var body: some View {
            Button(action: action) {
                Circle()
                    .fill(color)
                    .frame(width: 40, height: 40)
                    .overlay {
                        if isSelected {
                            Circle()
                                .strokeBorder(Color(.slTurquoise), lineWidth: 2)
                                .padding(-6)
                        }
                    }
                    .padding(6)
            }
            .buttonStyle(.plain)
        }
    }
}

// MARK: - ColorOption
enum ColorOption: String, CaseIterable, Identifiable {
    case blue = "SLBlue"
    case green = "SLGreen"
    case purple = "SLPurple"
    case red = "SLRed"
    case yellow = "SLYellow"

    var id: String { rawValue }

    var color: Color {
        Color(rawValue)
    }
}

// MARK: - Preview
#Preview {
    @Previewable @State var selectedColor: ColorOption?

    ColorSelector(selection: $selectedColor)
        .padding()
        .background(Color(.slBackground))
}
