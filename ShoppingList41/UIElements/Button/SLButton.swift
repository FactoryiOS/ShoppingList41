import SwiftUI

struct SLButton: View {
    let title: String
    var isActive: Bool = true
    var height: CGFloat = 44
    let action: () -> Void

    var body: some View {
        Button(title, action: action)
            .buttonStyle(SLButtonStyle(isActive: isActive, height: height))
            .disabled(!isActive)
    }
}

// MARK: - Style

private struct SLButtonStyle: ButtonStyle {
    let isActive: Bool
    let height: CGFloat

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(SLFonts.headline)
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(
                backgroundColor(isPressed: configuration.isPressed),
                in: Capsule()
            )
            .contentShape(Capsule())
    }

    private func backgroundColor(isPressed: Bool) -> Color {
        guard isActive else { return Color(.slGreyButton) }
        return isPressed ? Color(.slPressed) : Color(.slTurquoise)
    }

    private var foregroundColor: Color {
        isActive ? Color(.slWhite) : Color(.slHint)
    }
}

#Preview("Light") {
    VStack(spacing: 16) {
        SLButton(title: "Создать") {}
        SLButton(title: "Создать", isActive: false) {}
    }
    .padding()
    .background(Color(.slBackground))
}

#Preview("Dark") {
    VStack(spacing: 16) {
        SLButton(title: "Создать") {}
        SLButton(title: "Создать", isActive: false) {}
    }
    .padding()
    .background(Color(.slBackground))
    .preferredColorScheme(.dark)
}
