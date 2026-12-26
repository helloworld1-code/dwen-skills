"""The window of the task list."""
import sys
from pathlib import Path

import gi

gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, GLib, Gtk, Pango  # noqa: E402  (the versions must be chosen first)

from tasks import TaskList, TaskStore  # noqa: E402

APP_ID = "com.example.TaskList"


class TaskWindow(Adw.ApplicationWindow):
    def __init__(self, app, tasks):
        super().__init__(application=app, title="Task list", default_width=440, default_height=560)
        self.tasks = tasks

        self.entry = Adw.EntryRow(title="New task")
        self.entry.connect("entry-activated", self.add)  # The Enter key.
        entry_group = Adw.PreferencesGroup()
        entry_group.add(self.entry)

        button = Gtk.Button(label="Add task")
        button.add_css_class("suggested-action")
        button.connect("clicked", self.add)

        self.message = Gtk.Label(xalign=0, wrap=True, visible=False)
        self.message.add_css_class("error")

        self.empty = Gtk.Label(label="No tasks yet.", xalign=0)
        self.rows = Gtk.ListBox(selection_mode=Gtk.SelectionMode.NONE)
        self.rows.add_css_class("boxed-list")
        self.left = Gtk.Label(xalign=0)

        page = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=12)
        for side in ("top", "bottom", "start", "end"):
            page.set_property(f"margin-{side}", 18)
        for part in (entry_group, button, self.message, self.empty, self.rows, self.left):
            page.append(part)

        view = Adw.ToolbarView(content=Gtk.ScrolledWindow(child=Adw.Clamp(child=page)))
        view.add_top_bar(Adw.HeaderBar())
        self.set_content(view)

        self.tasks.load()
        for task in self.tasks.tasks:
            self.add_row(task)
        self.refresh()

    def add(self, *_):
        # The text stays in the box unless the task is safely stored.
        if self.tasks.add(self.entry.get_text()):
            self.add_row(self.tasks.tasks[-1])
            self.entry.set_text("")
        self.entry.grab_focus()
        self.refresh()

    def add_row(self, task):
        title = Gtk.Label(label=task.title, xalign=0, wrap=True, wrap_mode=Pango.WrapMode.WORD_CHAR)
        check = Gtk.CheckButton(child=title, active=task.done, hexpand=True)
        # An icon has no text. The tooltip is also the name that screen readers say.
        delete = Gtk.Button(icon_name="user-trash-symbolic", tooltip_text=f"Delete {task.title}", valign=Gtk.Align.CENTER)
        delete.add_css_class("flat")

        line = Gtk.Box(spacing=12, margin_top=6, margin_bottom=6, margin_start=12, margin_end=6)
        line.append(check)
        line.append(delete)
        row = Gtk.ListBoxRow(child=line, activatable=False, focusable=False)
        self.rows.append(row)

        check.connect("toggled", self.tick, task)
        delete.connect("clicked", self.delete, task, row)

    def tick(self, check, task):
        if check.get_active() == task.done:
            return
        if not self.tasks.set_done(task, check.get_active()):
            check.set_active(task.done)  # Saving failed, so put the old tick back.
        self.refresh()

    def delete(self, _button, task, row):
        if self.tasks.delete(task):
            self.rows.remove(row)
            self.entry.grab_focus()
        self.refresh()

    def refresh(self):
        message = self.tasks.message
        self.message.set_label(message)
        self.message.set_visible(message != "")
        if message:
            # From the window, because GTK can drop a message from a label that was hidden until now.
            self.announce(message, Gtk.AccessibleAnnouncementPriority.MEDIUM)
        self.empty.set_visible(not self.tasks.tasks)
        self.rows.set_visible(bool(self.tasks.tasks))
        self.left.set_label(self.tasks.left_to_do)


def activate(app):
    window = app.get_active_window()
    if window is None:
        path = Path(GLib.get_user_data_dir()) / APP_ID / "tasks.db"
        window = TaskWindow(app, TaskList(TaskStore(path)))
    window.present()


if __name__ == "__main__":
    app = Adw.Application(application_id=APP_ID)
    app.connect("activate", activate)
    sys.exit(app.run(sys.argv))
