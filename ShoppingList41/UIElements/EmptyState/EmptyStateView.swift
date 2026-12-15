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
    
    var imageName: String {
        switch self {
        case .emptyLists:
            return "emptyListsIllustration2"
        case .emptyProducts:
            return "emptyProductsIllustration"
        }
    }
    
    var title: String {
        switch self {
        case .emptyLists, .emptyProducts:
            return "Давайте спланируем покупки!"
        }
    }
    
    var subtitle: String {
        switch self {
        case .emptyLists:
            return "Создайте свой первый список"
        case .emptyProducts:
            return "Начните добавлять товары"
        }
    }
    
    var imageWidthFraction: CGFloat {
        switch self {
        case .emptyLists:
            return 0.74
        case .emptyProducts:
            return 0.85
        }
    }
}

// MARK: - View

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
                .foregroundStyle(Color("SLPrimaryText"))
                .multilineTextAlignment(.center)
                .padding(.bottom, 4)
            
            Text(type.subtitle)
                .font(SLFonts.body)
                .foregroundStyle(Color("SLPrimaryText"))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Preview

#Preview("Пустые списки — светлая") {
    EmptyStateView(type: .emptyLists)
        .background(Color("SLBackground"))
        .preferredColorScheme(.light)
}

#Preview("Пустые списки — темная") {
    EmptyStateView(type: .emptyLists)
        .background(Color("SLBackground"))
        .preferredColorScheme(.dark)
}

#Preview("Пустые товары — светлая") {
    EmptyStateView(type: .emptyProducts)
        .background(Color("SLBackground"))
        .preferredColorScheme(.light)
}

#Preview("Пустые товары — темная") {
    EmptyStateView(type: .emptyProducts)
        .background(Color("SLBackground"))
        .preferredColorScheme(.dark)
}
