//
//  WelcomeView.swift
//  ShoppingList41
//
//  Created by Victoria Akaemova on 20.12.2026.
//

import SwiftUI

struct WelcomeView: View {
    let onStart: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 0) {
            ViewThatFits(in: .vertical) {
                content
                    .padding(.bottom, 50)

                ScrollView {
                    content
                        .padding(.vertical, 16)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            SLButton(title: "Начать", action: onStart)
                .padding(.bottom, 20)
        }
        .padding(.horizontal, 16)
        .background(Color(.slBackground).ignoresSafeArea())
    }

    // MARK: - Content

    private var content: some View {
        VStack(spacing: 48) {
            Text("Добро пожаловать!")
                .font(SLFonts.largeTitle)
                .foregroundStyle(
                    colorScheme == .dark
                    ? Color(.slWhite)
                    : Color(.slPrimaryText)
                )

            Image(.onboardingIllustration)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 277)
                .accessibilityHidden(true)

            VStack(spacing: 12) {
                Text("Никогда не забывайте,\nчто нужно купить")
                    .font(SLFonts.title2)
                    .frame(minHeight: Constants.subtitleMinHeight)

                Text("Создавайте списки\nи не переживайте о покупках")
                    .font(SLFonts.body)
                    .frame(minHeight: Constants.descriptionMinHeight)
            }
            .lineSpacing(2)
            .foregroundStyle(Color(.slPrimaryText))
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Constants

    private enum Constants {
        static let subtitleMinHeight: CGFloat = 56
        static let descriptionMinHeight: CGFloat = 44
    }
}

// MARK: - Preview

#Preview("Светлая тема") {
    WelcomeView {}
        .preferredColorScheme(.light)
}

#Preview("Тёмная тема") {
    WelcomeView {}
        .preferredColorScheme(.dark)
}
