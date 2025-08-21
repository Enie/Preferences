import SwiftUI
import Cocoa

struct ContentView: View {
    @Environment(\.openSettings) private var openSettings
    
    var body: some View {
        HStack {
            Button {
                openSettings()
            } label: {
                Text("SwiftUI")
            }
            Button {
                openAppKitSettings()
            } label: {
                Text("AppKit")
            }
        }
        .padding()
    }
    
    func openAppKitSettings() {
        let hostingController = NSHostingController(rootView: Preferences())
        
        let settings = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 500, height: 400),
            styleMask: [.titled, .closable, .resizable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        
//        settings.level = .statusBar
        settings.contentViewController = hostingController
        settings.title = "Settings"
//        settings.titleVisibility = .visible
//        settings.titlebarAppearsTransparent = true
//        settings.toolbarStyle = .preference
        
        settings.isReleasedWhenClosed = true
        settings.makeKeyAndOrderFront(nil)
        settings.orderFrontRegardless()
        settings.center()
    }
}

#Preview {
    ContentView()
}
