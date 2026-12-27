Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

# ![GTK ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/05-gtk.svg)

How widgets, menus, dialogs, files and slow work fit together in a GTK app.

**On this page:** [Widgets and signals](#widgets-and-signals) · [Layout](#layout) · [Small and large windows](#small-and-large-windows) · [Menus and shortcuts](#menus-and-shortcuts) · [Ask a question](#ask-a-question) · [A short message](#a-short-message) · [Open a file](#open-a-file) · [Slow work](#slow-work) · [Colours and styles](#colours-and-styles) · [Which version has what](#which-version-has-what) · [Old code you will find](#old-code-you-will-find)

![](../assets/icons/book-open.svg) The examples on this page were written from the official pages and **not run**. They are pieces to put into a project, not full apps. In most of them, `self` is your window.

## Widgets and signals

A **widget** is one part of a window: a button, a label, a box. A widget can hold other widgets.

| Idea | Example | Meaning |
|---|---|---|
| Property | `label.set_label("Hi")` | A value of the widget. You can also give it at the start: `Gtk.Label(label="Hi")` |
| Signal | `button.connect("clicked", self.save)` | Something happened. GTK calls your method |
| Method | `window.present()` | Tells the widget to do something |

**GTK calls you, not the other way round.** `app.run()` waits for clicks, keys and drawing, and calls your methods one at a time. This is the **main loop**. While your method runs, the window is frozen, so keep methods short. See [Slow work](#slow-work).

**The first value a method gets is the widget that sent the signal.** Write `def save(self, button):`, or `def save(self, *_):` if you do not need it.

## Layout

| You want | Use |
|---|---|
| Parts in a row, or below each other | `Gtk.Box` |
| Rows and columns | `Gtk.Grid` |
| Something that scrolls | `Gtk.ScrolledWindow` |
| Content that does not get too wide | `Adw.Clamp` |
| A group of settings or fields | `Adw.PreferencesGroup` with rows inside |
| A title bar on top of a page | `Adw.ToolbarView` with `Adw.HeaderBar` |
| Several pages with a back button | `Adw.NavigationView` |
| A list beside the content | `Adw.NavigationSplitView` |

Four properties decide most of the rest:

- **`hexpand` and `vexpand`:** take the space that is left.
- **`halign` and `valign`:** where the widget sits in its space: start, centre, end, or fill.
- **`spacing`:** the space between the parts of a box.
- **`margin_top`** and the others: the space around a widget.

Do not set fixed sizes for text. Other languages and larger letters need more room.

## Small and large windows

GNOME also runs on small screens. A **breakpoint** changes the layout when the window gets narrow. The window needs a smallest size:

```python
self.set_size_request(360, 294)

narrow = Adw.Breakpoint.new(Adw.BreakpointCondition.parse("max-width: 500sp"))
narrow.add_setter(self.choices_box, "orientation", Gtk.Orientation.VERTICAL)
self.add_breakpoint(narrow)
```

When the window gets wider again, the old value comes back by itself ([libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/class.Breakpoint.html)).

## Menus and shortcuts

A menu item does not call a method directly. It names an **action**, and the action calls your method. A keyboard shortcut can use the same action.

This makes the main menu, the button with three lines. `Gio` comes from `gi.repository` too:

```python
def add_menu(app, header):
    action = Gio.SimpleAction.new("about", None)
    action.connect("activate", show_about, app)
    app.add_action(action)
    app.set_accels_for_action("window.close", ["<Control>w"])

    menu = Gio.Menu()
    menu.append("About Task list", "app.about")
    header.pack_end(Gtk.MenuButton(
        icon_name="open-menu-symbolic", menu_model=menu, primary=True, tooltip_text="Main menu"))


def show_about(_action, _value, app):
    about = Adw.AboutDialog(
        application_name="Task list", application_icon="com.example.TaskList",
        developer_name="Your name", version="1.0.0")
    about.present(app.get_active_window())
```

- **`app.`** in front of the name means that the action belongs to the app. Actions of one window start with `win.`.
- **`window.close`** is an action that every GTK window already has. The About item needs no shortcut. GNOME keeps **F1** for help.
- **`primary=True`** opens the menu with **F10**.
- Common shortcuts: `<Control>n` for new, `<Control>f` for find, `<Control>w` to close the window. GNOME has [a list](https://developer.gnome.org/hig/reference/keyboard.html).

## Ask a question

Ask before something that cannot be undone. Name the action on the button, not "Yes":

```python
def ask_delete(self, *_):
    dialog = Adw.AlertDialog(heading="Delete finished tasks?", body="You cannot undo this.")
    dialog.add_response("cancel", "Cancel")
    dialog.add_response("delete", "Delete")
    dialog.set_response_appearance("delete", Adw.ResponseAppearance.DESTRUCTIVE)
    dialog.set_default_response("cancel")
    dialog.set_close_response("cancel")
    dialog.connect("response", self.answered)
    dialog.present(self)

def answered(self, _dialog, response):
    if response == "delete":
        self.delete_finished()
```

**The code does not wait at `present`.** It goes on, and `answered` runs later. The **Escape** key gives the close response, so it must be the safe one ([libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/class.AlertDialog.html)).

## A short message

A **toast** is a small message that goes away by itself. It fits "Task deleted", with an undo button. Put an `Adw.ToastOverlay` around your content once:

```python
self.toasts = Adw.ToastOverlay(child=page)
```

```python
def say_deleted(self, task):
    toast = Adw.Toast(title="Task deleted", button_label="Undo")
    toast.connect("button-clicked", lambda *_: self.put_back(task))
    self.toasts.add_toast(toast)
```

Do not use a toast for an error that people must read. It can be gone before they see it.

## Open a file

Let people choose the file. In a [sandbox](06-data.md#the-sandbox), your app then gets only that one file:

```python
def choose_file(self, *_):
    Gtk.FileDialog(title="Open a text file").open(self, None, self.file_chosen)

def file_chosen(self, dialog, result):
    try:
        file = dialog.open_finish(result)
    except GLib.Error:
        return  # The person closed the dialog.
    file.load_contents_async(None, self.file_loaded)

def file_loaded(self, file, result):
    try:
        _ok, data, _etag = file.load_contents_finish(result)
        self.show_text(data.decode())
    except (GLib.Error, UnicodeDecodeError):
        self.show_message("This file could not be opened as text.")
```

Many GTK jobs come in two halves like this. A method that starts the job, and a `_finish` method that gives the result or the error.

## Slow work

Reading a large file or asking a server can take seconds. Do it in a **thread**, which runs beside the main loop. Put `import threading` at the top of the file, and add `GLib` to the `from gi.repository import` line:

```python
def load(self, *_):
    self.spinner.set_visible(True)
    threading.Thread(target=self.load_in_background, daemon=True).start()

def load_in_background(self):
    try:
        text = read_something_slow()
    except OSError:
        GLib.idle_add(self.loaded, None)
    else:
        GLib.idle_add(self.loaded, text)

def loaded(self, text):
    self.spinner.set_visible(False)
    self.show_message("Could not load it. Try again." if text is None else text)
```

**Only the main loop may touch widgets.** `GLib.idle_add` asks it to call your method when it has time. Changing a label from another thread can crash the app, and not every time, which makes it hard to find ([PyGObject](https://pygobject.gnome.org/guide/threading.html)).

A database connection has the same rule: open a new one inside the thread.

**`async` and `await` also work,** with less code. The simplest form needs PyGObject 3.55.3 or newer, so not Debian 13 ([PyGObject](https://pygobject.gnome.org/guide/asynchronous.html)).

## Colours and styles

**Dark mode needs no work** if you use libadwaita's widgets and do not choose your own colours. People choose light or dark in **Settings**, and your app follows.

Ready-made style classes cover most needs:

| Class | Use it for |
|---|---|
| `suggested-action` | The one main button |
| `destructive-action` | A button that deletes |
| `flat` | A quiet button inside a row |
| `boxed-list` | A list with rounded corners |
| `title-1` to `title-4` | Headings |
| `error`, `warning`, `success` | Coloured text. Always say it in words too |

```python
button.add_css_class("suggested-action")
```

All of them are on the [style classes page](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/style-classes.html). GTK also reads CSS, much like a web page, but only a part of it.

## Which version has what

A widget that is newer than someone's system stops the app there. Pick the oldest version that you support, and stay with it. Inside a [Flatpak](08-publish.md) you choose the version yourself.

| libadwaita | New in it |
|---|---|
| 1.4 | `ToolbarView`, `NavigationView`, `NavigationSplitView`, `Breakpoint`, `SwitchRow`, `SpinRow` |
| 1.5 | `AlertDialog`, `AboutDialog`, `PreferencesDialog` |
| 1.6 | `Spinner`, `ButtonRow`, `BottomSheet` |
| 1.7, in Debian 13 | `ToggleGroup`, `WrapBox` |
| 1.8 | `ShortcutsDialog` |
| 1.9, in Ubuntu 26.04 | `Sidebar` |

Each page of the [libadwaita docs](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/) says **since** which version a part exists. Those docs describe the newest version, not yours.

## Old code you will find

| You see | It means | Today |
|---|---|---|
| `gi.require_version("Gtk", "3.0")` | GTK 3. Much of it does not work in GTK 4 | GTK 4 |
| `import gtk` or `pygtk` | GTK 2 and Python 2 | Do not use it |
| `window.show_all()` | GTK 3. Widgets were hidden at first | `window.present()` |
| `box.pack_start(...)` | GTK 3 | `box.append(...)` |
| `Gtk.main()` | GTK 3 | `app.run()` |
| `Gtk.MessageDialog`, `Adw.MessageDialog` | Deprecated: it still works, but will go away | `Adw.AlertDialog` |
| `Gtk.FileChooserDialog` | Deprecated | `Gtk.FileDialog` |
| `Gtk.TreeView`, `Gtk.ListStore` | Deprecated | `Gtk.ListView` or `Gtk.ColumnView` |
| `Adw.AboutWindow` | Deprecated | `Adw.AboutDialog` |
| `Gtk.ComboBoxText` | Deprecated | `Gtk.DropDown` or `Adw.ComboRow` |

**X11 and Wayland** are two ways to put windows on the screen. Wayland is the newer one, and GNOME on Ubuntu 26.04 uses only that. GTK handles both, so you seldom notice. Old advice about placing a window at an exact spot does not work on Wayland.

---

Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)
