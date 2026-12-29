import SwiftUI

@main
struct MyApp: App {
    @State private var appState = AppState()
    @AppStorage(AppTheme.storageKey) private var selectedTheme: AppTheme = .system

    var body: some Scene {
        WindowGroup {
            Group {
                if appState.isShowingWelcome {
                    WelcomeView(onStart: appState.handleStart)
                } else {
                    MyListsView(selectedTheme: $selectedTheme)
                }
            }
            .preferredColorScheme(selectedTheme.colorScheme)
        }
    }
}
