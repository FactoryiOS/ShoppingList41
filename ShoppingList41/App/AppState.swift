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
    private(set) var isShowingWelcome: Bool
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        isShowingWelcome = !userDefaults.bool(forKey: Keys.hasCompletedWelcome)
    }

    func handleStart() {
        userDefaults.set(true, forKey: Keys.hasCompletedWelcome)
        isShowingWelcome = false
    }

    private enum Keys {
        static let hasCompletedWelcome = "hasCompletedWelcome"
    }
}
