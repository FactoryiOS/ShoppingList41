//
//  ListItemCell.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 18.12.2026.
//

import SwiftUI

/// Ячейка списка покупок.
struct ListItemCell: View {
    let item: ListItem
    
    var body: some View {
        HStack(spacing: 16) {
            iconView
            titleLabel
            Spacer()
            progressLabel
                .foregroundStyle(Color(.slPrimaryText))
        }
        .padding(16)
        .background(Color(.slCardBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    // MARK: - Subviews
    
    private var iconView: some View {
        ZStack {
            Circle()
                .fill(Color(item.color.color))
                .frame(width: 48, height: 48)
            
            Image(item.icon.imageResource)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .foregroundStyle(Color(.slIconForegroundSelected))
        }
    }
    
    private var titleLabel: some View {
        Text(item.title)
            .font(SLFonts.title3Emphasized)
            .foregroundStyle(Color(.slPrimaryText))
            .lineLimit(1)
    }
    
    /// Счётчик вида `10/20`: `10/` — `body`, `20` — `headlineEmphasized`.
    private var progressLabel: Text {
        Text("\(item.completedCount)/")
            .font(SLFonts.body)
        + Text("\(item.totalCount)")
            .font(SLFonts.headlineEmphasized)
    }
}

// MARK: - Preview

#Preview("Ячейка — светлая") {
    ListItemCell(item: .mock)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.slBackground))
        .preferredColorScheme(.light)
}

#Preview("Ячейка — темная") {
    ListItemCell(item: .mock)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.slBackground))
        .preferredColorScheme(.dark)
}
