import SwiftUI

struct SLIconSelector: View {
    @Binding var selection: SLIcon
    let selectionColor: Color
    var icons: [SLIcon] = SLIcon.allCases
    var columnsCount: Int = Constants.defaultColumnsCount

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: 8),
            count: columnsCount
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Выберите дизайн")
                .font(SLFonts.callout)
                .foregroundStyle(Color(.slPrimaryText))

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
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.slCardBackground), in: RoundedRectangle(cornerRadius: 12))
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
                    .aspectRatio(1, contentMode: .fit)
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
        .background(Color(.slBackground)).preferredColorScheme(.dark)
}
