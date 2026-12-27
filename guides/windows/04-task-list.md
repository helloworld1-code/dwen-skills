Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [WinUI ideas you need](05-winui.md)

# ![Project 2: a task list that remembers](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/04-task-list.svg)

Build a task list that saves to a database on the computer and works without the internet.

**On this page:** [What you will make](#what-you-will-make) · [Run it](#run-it) · [Check it](#check-it) · [How the parts fit](#how-the-parts-fit) · [The database](#the-database) · [The view model](#the-view-model) · [The window](#the-window) · [Change the database later](#change-the-database-later) · [Practice](#practice)

## What you will make

<img src="../assets/screens/windows-task-list.png" alt="Task list window with one finished task, one open task and the text 1 left to do" width="420">

You add a task, tick it, and delete it. The tasks are still there when you close the app and open it again.

| Part | Version used here |
|---|---|
| .NET, with C# 14 | 10 |
| Windows App SDK, with WinUI 3 | 2.7.2 |
| CommunityToolkit.Mvvm, which writes the repeated code for you | 8.4.2 |
| Microsoft.Data.Sqlite, the database | 10.0.16 |
| MSTest, for tests | 4.5.3 |

**These versions were built and tested together** ![](../assets/icons/circle-check.svg).

## Run it

The same way as [Project 1](03-first-app.md#run-the-finished-app): open `TaskList.slnx` in Visual Studio, or go to the folder `dwen-skills/guides/windows/examples/02-task-list/TaskList` and type `winapp run`.

**Try these:**

- Press **Add task** with nothing typed. You should see a message.
- Add two tasks. For the second one, press **Enter**.
- Tick one, then close the app and open it again. Both tasks should still be there.
- Make the window very narrow. Long tasks should wrap.

## Check it

![](../assets/icons/circle-check.svg) Run these in the folder `02-task-list`:

| Command | What it does |
|---|---|
| `dotnet build TaskList.slnx -p:Platform=x64` | Builds everything. On an Arm PC, use `ARM64` |
| `dotnet test --project TaskList.Tests` | 5 tests: the rules with a pretend store, and the store with a real database file |

The tests use a temporary folder. They never touch your own list.

## How the parts fit

```text
MainPage  --- add, tick, delete --->  TaskListViewModel  --- save --->  TaskStore  --->  tasks.db
MainPage  <-- changed values -------  TaskListViewModel  <-- load ----  TaskStore  <---  tasks.db
```

| File | Job |
|---|---|
| [`TaskList/MainPage.xaml`](examples/02-task-list/TaskList/MainPage.xaml) | Shows the list and reports what people do |
| [`TaskList.Core/TaskListViewModel.cs`](examples/02-task-list/TaskList.Core/TaskListViewModel.cs) | Checks the input, saves, and holds what the window shows |
| [`TaskList.Core/TaskStore.cs`](examples/02-task-list/TaskList.Core/TaskStore.cs) | Talks to the database |

This split is called **MVVM**: Model, View, ViewModel. You will see the name everywhere in Windows development. The point is simple: everything except the window can be tested without a window.

## The database

**SQLite** is a small database that keeps everything in one file. You talk to it in **SQL**, the language of databases.

```csharp
using var command = connection.CreateCommand();
command.CommandText = "UPDATE tasks SET done = $done WHERE id = $id";
command.Parameters.AddWithValue("$done", isDone);
command.Parameters.AddWithValue("$id", id);
command.ExecuteNonQuery();
```

**Typed text never becomes part of the SQL.** `$id` is a safe slot for the value. If you glue text into the SQL yourself, someone can type a command and your app will run it. A test saves the title `It's 50% done'); DROP TABLE tasks;--` and gets it back unchanged.

**`using` closes things for you**, also when something goes wrong.

**Where is the file?** In the `TaskListExample` folder inside your local app data. The code asks Windows for the place and never writes a fixed path such as `C:\Users\...`:

```csharp
Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData)
```

An app that is installed as a package can get its own private copy of that place, and Windows can remove it with the app ([Microsoft](https://learn.microsoft.com/en-us/windows/msix/desktop/desktop-to-uwp-behind-the-scenes)). So do not keep the only copy of important files there.

## The view model

```csharp
[ObservableProperty]
public partial string NewTitle { get; set; } = "";

[RelayCommand]
private void Add()
```

- `[ObservableProperty]` tells the window when the value changes.
- `[RelayCommand]` turns the method into an `AddCommand` that a button can use.
- `partial` lets the toolkit write the rest of the code while you build.

**Older examples** put `[ObservableProperty]` above a private field, such as `private string newTitle;`. The toolkit now recommends the `partial` property shown here.

**The box is only cleared after the task is saved.** If saving fails, your text is still there and a message appears. A test uses a broken store to check this.

## The window

```xml
<TextBox
    Header="New task"
    Text="{x:Bind ViewModel.NewTitle, Mode=TwoWay, UpdateSourceTrigger=PropertyChanged}" />
<Button Command="{x:Bind ViewModel.AddCommand}" Content="Add task" />
```

`x:Bind` connects the window to the view model. `TwoWay` means that typing changes the value, and changing the value changes the box. See [Show data](05-winui.md#show-data).

**Each Delete button has its own name** for screen readers, such as "Delete Buy rice". Without it, a person hears "Delete, Delete, Delete".

## Change the database later

Once people use your app, their computers hold the old table. A new version of your app must be able to change it without losing anything. That is a **migration**.

SQLite has a free number for this, `PRAGMA user_version`. It starts at 0 ([SQLite](https://www.sqlite.org/pragma.html#pragma_user_version)). When the app opens the file, read the number, make each missing change, then raise the number. ![](../assets/icons/book-open.svg)

If your app has many tables, look at [EF Core](https://learn.microsoft.com/en-us/ef/core/), Microsoft's larger database library. It writes migrations for you.

## Practice

1. Add a "Clear finished" button. Write the test for the view model first.
2. Show the finished tasks at the bottom of the list when the app starts. You only need to change the SQL. Harder: move a task at the moment you tick it. For that, change the view model too.
3. Add a due date, with a migration. Add tasks with the old version, then run the new one and check that nothing is lost.

---

Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [WinUI ideas you need](05-winui.md)
