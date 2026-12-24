import SwiftUI

@main
struct MyApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            if appState.isShowingWelcome {
                WelcomeView(onStart: appState.handleStart)
                    .onAppear(perform: appState.handleWelcomeAppear)
            } else {
                MyListsView()
            }
        }
    }
}
