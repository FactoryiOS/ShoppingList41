import SwiftUI

struct ListDraft: Equatable {
    var name: String
    var color: ColorOption
    var icon: SLIcon
}

struct ListEditorView: View {
    // MARK: - Input
    private let initial: ListDraft?
    private let onSubmit: (ListDraft) -> Void // подключить реальное сохранение, когда будет SwiftData

    // MARK: - State
    @State private var name: String = ""
    @State private var colorOption: ColorOption?
    @State private var icon: SLIcon?
    
    @FocusState private var isNameFocused: Bool

    // MARK: - Init
    init(
        initial: ListDraft? = nil,
        onSubmit: @escaping (ListDraft) -> Void = { _ in }
    ) {
        self.initial = initial
        self.onSubmit = onSubmit
        _name = State(initialValue: initial?.name ?? "")
        _colorOption = State(initialValue: initial?.color)
        _icon = State(initialValue: initial?.icon)
    }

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

    private var isEditing: Bool {
        initial != nil
    }

    private var colorTitle: String {
        isEditing ? "Цвет" : "Выберите цвет"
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

                ColorSelector(
                    selection: $colorOption,
                    title: colorTitle
                )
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
                .onChange(of: icon) { _, newValue in
                    if newValue != nil && colorOption == nil {
                        colorOption = .blue
                    }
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
                title: isEditing ? "Сохранить" : "Создать",
                isActive: canSubmit,
                height: 54
            ) {
                isNameFocused = false
                submit()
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

    // MARK: - Actions
    private func submit() {
        guard canSubmit, let colorOption, let icon else { return }
        onSubmit(
            ListDraft(
                name: trimmedName,
                color: colorOption,
                icon: icon
            )
        )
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
#Preview("Create") {
    ListEditorView()
}

#Preview("Edit") {
    ListEditorView(
        initial: ListDraft(
            name: "Новый год",
            color: .green,
            icon: .cart
        )
    )
}

#Preview("Dark") {
    ListEditorView()
        .preferredColorScheme(.dark)
}
