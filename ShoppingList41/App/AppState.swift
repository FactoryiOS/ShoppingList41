//
//  AppState.swift
//  ShoppingList41
//
//  Created by Victoria Akaemova on 24.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class AppState {
    private(set) var isShowingWelcome = !UserDefaults.standard.bool(forKey: Keys.hasShownWelcome)

    func handleWelcomeAppear() {
        UserDefaults.standard.set(true, forKey: Keys.hasShownWelcome)
    }

    func handleStart() {
        isShowingWelcome = false
    }

    private enum Keys {
        static let hasShownWelcome = "hasShownWelcome"
    }
}
