//
//  ItemEditorView.swift
//  ShoppingList41
//
//  Created by Victoria Akaemova on 21.12.2026.
//

import SwiftUI

struct ItemEditorView: View {
    struct Draft {
        var name = ""
        var quantity = ""
        var unit: MeasurementUnit = .piece
    }

    struct ValidatedDraft {
        let name: String
        let quantity: Double
        let unit: MeasurementUnit
    }

    private enum Field {
        case name
        case quantity
    }

    @Environment(\.dismiss) private var dismiss
    @State private var draft: Draft
    @FocusState private var focusedField: Field?

    private let isEditing: Bool
    private let onDone: (ValidatedDraft) -> Void

    init(item: Draft? = nil, onDone: @escaping (ValidatedDraft) -> Void) {
        _draft = State(initialValue: item ?? Draft())
        isEditing = item != nil
        self.onDone = onDone
    }

    var body: some View {
        VStack(spacing: 20) {
            header

            SLTextField(placeholder: Constants.name, text: $draft.name)
                .focused($focusedField, equals: .name)

            HStack(spacing: 16) {
                SLTextField(placeholder: Constants.quantity, text: $draft.quantity)
                    .focused($focusedField, equals: .quantity)
                    .keyboardType(.decimalPad)
                    .frame(maxWidth: .infinity)

                unitMenu
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background {
            Color(.slBackground)
                .ignoresSafeArea()
                .onTapGesture { focusedField = nil }
        }
        .presentationDragIndicator(.visible)
    }

    // MARK: - Subviews

    private var header: some View {
        HStack(spacing: 8) {
            Button(Constants.cancel) { dismiss() }
                .font(SLFonts.body)
                .foregroundStyle(Color(.slHint))

            Spacer(minLength: 0)

            Text(isEditing ? Constants.editTitle : Constants.createTitle)
                .font(SLFonts.headlineEmphasized)
                .foregroundStyle(Color(.slPrimaryText))

            Spacer(minLength: 0)

            let item = validatedDraft

            Button(Constants.done) {
                guard let item else { return }
                onDone(item)
                dismiss()
            }
            .font(SLFonts.headlineEmphasized)
            .foregroundStyle(item == nil ? Color(.slHint) : Color(.slTurquoise))
            .disabled(item == nil)
        }
    }

    private var unitMenu: some View {
        Menu {
            Picker(Constants.unit, selection: $draft.unit) {
                ForEach(MeasurementUnit.allCases, id: \.self) { unit in
                    Text(unit.pickerTitle).tag(unit)
                }
            }
        } label: {
            HStack(spacing: 4) {
                Text(Constants.unit)
                    .foregroundStyle(Color(.slHint))

                Spacer(minLength: 0)

                Text(draft.unit.pickerTitle)

                Image(systemName: Constants.unitIcon)
                    .font(SLFonts.footnote)
            }
            .font(SLFonts.body)
            .foregroundStyle(Color(.slTurquoise))
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 54)
            .background(Color(.slCardBackground), in: RoundedRectangle(cornerRadius: 12))
            .contentShape(Rectangle())
        }
    }

    // MARK: - Validation

    private var validatedDraft: ValidatedDraft? {
        let name = draft.name.trimmingCharacters(in: .whitespacesAndNewlines)
        let quantity = draft.quantity
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")

        guard !name.isEmpty,
              quantity.wholeMatch(of: Constants.quantityPattern) != nil,
              let value = Double(quantity),
              value.isFinite,
              value > 0 else {
            return nil
        }

        return ValidatedDraft(
            name: name,
            quantity: value,
            unit: draft.unit
        )
    }

    // MARK: - Constants

    private enum Constants {
        static let createTitle = "Создание товара"
        static let editTitle = "Редактировать"
        static let cancel = "Отменить"
        static let done = "Готово"
        static let name = "Название товара"
        static let quantity = "Количество"
        static let unit = "Ед.изм.:"
        static let unitIcon = "chevron.up.chevron.down"
        static let quantityPattern = #/[0-9]+(?:\.[0-9]+)?/#
    }
}

// MARK: - Previews

#Preview("Создание · светлая") {
    ItemEditorView { _ in }
        .preferredColorScheme(.light)
}

#Preview("Создание · тёмная") {
    ItemEditorView { _ in }
        .preferredColorScheme(.dark)
}

#Preview("Редактирование · светлая") {
    ItemEditorView(item: .init(name: "Чайник", quantity: "1")) { _ in }
        .preferredColorScheme(.light)
}

#Preview("Редактирование · тёмная") {
    ItemEditorView(item: .init(name: "Чайник", quantity: "1")) { _ in }
        .preferredColorScheme(.dark)
}
