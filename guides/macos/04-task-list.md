Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [SwiftUI ideas you need](05-swiftui.md)

# ![Project 2: a task list that remembers](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/04-task-list.svg)

Build a task list that saves to a database on your Mac and works without the internet.

**On this page:** [What you will make](#what-you-will-make) · [Run it](#run-it) · [Check it](#check-it) · [How the parts fit](#how-the-parts-fit) · [The database](#the-database) · [The list](#the-list) · [The window](#the-window) · [Change the database later](#change-the-database-later) · [Practice](#practice)

## What you will make

<img src="../assets/screens/macos-task-list.png" alt="Task list window with one finished task, one open task and the text 1 left to do" width="420">

You add a task, tick it, and delete it. The tasks are still there when you close the app and open it again.

**Nothing to install:** the database, SQLite, is part of macOS.

## Run it

The same ways as [Project 1](03-first-app.md#run-the-finished-app): go to the folder `dwen-skills/guides/macos/examples/02-task-list` and type `swift run`, or run `./make-app.sh 02-task-list` in the folder `examples`.

**Try these:**

- Press **Add task** with nothing typed. You should see a message.
- Add two tasks. Press **Return** for one, and the button for the other.
- Tick one, then close the app and open it again. Both tasks should still be there.
- Click a row beside its text, then press **Delete**.

## Check it

![](../assets/icons/circle-check.svg) In the folder `02-task-list`:

```bash
swift test
```

It runs 7 tests: the rules with a pretend store, and the store with a real database file. The tests use a temporary folder. They never touch your own list.

## How the parts fit

```text
ContentView  --- add, tick, delete --->  TaskList  --- save --->  TaskStore  --->  tasks.db
ContentView  <-- changed values -------  TaskList  <-- load ----  TaskStore  <---  tasks.db
```

| File | Job |
|---|---|
| [`ContentView.swift`](examples/02-task-list/Sources/TaskList/ContentView.swift) | Shows the list and reports what people do |
| [`TaskList.swift`](examples/02-task-list/Sources/TaskList/TaskList.swift) | Checks the input, saves, and holds what the window shows |
| [`TaskStore.swift`](examples/02-task-list/Sources/TaskList/TaskStore.swift) | Talks to the database |
| [`TaskListApp.swift`](examples/02-task-list/Sources/TaskList/TaskListApp.swift) | Starts the app and says where the database goes |

Everything except the window can be tested without a window.

## The database

**SQLite** is a small database that keeps everything in one file. You talk to it in **SQL**, the language of databases.

```swift
try run("UPDATE tasks SET done = ? WHERE id = ?", [.number(isDone ? 1 : 0), .number(id)])
```

**Typed text never becomes part of the SQL.** Each `?` is a safe slot for a value. If you glue text into the SQL yourself, someone can type a command and your app will run it. A test saves the title `It's 50% done'); DROP TABLE tasks;--` and gets it back unchanged.

**SQLite is written in C**, an older language, so its functions look different: they return a number for success or failure, and you must close what you open. `TaskStore` hides this in one function named `run`. The rest of the app only sees normal Swift.

- `defer { sqlite3_finalize(statement) }` closes the command, also when something goes wrong.
- `check` turns a bad number into a Swift error, with the message from SQLite.

**Where is the file?** The code asks macOS for the place and never writes a fixed path such as `/Users/...`:

```swift
.applicationSupportDirectory.appending(path: "com.example.TaskList/tasks.db")
```

That is `Library/Application Support` in your home folder. In Finder, choose **Go**, **Go to Folder**, and type `~/Library/Application Support/com.example.TaskList`. Delete that folder to remove the example's data.

**Why not SwiftData?** SwiftData is Apple's own toolkit for saving records, and it needs less code. It also needs Xcode to build, and this project should work without it. [Records](06-data.md#records) shows both.

## The list

`TaskList` is a class marked `@Observable`. When one of its values changes, every part of the window that uses it updates.

```swift
@MainActor
@Observable
final class TaskList {
    var newTitle = ""
    private(set) var tasks: [TaskItem] = []
    private(set) var message: String?
}
```

- **`private(set)`** means that the window can read the tasks but not change them. It must ask, with `add`, `setDone` or `delete`.
- **`@MainActor`** makes sure that the values only change where the window may be changed.

**It saves first, then changes the window.** If saving fails, the window still shows the truth, and the typed text stays in the box:

```swift
attempt("The task could not be saved. Try again.") {
    tasks.append(try store.add(title))
    newTitle = ""
}
```

**It never says "No tasks yet" when it does not know.** If the file could not be read, `isLoaded` stays `false`, the message stays, and adding a task tries to read the file again first. Without this, people would think that their tasks are gone.

**The store is a promise, not a fixed type.** `TaskList` asks for anything that follows the protocol `TaskStoring`. The app gives it the real database. A test gives it a pretend store that can break on purpose, which is hard to do with a real disk.

## The window

- **`@Bindable`** gives you the `$` link to an `@Observable` object: `$list.newTitle`.
- **`Toggle` with a hand-made `Binding`** reads the tick from the list, and sends a change through `setDone`, so it is saved.
- **`List(selection:)` with `.onDeleteCommand`** makes the **Delete** key work on the chosen row, as people expect on a Mac.
- **`ContentUnavailableView`** explains an empty list, so a new user is not looking at nothing.
- **`Button("Delete \(task.title)", ...)` with `.labelStyle(.iconOnly)`** shows only the bin, but a screen reader says "Delete Buy rice".
- **`@FocusState`** puts the cursor in the box when the window opens and after each task, so you can keep typing.

**Small lists only.** Each change here is quick, so it runs directly. Loading many thousands of rows would freeze the window. See [Slow work](05-swiftui.md#slow-work).

## Change the database later

Once people use your app, their Macs hold the old version of your database. `CREATE TABLE IF NOT EXISTS` does nothing when the table is already there, so a new column does not appear by itself.

SQLite keeps a number for you, `user_version`. Use it to run each change once:

```sql
PRAGMA user_version;                      -- starts at 0
ALTER TABLE tasks ADD COLUMN due TEXT;    -- run this only when it was 0
PRAGMA user_version = 1;
```

Test it with a real old file: install the old version, add tasks, then open the new version.

## Practice

1. Show the number of finished tasks next to the open ones. Write the test first.
2. Add a button that deletes all finished tasks, and ask before it does so.
3. Let people rename a task.
4. Add a date to each task, with the version number above. Do not lose old tasks.

---

Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [SwiftUI ideas you need](05-swiftui.md)
