import SwiftUI

@main
struct TipCalculatorApp: App {
    init() {
        // Only for `swift run` on a Mac: lets the window come to the front and accept typing.
        #if os(macOS)
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate()
        #endif
    }

    var body: some Scene {
        WindowGroup("Tip calculator") {
            ContentView()
        }
    }
}
