//
//  ListItem.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 18.12.2026.
//

import SwiftUI

/// Модель элемента списка покупок.
struct ListItem: Identifiable, Equatable, Sendable {
    let id: UUID
    let title: String
    let icon: SLIcon
    let color: ColorResource
    let completedCount: Int
    let totalCount: Int
    
    /// Текст счётчика для ячейки, например `"10/20"`.
    var progressText: String {
        "\(completedCount)/\(totalCount)"
    }
}

// MARK: - Mock

extension ListItem {
    /// Моковый элемент для превью.
    static let mock = ListItem(
        id: UUID(),
        title: "Новый год",
        icon: .calendarNumber,
        color: .slBlue,
        completedCount: 10,
        totalCount: 20
    )
}
