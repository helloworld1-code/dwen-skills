import SwiftUI

@main
struct TipCalculatorApp: App {
    init() {
        // Only needed for `swift run`: lets the window come to the front and accept typing.
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate()
    }

    var body: some Scene {
        // Window makes one window. The app quits when you close it.
        Window("Tip calculator", id: "main") {
            ContentView()
        }
        .windowResizability(.contentSize)
    }
}
