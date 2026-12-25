import SwiftUI

struct CreateListView: View {
    // MARK: - State
    @State private var name: String = ""
    @State private var colorOption: ColorOption?
    @State private var icon: SLIcon?
    
    @FocusState private var isNameFocused: Bool
    
    // MARK: - Derived
    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    private var effectiveColor: Color {
        colorOption?.color ?? Color(.slBlue)
    }
    
    private var canSubmit: Bool {
        !trimmedName.isEmpty && colorOption != nil && icon != nil
    }
    
    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                SLTextField(
                    placeholder: "Введите название списка",
                    text: $name
                )
                .focused($isNameFocused)
                
                ColorSelector(selection: $colorOption)
                    .keyboardDismissOverlay(isNameFocused) {
                        isNameFocused = false
                    }
                
                SLIconSelector(
                    selection: $icon,
                    selectionColor: effectiveColor
                )
                .keyboardDismissOverlay(isNameFocused) {
                    isNameFocused = false
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(
            Color(.slBackground)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { isNameFocused = false }
        )
        .safeAreaInset(edge: .bottom) {
            SLButton(
                title: "Создать",
                isActive: canSubmit,
                height: 54
            ) {
                isNameFocused = false
            }
            .keyboardDismissOverlay(isNameFocused) {
                isNameFocused = false
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
            .padding(.top, 8)
            .background(
                Color(.slBackground)
                    .ignoresSafeArea(edges: .bottom)
            )
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}

// MARK: - Keyboard Dismiss Overlay
private extension View {
    func keyboardDismissOverlay(
        _ isActive: Bool,
        onDismiss: @escaping () -> Void
    ) -> some View {
        self
            .allowsHitTesting(!isActive)
            .overlay {
                if isActive {
                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture(perform: onDismiss)
                }
            }
    }
}

// MARK: - Preview
#Preview {
    CreateListView()
}
