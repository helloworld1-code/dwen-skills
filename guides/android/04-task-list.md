Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [Compose ideas you need](05-compose.md)

# ![Project 2: a task list that remembers](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/04-task-list.svg)

Build a task list that saves to a database on the phone and works without the internet.

**On this page:** [What you will make](#what-you-will-make) · [Run it](#run-it) · [Check it](#check-it) · [How the parts fit](#how-the-parts-fit) · [The database](#the-database) · [The ViewModel](#the-viewmodel) · [Change the database later](#change-the-database-later) · [Practice](#practice)

## What you will make

<img src="../assets/screens/android-task-list.png" alt="Task list on an Android phone with one finished task, one open task and the text 1 left to do" width="300">

You add a task, tick it, and delete it. The tasks are still there when you close the app and open it again.

| Part | Version used here |
|---|---|
| Kotlin | 2.5.0 |
| Compose, through its bill of materials (BOM) | 2026.12.00 |
| Room, the database library | 3.0.3 |
| Lifecycle, for the ViewModel | 2.11.1 |
| KSP, which writes the database code for you | 2.3.16 |
| Android Gradle plugin | 9.5.3 |
| Gradle | 9.9.4 |

**These versions were built and tested together** ![](../assets/icons/circle-check.svg). JetBrains lists the Android Gradle plugin only up to 9.4.1, and Gradle only up to 9.8.1, as fully supported with Kotlin 2.5.0. Newer ones can show warnings ([Kotlin](https://kotlinlang.org/docs/gradle-configure-project.html)).

## Run it

Open the folder `dwen-skills/guides/android/examples/02-task-list` in Android Studio, the same way as in [Project 1](03-first-app.md#run-the-finished-app), and press **Run**.

**Try these:**

- Press **Add task** with nothing typed. You should see a message.
- Add two tasks. Tick one.
- Turn the phone sideways. Nothing should change.
- Close the app from the recent apps screen, then open it again. The tasks should still be there.

## Check it

![](../assets/icons/circle-check.svg)

| Command | What it does |
|---|---|
| `./gradlew testDebugUnitTest` | 6 quick tests of the rules and the ViewModel, with a pretend database |
| `./gradlew connectedDebugAndroidTest` | 2 tests on a phone or emulator, with a real database |

**Use an emulator, or a phone without your own tasks in this app.** The screen test uses the app's real list and expects it to be empty. Android also removes the app when the tests finish.

## How the parts fit

```text
TaskScreen  --- add, tick, delete --->  TaskViewModel  --- save --->  TaskDao  --->  the database file
TaskScreen  <------ new list ---------  TaskViewModel  <-- Flow ----  TaskDao  <---  the database file
```

Actions go one way, and data comes back the other way. The screen never changes the list itself.

| File | Job |
|---|---|
| [`TaskScreen.kt`](examples/02-task-list/app/src/main/java/com/example/tasklist/TaskScreen.kt) | Shows the list and reports what people do |
| [`TaskViewModel.kt`](examples/02-task-list/app/src/main/java/com/example/tasklist/TaskViewModel.kt) | Checks the input, saves, and holds what the screen shows |
| [`TaskDatabase.kt`](examples/02-task-list/app/src/main/java/com/example/tasklist/TaskDatabase.kt) | The table, the questions to it, and how to open it |
| [`TaskRules.kt`](examples/02-task-list/app/src/main/java/com/example/tasklist/TaskRules.kt) | Checks a title. No Android code |

This is a small version of the structure in Google's [guide to app architecture](https://developer.android.com/topic/architecture).

## The database

**SQLite** is a small database that keeps everything in one file on the phone. **Room** is Google's library on top of it. You write three things:

```kotlin
@Entity(tableName = "tasks")
data class Task(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val title: String,
    val done: Boolean = false,
)
```

1. An **entity** is one row in a table.
2. A **DAO** holds the questions you ask the table. They are written in **SQL**, the language of databases. Room checks the SQL when you build, so a spelling mistake in a column name stops the build and not the app.
3. The **database** class joins them.

**Typed text never becomes part of the SQL.** The name after the colon is a safe slot for the value:

```kotlin
@Query("UPDATE tasks SET done = :done WHERE id = :id")
suspend fun setDone(id: Long, done: Boolean)
```

A test saves the title `It's 50% done'); DROP TABLE tasks;--` and gets it back unchanged.

**The list updates by itself.** `watchAll()` gives a `Flow`. Room sends a new list each time the table changes.

**Most tutorials still show Room 2.** Its names start with `androidx.room`. Room 3 uses `androidx.room3` and asks you to choose a driver with `setDriver`. Google's own guide now uses Room 3 ([Google](https://developer.android.com/training/data-storage/room)). Do not mix the two.

## The ViewModel

Android can throw away a screen and make a new one, for example when you turn the phone. A **ViewModel** survives that, so the data does not have to load again.

```kotlin
val tasks: StateFlow<List<Task>?> =
    dao.watchAll().stateIn(viewModelScope, SharingStarted.WhileSubscribed(5_000), null)
```

- `stateIn` keeps the newest list ready for the screen.
- `WhileSubscribed(5_000)` stops listening 5 seconds after the screen is gone. Turning the phone is quicker than that.
- The first value is `null`, meaning "not loaded yet". So the screen does not say "No tasks yet" for a moment while it is still loading.

On the screen, `collectAsStateWithLifecycle()` reads it, and stops when the app is not visible.

**The box is only cleared after the task is saved.** If saving fails, your text is still there and a message appears.

## Change the database later

Once people use your app, their phones hold the old table. If you change an entity, you must also raise `version` and tell Room how to change the old table. That is a **migration**.

![](../assets/icons/book-open.svg) Room can work out simple ones, such as a new column with a default value. Read [Migrate your Room database](https://developer.android.com/training/data-storage/room/migrating-db-versions) before your first change. For this, Room needs the files that it saves in [`app/schemas`](examples/02-task-list/app/schemas). Keep them in Git.

**Never use `fallbackToDestructiveMigration` in a real app.** It deletes everyone's data when a migration is missing.

## Practice

1. Add a "Clear finished" button. Write the DAO test first.
2. Show the finished tasks at the bottom of the list. You only need to change the SQL.
3. Add a due date, with a migration. Install the old version, add tasks, then install the new one and check that nothing is lost.

---

Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [Compose ideas you need](05-compose.md)
