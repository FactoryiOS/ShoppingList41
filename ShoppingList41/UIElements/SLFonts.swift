//
//  SLFonts.swift
//  ShoppingList41
//
//  Created by VIctoria Soboleva on 09.12.2026.
//

import SwiftUI

enum SLFonts {
    static let largeTitle: Font = .system(size: 34, weight: .regular)
    static let title1: Font = .system(size: 28, weight: .semibold)
    static let title2: Font = .system(size: 22, weight: .semibold)
    static let title3: Font = .system(size: 20, weight: .medium)
    
    static let headline: Font = .system(size: 17, weight: .medium)
    static let body: Font = .system(size: 17, weight: .regular)
    static let callout: Font = .system(size: 16, weight: .regular)
    static let footnote: Font = .system(size: 13, weight: .regular)
    
    /// Усиленный `title3` (20, semibold).
    /// В Figma заголовок ячейки списка — Rubik Medium (500) 20pt;
    /// в SF Pro medium визуально тоньше, поэтому используется semibold.
    static let title3Emphasized: Font = .system(size: 20, weight: .semibold)
    
    /// Усиленный `headline` (17, semibold).
    /// В Figma вторая часть счётчика — Rubik Medium (500) 17pt;
    /// в SF Pro medium почти сливается с regular, поэтому используется semibold.
    static let headlineEmphasized: Font = .system(size: 17, weight: .semibold)
}
