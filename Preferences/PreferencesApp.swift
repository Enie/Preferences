import SwiftUI

@main
struct PreferencesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .background(.clear)
        }
        .windowStyle(.hiddenTitleBar)
        
        Settings {
            Preferences()
        }
    }
}
