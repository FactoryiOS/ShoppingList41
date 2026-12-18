//
//  EmptyStateView.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 15.12.2026.
//

import SwiftUI

// MARK: - Тип плейсхолдера

enum EmptyStateType {
    case emptyLists
    case emptyProducts
    
    var imageName: ImageResource {
        switch self {
        case .emptyLists: .emptyListsIllustration2
        case .emptyProducts: .emptyProductsIllustration
        }
    }
    
    var title: String {
        "Давайте спланируем покупки!"
    }
    
    var subtitle: String {
        switch self {
        case .emptyLists:
            "Создайте свой первый список"
        case .emptyProducts:
            "Начните добавлять товары"
        }
    }
    
    /// Доля ширины экрана, которую занимает иллюстрация.
    var imageWidthFraction: CGFloat {
        switch self {
        case .emptyLists:
            Self.emptyListsImageWidthFraction
        case .emptyProducts:
            Self.emptyProductsImageWidthFraction
        }
    }
    
    // MARK: - Layout Constants
    
    /// Ширина макета Figma, для которого подобраны размеры иллюстраций (pt).
    private static let figmaDesignWidth: CGFloat = 375
    
    /// Ширина иллюстрации пустого списка списков из Figma (pt).
    private static let emptyListsImageWidth: CGFloat = 277
    
    /// Ширина иллюстрации пустого списка товаров из Figma (pt).
    private static let emptyProductsImageWidth: CGFloat = 343
    
    /// Доля ширины экрана для иллюстрации пустого списка списков: `277 / 375 ≈ 0.74`.
    private static let emptyListsImageWidthFraction: CGFloat =
    emptyListsImageWidth / figmaDesignWidth
    
    /// Доля ширины экрана для иллюстрации пустого списка товаров.
    ///
    /// В Figma ширина картинки — `343pt` при макете `375pt` (≈ `0.91`),
    /// но при горизонтальных отступах `24pt` с каждой стороны
    /// картинка не помещается в доступную ширину (`375 - 48 = 327pt`).
    /// Поэтому значение ограничено `0.85` (что даёт `375 * 0.85 = 318.75pt`).
    private static let emptyProductsImageWidthFraction: CGFloat = 0.85
}

// MARK: - View
/// Переиспользуемый плейсхолдер для пустых состояний экрана.
struct EmptyStateView: View {
    let type: EmptyStateType
    
    var body: some View {
        VStack(spacing: 0) {
            Image(type.imageName)
                .resizable()
                .scaledToFit()
                .containerRelativeFrame(.horizontal) { length, _ in
                    length * type.imageWidthFraction
                }
                .padding(.bottom, 24)
            
            Text(type.title)
                .font(SLFonts.title3)
                .foregroundStyle(Color(.slPrimaryText))
                .multilineTextAlignment(.center)
                .padding(.bottom, 4)
            
            Text(type.subtitle)
                .font(SLFonts.body)
                .foregroundStyle(Color(.slPrimaryText))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Preview

#Preview("Пустые списки — светлая") {
    EmptyStateView(type: .emptyLists)
        .background(Color(.slBackground))
        .preferredColorScheme(.light)
}

#Preview("Пустые списки — темная") {
    EmptyStateView(type: .emptyLists)
        .background(Color(.slBackground))
        .preferredColorScheme(.dark)
}

#Preview("Пустые товары — светлая") {
    EmptyStateView(type: .emptyProducts)
        .background(Color(.slBackground))
        .preferredColorScheme(.light)
}

#Preview("Пустые товары — темная") {
    EmptyStateView(type: .emptyProducts)
        .background(Color(.slBackground))
        .preferredColorScheme(.dark)
}
