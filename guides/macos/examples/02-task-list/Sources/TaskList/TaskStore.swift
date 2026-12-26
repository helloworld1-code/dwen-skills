import Foundation
import SQLite3

/// One saved task.
struct TaskItem: Identifiable, Equatable {
    let id: Int64
    let title: String
    var isDone = false
}

/// What the list needs from a store. Tests can use a pretend one.
protocol TaskStoring {
    func all() throws -> [TaskItem]
    func add(_ title: String) throws -> TaskItem
    func setDone(_ id: Int64, _ isDone: Bool) throws
    func delete(_ id: Int64) throws
}

struct StoreError: Error {
    let message: String
}

/// Keeps the tasks in a SQLite file. SQLite is part of macOS, so there is nothing to install.
final class TaskStore: TaskStoring {
    private let file: URL
    private var database: OpaquePointer?

    init(file: URL) {
        self.file = file
    }

    deinit {
        sqlite3_close_v2(database)
    }

    func all() throws -> [TaskItem] {
        try run("SELECT id, title, done FROM tasks ORDER BY id") { row in
            TaskItem(
                id: sqlite3_column_int64(row, 0),
                title: String(cString: sqlite3_column_text(row, 1)),
                isDone: sqlite3_column_int(row, 2) != 0
            )
        }
    }

    func add(_ title: String) throws -> TaskItem {
        try run("INSERT INTO tasks (title) VALUES (?)", [.text(title)])
        return TaskItem(id: sqlite3_last_insert_rowid(database), title: title)
    }

    func setDone(_ id: Int64, _ isDone: Bool) throws {
        try run("UPDATE tasks SET done = ? WHERE id = ?", [.number(isDone ? 1 : 0), .number(id)])
    }

    func delete(_ id: Int64) throws {
        try run("DELETE FROM tasks WHERE id = ?", [.number(id)])
    }

    private enum Value {
        case text(String)
        case number(Int64)
    }

    /// Values go in through the question marks, never inside the SQL text, so typed text can never run as a command.
    @discardableResult
    private func run<Row>(_ sql: String, _ values: [Value] = [], read: (OpaquePointer) -> Row = { _ in }) throws -> [Row] {
        try open()
        var statement: OpaquePointer?
        defer { sqlite3_finalize(statement) }
        try check(sqlite3_prepare_v2(database, sql, -1, &statement, nil))

        for (index, value) in values.enumerated() {
            let place = Int32(index + 1)
            switch value {
            case .number(let number):
                try check(sqlite3_bind_int64(statement, place, number))
            case .text(let text):
                // The -1 at the end asks SQLite to make its own copy of the text.
                try check(sqlite3_bind_text(statement, place, text, -1, unsafeBitCast(-1, to: sqlite3_destructor_type.self)))
            }
        }

        var rows: [Row] = []
        while true {
            let result = sqlite3_step(statement)
            guard result == SQLITE_ROW, let statement else {
                try check(result)
                return rows
            }
            rows.append(read(statement))
        }
    }

    private func open() throws {
        guard database == nil else { return }
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        do {
            try check(sqlite3_open(file.path, &database))
            try check(sqlite3_exec(database, """
                CREATE TABLE IF NOT EXISTS tasks (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    title TEXT NOT NULL,
                    done INTEGER NOT NULL DEFAULT 0
                )
                """, nil, nil, nil))
        } catch {
            sqlite3_close_v2(database)
            database = nil
            throw error
        }
    }

    private func check(_ result: Int32) throws {
        guard [SQLITE_OK, SQLITE_DONE].contains(result) else {
            throw StoreError(message: String(cString: sqlite3_errmsg(database)))
        }
    }
}
