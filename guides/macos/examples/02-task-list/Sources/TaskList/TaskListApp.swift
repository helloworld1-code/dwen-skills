import SwiftUI

@main
struct TaskListApp: App {
    @State private var list = TaskList(store: TaskStore(
        file: .applicationSupportDirectory.appending(path: "com.example.TaskList/tasks.db")
    ))

    init() {
        // Only needed for `swift run`: lets the window come to the front and accept typing.
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate()
    }

    var body: some Scene {
        Window("Task list", id: "main") {
            ContentView(list: list)
        }
        .defaultSize(width: 420, height: 480)
    }
}
