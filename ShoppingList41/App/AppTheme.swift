//
//  AppTheme.swift
//  ShoppingList41
//
//  Created by Victoria Akaemova on 25.12.2026.
//

import SwiftUI

enum AppTheme: String, CaseIterable {
    case light
    case dark
    case system

    static let storageKey = "appTheme"

    var title: String {
        switch self {
        case .light:
            "Светлая"
        case .dark:
            "Тёмная"
        case .system:
            "Системная"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .light:
            .light
        case .dark:
            .dark
        case .system:
            nil
        }
    }
}
