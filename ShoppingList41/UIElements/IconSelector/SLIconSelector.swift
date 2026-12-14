import SwiftUI

struct SLIconSelector: View {
    @Binding var selection: SLIcon
    let selectionColor: Color
    var icons: [SLIcon] = SLIcon.allCases
    var columnsCount: Int = Constants.defaultColumnsCount

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.fixed(48), spacing: 8),
            count: columnsCount
        )
    }

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(icons) { icon in
                SLIconCell(
                    icon: icon,
                    isSelected: icon == selection,
                    selectionColor: selectionColor
                ) {
                    selection = icon
                }
            }
        }
    }

    // MARK: - Constants

    private enum Constants {
        static let defaultColumnsCount = 6
    }

    // MARK: - Icon Cell

    private struct SLIconCell: View {
        let icon: SLIcon
        let isSelected: Bool
        let selectionColor: Color
        let action: () -> Void

        var body: some View {
            Button(action: action) {
                Circle()
                    .fill(isSelected ? selectionColor : Color(.slIconBackground))
                    .overlay {
                        Image(icon.rawValue)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                            .foregroundStyle(
                                isSelected
                                    ? Color(.slIconForegroundSelected)
                                    : Color(.slIconForeground)
                            )
                    }
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview("Light") {
    @Previewable @State var selection: SLIcon = .snow
    SLIconSelector(selection: $selection, selectionColor: Color(.slBlue))
        .padding()
        .background(Color(.slBackground))
}

#Preview("Dark") {
    @Previewable @State var selection: SLIcon = .cart
    SLIconSelector(selection: $selection, selectionColor: Color(.slBlue))
        .padding()
        .background(Color(.slBackground))
        .preferredColorScheme(.dark)
}
