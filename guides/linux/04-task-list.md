Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [GTK ideas you need](05-gtk.md)

# ![Project 2: a task list that remembers](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/04-task-list.svg)

Build an app that saves its data in a database on the computer.

**On this page:** [Run it](#run-it) · [Check it](#check-it) · [How the parts fit](#how-the-parts-fit) · [The database](#the-database) · [The list](#the-list) · [The window](#the-window) · [Practice](#practice)

## Run it

![](../assets/icons/book-open.svg) The window was **not run on Linux yet**. You need the repository from [Project 1](03-first-app.md#run-the-finished-app). From the folder that holds `dwen-skills`:

```bash
cd dwen-skills/guides/linux/examples/02-task-list
```

```bash
python3 main.py
```

**Try these:**

- Press **Add task** with nothing typed. You should see a message.
- Add two tasks. Press **Enter** for one, and the button for the other.
- Tick one, then close the app and open it again. Both tasks should still be there.
- Delete a task with the bin button.
- Add a very long task, and one with an emoji.

## Check it

![](../assets/icons/circle-check.svg) In the same folder:

```bash
python3 -m unittest
```

You should see `Ran 6 tests` and `OK`. Four tests check the rules with a pretend store. Two use a real database file in a temporary folder, so they never touch your own list.

## How the parts fit

```text
TaskWindow  --- add, tick, delete --->  TaskList  --- save --->  TaskStore  --->  tasks.db
TaskWindow  <-- tasks and message ----  TaskList  <-- load ----  TaskStore  <---  tasks.db
```

| File | Job |
|---|---|
| [`main.py`](examples/02-task-list/main.py) | `TaskWindow` shows the list and reports what people do |
| [`tasks.py`](examples/02-task-list/tasks.py) | `TaskList` checks the input. `TaskStore` talks to the database |
| [`test_tasks.py`](examples/02-task-list/test_tasks.py) | The tests |
| `com.example.TaskList.*` | The menu entry, icon, description and Flatpak recipe. See [Share your app](08-publish.md) |

`tasks.py` does not know GTK. That is why it can be tested without a window.

## The database

**SQLite** is a small database that keeps everything in one file. Python includes it. You talk to it in **SQL**, the language of databases.

```python
db.execute("UPDATE tasks SET done = ? WHERE id = ?", (done, id))
```

**Typed text never becomes part of the SQL.** Each `?` is a safe slot for a value. If you glue text into the SQL yourself, someone can type a command and your app will run it. A test saves the title `It's 50% done'); DROP TABLE tasks;--` and gets it back unchanged.

**`with` does two different jobs here:**

```python
with self._open() as db, db:
```

- The first part, `self._open()`, closes the file at the end.
- The second `db` saves the change, or takes it back if something went wrong. SQLite's own `with` does not close the file ([Python](https://docs.python.org/3/library/sqlite3.html#how-to-use-the-connection-context-manager)).

**Where is the file?** The code asks the system and never writes a fixed path such as `/home/...`:

```python
path = Path(GLib.get_user_data_dir()) / APP_ID / "tasks.db"
```

That is normally `~/.local/share/com.example.TaskList/tasks.db`. Folders that start with a dot are hidden. In the Files app, press **Control + H** to see them. Delete the folder `com.example.TaskList` to remove the example's data.

## The list

**It saves first, then changes what you see.** If saving fails, the window still shows the truth, and the typed text stays in the box:

```python
saved = self._try("The change could not be saved. Try again.", lambda: self.store.set_done(task.id, done))
if saved:
    task.done = done
return saved
```

`_try` runs the change. It catches database and disk errors, and turns them into a message that people understand. Other errors are mistakes in the code, so they are not hidden.

**A test can break the store on purpose.** `TaskList` gets its store from outside. The app gives it the real one, and a test gives it `PretendStore`, which can act like a full disk.

## The window

**Each task becomes one row.** `add_row` makes a check button, a bin button and a `Gtk.ListBoxRow` around them. A few hundred rows are fine. For thousands, use [`Gtk.ListView`](https://docs.gtk.org/gtk4/class.ListView.html), which only makes the rows that you can see.

**Extra values travel with the signal.** `delete` needs to know which task and which row:

```python
delete.connect("clicked", self.delete, task, row)
```

**A failed tick goes back.** The check button has already changed when the signal arrives. If saving fails, the code sets the old value again. That sends the same signal once more, so `tick` first checks if anything really changed.

**A button with only an icon needs a name.** The tooltip says `Delete Buy rice`. GTK also gives it to screen readers when there is no other name ([GTK](https://docs.gtk.org/gtk4/section-accessibility.html)).

**Opening the app twice shows the same window.** `activate` first asks for `get_active_window()`. It only makes a new window when there is none.

## Practice

1. Show the number of finished tasks too.
2. Add a button that deletes all finished tasks. [Ask first](05-gtk.md#ask-a-question).
3. Let people change the text of a task. Write the test first.
4. Add an undo button after deleting, with a [toast](05-gtk.md#a-short-message).
5. Add a date to each task. The old database has no column for it, so read [Change a database later](06-data.md#change-a-database-later) first.

---

Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [GTK ideas you need](05-gtk.md)
