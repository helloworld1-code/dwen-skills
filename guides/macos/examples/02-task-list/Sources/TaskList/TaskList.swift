import Foundation
import Observation

/// Everything the window shows and does. It knows nothing about buttons or text boxes.
@MainActor
@Observable
final class TaskList {
    static let maxTitle = 120

    var newTitle = ""
    private(set) var tasks: [TaskItem] = []
    private(set) var message: String?
    /// False until the saved tasks were read, so the window never says "No tasks yet" when it does not know.
    private(set) var isLoaded = false

    private let store: TaskStoring

    init(store: TaskStoring) {
        self.store = store
    }

    var leftToDo: String {
        "\(tasks.count { !$0.isDone }) left to do"
    }

    func load() {
        attempt("The list could not be opened.") {
            tasks = try store.all()
            isLoaded = true
        }
    }

    func add() {
        let title = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else {
            message = "Write a task first."
            return
        }
        guard title.count <= Self.maxTitle else {
            message = "Use \(Self.maxTitle) characters or fewer."
            return
        }
        if !isLoaded { load() }
        guard isLoaded else { return }
        // The text stays in the box unless the task is safely stored.
        attempt("The task could not be saved. Try again.") {
            tasks.append(try store.add(title))
            newTitle = ""
        }
    }

    func setDone(_ id: TaskItem.ID, _ isDone: Bool) {
        attempt("The change could not be saved. Try again.") {
            try store.setDone(id, isDone)
            if let index = tasks.firstIndex(where: { $0.id == id }) {
                tasks[index].isDone = isDone
            }
        }
    }

    func delete(_ id: TaskItem.ID) {
        attempt("The task could not be deleted. Try again.") {
            try store.delete(id)
            tasks.removeAll { $0.id == id }
        }
    }

    private func attempt(_ problem: String, _ change: () throws -> Void) {
        do {
            try change()
            message = nil
        } catch {
            message = problem
        }
    }
}
