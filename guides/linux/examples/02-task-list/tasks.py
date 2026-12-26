"""The tasks and the database. There is no window code here, so it is easy to test."""
import sqlite3
from contextlib import closing
from dataclasses import dataclass
from pathlib import Path

MAX_TITLE = 120


@dataclass
class Task:
    id: int
    title: str
    done: bool = False


class TaskStore:
    """Keeps the tasks in a SQLite file."""

    def __init__(self, path):
        self.path = Path(path)

    def all(self):
        with self._open() as db:
            rows = db.execute("SELECT id, title, done FROM tasks ORDER BY id")
            return [Task(id, title, bool(done)) for id, title, done in rows]

    # Values go in through the question marks, never inside the SQL text,
    # so typed text can never run as a command. The second "db" in "with" saves the change.
    def add(self, title):
        with self._open() as db, db:
            return Task(db.execute("INSERT INTO tasks (title) VALUES (?)", (title,)).lastrowid, title)

    def set_done(self, id, done):
        with self._open() as db, db:
            db.execute("UPDATE tasks SET done = ? WHERE id = ?", (done, id))

    def delete(self, id):
        with self._open() as db, db:
            db.execute("DELETE FROM tasks WHERE id = ?", (id,))

    def _open(self):
        self.path.parent.mkdir(parents=True, exist_ok=True)
        db = sqlite3.connect(self.path)
        try:
            db.execute(
                """CREATE TABLE IF NOT EXISTS tasks (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    title TEXT NOT NULL,
                    done INTEGER NOT NULL DEFAULT 0
                )"""
            )
        except sqlite3.Error:
            db.close()
            raise
        return closing(db)  # Closes the file when the "with" ends.


class TaskList:
    """Everything the window does. It knows nothing about buttons or text boxes."""

    def __init__(self, store):
        self.store = store
        self.tasks = []
        self.message = ""

    @property
    def left_to_do(self):
        return f"{sum(not task.done for task in self.tasks)} left to do"

    def load(self):
        return self._try("The list could not be opened.", self._load)

    def add(self, text):
        """Save a new task. Return False, with a message, if that is not possible."""
        title = text.strip()
        if not title:
            self.message = "Write a task first."
            return False
        if len(title) > MAX_TITLE:
            self.message = f"Use {MAX_TITLE} characters or fewer."
            return False
        return self._try("The task could not be saved. Try again.", lambda: self.tasks.append(self.store.add(title)))

    def set_done(self, task, done):
        saved = self._try("The change could not be saved. Try again.", lambda: self.store.set_done(task.id, done))
        if saved:
            task.done = done
        return saved

    def delete(self, task):
        deleted = self._try("The task could not be deleted. Try again.", lambda: self.store.delete(task.id))
        if deleted:
            self.tasks.remove(task)
        return deleted

    def _load(self):
        self.tasks = self.store.all()

    def _try(self, problem, change):
        try:
            change()
        except (sqlite3.Error, OSError):
            self.message = problem
            return False
        self.message = ""
        return True
