import Foundation
import Testing
@testable import TaskList

@MainActor
struct TaskListTests {
    private let store = PretendStore()
    private let list: TaskList

    init() {
        list = TaskList(store: store)
        list.load()
    }

    private func add(_ title: String) {
        list.newTitle = title
        list.add()
    }

    @Test func savesATrimmedTitle() {
        add("  Buy rice ")
        #expect(store.rows == [TaskItem(id: 1, title: "Buy rice")])
        #expect(list.newTitle == "")
        #expect(list.leftToDo == "1 left to do")
    }

    @Test func explainsABadTitle() {
        add("   ")
        #expect(list.message == "Write a task first.")
        add(String(repeating: "a", count: TaskList.maxTitle + 1))
        #expect(list.message == "Use 120 characters or fewer.")
        add(String(repeating: "a", count: TaskList.maxTitle))
        #expect(list.message == nil)
        #expect(list.tasks.count == 1)
    }

    @Test func ticksAndDeletes() {
        add("Buy rice")
        list.setDone(1, true)
        #expect(store.rows[0].isDone)
        #expect(list.leftToDo == "0 left to do")
        list.delete(1)
        #expect(store.rows.isEmpty)
        #expect(list.tasks.isEmpty)
    }

    @Test func keepsWhatYouSeeTrueWhenSavingFails() {
        add("Buy rice")
        store.isBroken = true
        add("Call home")
        #expect(list.newTitle == "Call home")
        #expect(list.message == "The task could not be saved. Try again.")
        list.setDone(1, true)
        #expect(!list.tasks[0].isDone)
        list.delete(1)
        #expect(list.tasks.count == 1)
    }

    @Test func neverHidesTasksThatItCouldNotRead() {
        add("Buy rice")
        store.isBroken = true
        let list = TaskList(store: store)
        list.load()
        #expect(!list.isLoaded)
        #expect(list.message == "The list could not be opened.")

        // Adding a task tries to open the list again first.
        list.newTitle = "Call home"
        list.add()
        #expect(list.newTitle == "Call home")
        store.isBroken = false
        list.add()
        #expect(list.tasks.map(\.title) == ["Buy rice", "Call home"])
    }
}

/// Uses a real database file in a temporary folder.
struct TaskStoreTests {
    private let folder = FileManager.default.temporaryDirectory.appending(path: "task-list-test-\(UUID())")
    private var file: URL { folder.appending(path: "new/tasks.db") }

    @Test func keepsTasksInTheFile() throws {
        defer { try? FileManager.default.removeItem(at: folder) }
        let title = "It's 50% done'); DROP TABLE tasks;--"
        let added = try TaskStore(file: file).add(title)
        try TaskStore(file: file).setDone(added.id, true)
        #expect(try TaskStore(file: file).all() == [TaskItem(id: added.id, title: title, isDone: true)])
        try TaskStore(file: file).delete(added.id)
        #expect(try TaskStore(file: file).all().isEmpty)
    }

    @Test func refusesADamagedFile() throws {
        defer { try? FileManager.default.removeItem(at: folder) }
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try Data(String(repeating: "This is not a database. ", count: 100).utf8).write(to: file)
        #expect(throws: StoreError.self) { try TaskStore(file: file).all() }
    }
}

/// Keeps its rows in memory, and can break when a test asks for it.
private final class PretendStore: TaskStoring {
    var rows: [TaskItem] = []
    var isBroken = false

    func all() throws -> [TaskItem] {
        try check()
        return rows
    }

    func add(_ title: String) throws -> TaskItem {
        try check()
        let item = TaskItem(id: Int64(rows.count + 1), title: title)
        rows.append(item)
        return item
    }

    func setDone(_ id: Int64, _ isDone: Bool) throws {
        try check()
        for index in rows.indices where rows[index].id == id { rows[index].isDone = isDone }
    }

    func delete(_ id: Int64) throws {
        try check()
        rows.removeAll { $0.id == id }
    }

    private func check() throws {
        if isBroken { throw StoreError(message: "database or disk is full") }
    }
}
