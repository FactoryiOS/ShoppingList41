import SwiftUI

struct SLTextField: View {
    enum FieldState: Equatable {
        case `default`
        case error(String)
    }

    let placeholder: String
    @Binding var text: String
    var state: FieldState = .default
    var height: CGFloat = 54
    var cornerRadius: CGFloat = 12

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            inputField

            if let errorMessage {
                errorLabel(errorMessage)
            }
        }
    }

    // MARK: - Subviews

    private var inputField: some View {
        HStack(spacing: 8) {
            TextField(
                "",
                text: $text,
                prompt: Text(placeholder).foregroundStyle(Color(.slHint))
            )
            .font(SLFonts.body)
            .foregroundStyle(Color(.slPrimaryText))
            .tint(Color(.slTurquoise))

            if !text.isEmpty {
                clearButton
            }
        }
        .padding(.horizontal, 16)
        .frame(height: height)
        .background(Color(.slCardBackground), in: fieldShape)
        .overlay {
            if errorMessage != nil {
                fieldShape.strokeBorder(Color(.slSystemRed), lineWidth: 0.5)
            }
        }
    }

    private var clearButton: some View {
        Button {
            text = ""
        } label: {
            Circle()
                .fill(Color(.slHint))
                .frame(width: 16, height: 16)
                .overlay {
                    Image(systemName: "xmark")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundStyle(Color(.slWhite))
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Constants.clearButtonLabel)
    }

    private func errorLabel(_ message: String) -> some View {
        Text(message)
            .font(SLFonts.footnote)
            .foregroundStyle(Color(.slSystemRed))
            .padding(.horizontal, 8)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Helpers

    private var fieldShape: RoundedRectangle {
        RoundedRectangle(cornerRadius: cornerRadius)
    }

    private var errorMessage: String? {
        guard case .error(let message) = state else { return nil }
        return message
    }

    // MARK: - Constants

    private enum Constants {
        static let clearButtonLabel = "Очистить"
    }
}

#Preview("Light") {
    @Previewable @State var emptyText = ""
    @Previewable @State var filledText = "Новый год"
    VStack(spacing: 16) {
        SLTextField(placeholder: "Название списка", text: $emptyText)
        SLTextField(
            placeholder: "Название списка",
            text: $filledText,
            state: filledText == "Новый год"
                ? .error("Это название уже используется, пожалуйста, измените его.")
                : .default
        )
    }
    .padding()
    .background(Color(.slBackground))
}

#Preview("Dark") {
    @Previewable @State var emptyText = ""
    @Previewable @State var filledText = "Новый год"
    VStack(spacing: 16) {
        SLTextField(placeholder: "Название списка", text: $emptyText)
        SLTextField(
            placeholder: "Название списка",
            text: $filledText,
            state: filledText == "Новый год"
                ? .error("Это название уже используется, пожалуйста, измените его.")
                : .default
        )
    }
    .padding()
    .background(Color(.slBackground))
    .preferredColorScheme(.dark)
}
