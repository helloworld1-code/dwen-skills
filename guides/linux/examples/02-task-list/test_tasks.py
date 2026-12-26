import sqlite3
import tempfile
import unittest
from pathlib import Path

from tasks import MAX_TITLE, Task, TaskList, TaskStore


class PretendStore:
    """Keeps its rows in memory, and can break when a test asks for it."""

    def __init__(self):
        self.rows = []
        self.broken = False

    def all(self):
        return [Task(row.id, row.title, row.done) for row in self.rows]

    def add(self, title):
        self._check()
        self.rows.append(Task(len(self.rows) + 1, title))
        return Task(len(self.rows), title)

    def set_done(self, id, done):
        self._check()
        next(row for row in self.rows if row.id == id).done = done

    def delete(self, id):
        self._check()
        self.rows = [row for row in self.rows if row.id != id]

    def _check(self):
        if self.broken:
            raise sqlite3.OperationalError("database or disk is full")


class TaskListTests(unittest.TestCase):
    def setUp(self):
        self.store = PretendStore()
        self.list = TaskList(self.store)
        self.assertTrue(self.list.load())

    def test_saves_a_trimmed_title(self):
        self.assertTrue(self.list.add("  Buy rice "))
        self.assertEqual(self.store.all(), [Task(1, "Buy rice")])
        self.assertEqual(self.list.left_to_do, "1 left to do")

    def test_explains_a_bad_title(self):
        self.assertFalse(self.list.add("   "))
        self.assertEqual(self.list.message, "Write a task first.")
        self.assertFalse(self.list.add("a" * (MAX_TITLE + 1)))
        self.assertEqual(self.list.message, "Use 120 characters or fewer.")
        self.assertTrue(self.list.add("a" * MAX_TITLE))
        self.assertEqual(self.list.message, "")
        self.assertEqual(len(self.list.tasks), 1)

    def test_ticks_and_deletes(self):
        self.list.add("Buy rice")
        task = self.list.tasks[0]
        self.assertTrue(self.list.set_done(task, True))
        self.assertTrue(self.store.all()[0].done)
        self.assertEqual(self.list.left_to_do, "0 left to do")
        self.assertTrue(self.list.delete(task))
        self.assertEqual(self.store.all(), [])
        self.assertEqual(self.list.tasks, [])

    def test_keeps_what_you_see_true_when_saving_fails(self):
        self.list.add("Buy rice")
        task = self.list.tasks[0]
        self.store.broken = True
        self.assertFalse(self.list.add("Call home"))
        self.assertEqual(self.list.message, "The task could not be saved. Try again.")
        self.assertFalse(self.list.set_done(task, True))
        self.assertFalse(task.done)
        self.assertFalse(self.list.delete(task))
        self.assertEqual(self.list.tasks, [task])


class TaskStoreTests(unittest.TestCase):
    """Uses a real database file in a temporary folder."""

    def setUp(self):
        folder = tempfile.TemporaryDirectory(prefix="task-list-test-")
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name) / "new" / "tasks.db"

    def test_keeps_tasks_in_the_file(self):
        title = "It's 50% done'); DROP TABLE tasks;--"
        added = TaskStore(self.path).add(title)
        TaskStore(self.path).set_done(added.id, True)
        self.assertEqual(TaskStore(self.path).all(), [Task(added.id, title, True)])
        TaskStore(self.path).delete(added.id)
        self.assertEqual(TaskStore(self.path).all(), [])

    def test_a_damaged_file_gives_a_message(self):
        self.path.parent.mkdir()
        self.path.write_bytes(b"This is not a database. " * 100)
        tasks = TaskList(TaskStore(self.path))
        self.assertFalse(tasks.load())
        self.assertEqual(tasks.message, "The list could not be opened.")


if __name__ == "__main__":
    unittest.main()
