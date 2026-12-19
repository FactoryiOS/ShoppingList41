//
//  ListItem.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 18.12.2026.
//

import SwiftUI

/// Модель элемента списка покупок.
nonisolated struct ListItem: Identifiable, Equatable, Sendable {
    let id: UUID
    let title: String
    let icon: SLIcon
    let color: ColorOption
    let completedCount: Int
    let totalCount: Int
    
    /// Текст счётчика для ячейки, например `"10/20"`.
    var progressText: String {
        "\(completedCount)/\(totalCount)"
    }
}

// MARK: - Mock

nonisolated extension ListItem {
    /// Моковый элемент для превью.
    static let mock = ListItem(
        id: UUID(),
        title: "Новый год",
        icon: .calendarNumber,
        color: .blue,
        completedCount: 10,
        totalCount: 20
    )
    
    /// Моковые списки для превью и главного экрана.
    static let mockLists: [ListItem] = [
        ListItem(
            id: UUID(),
            title: "Новый год",
            icon: .calendarNumber,
            color: .blue,
            completedCount: 10,
            totalCount: 20
        ),
        ListItem(
            id: UUID(),
            title: "Кошке",
            icon: .paw,
            color: .green,
            completedCount: 1,
            totalCount: 4
        ),
        ListItem(
            id: UUID(),
            title: "Вечеринка малого",
            icon: .gameController,
            color: .yellow,
            completedCount: 9,
            totalCount: 20
        )
    ]
}
