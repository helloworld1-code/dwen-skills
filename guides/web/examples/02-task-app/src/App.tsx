import { type SubmitEvent, useEffect, useRef, useState } from "react";
import { addTask, deleteTask, listTasks, setTaskDone, type Task } from "./api.ts";
import { TaskItem } from "./TaskItem.tsx";

export default function App() {
  const [tasks, setTasks] = useState<Task[]>([]);
  const [title, setTitle] = useState("");
  const [page, setPage] = useState<"loading" | "failed" | "ready">("loading");
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const heading = useRef<HTMLHeadingElement>(null);

  function load() {
    listTasks()
      .then((saved) => {
        setTasks(saved);
        setPage("ready");
      })
      .catch(() => setPage("failed"));
  }

  // Load the saved tasks once, when the page opens.
  useEffect(load, []);

  // Make one change at a time, and show one friendly message if it fails.
  async function run(change: () => Promise<void>) {
    if (saving) return;
    setSaving(true);
    setError("");
    try {
      await change();
    } catch {
      setError("That did not work. Please try again.");
    } finally {
      setSaving(false);
    }
  }

  function handleAdd(event: SubmitEvent<HTMLFormElement>) {
    event.preventDefault();
    const clean = title.trim();
    if (clean === "") return;
    void run(async () => {
      const task = await addTask(clean);
      setTasks((old) => [...old, task]); // make a new array, never push
      // Empty the box, unless something new was typed while saving.
      setTitle((now) => (now.trim() === clean ? "" : now));
    });
  }

  const handleToggle = (task: Task) =>
    run(async () => {
      const saved = await setTaskDone(task.id, !task.done);
      setTasks((old) => old.map((t) => (t.id === saved.id ? saved : t)));
    });

  const handleDelete = (task: Task) =>
    run(async () => {
      await deleteTask(task.id);
      setTasks((old) => old.filter((t) => t.id !== task.id));
      heading.current?.focus(); // the deleted button had the keyboard focus
    });

  if (page === "loading") return <main>Loading…</main>;

  if (page === "failed") {
    return (
      <main>
        <p role="alert">Could not load your tasks. Is the server running?</p>
        <button type="button" onClick={load}>
          Try again
        </button>
      </main>
    );
  }

  // Worked out from tasks, so it does not need its own state.
  const left = tasks.filter((t) => !t.done).length;
  const summary = tasks.length > 0 ? `${left} left to do` : "No tasks yet. Add your first one above.";

  return (
    <main>
      <h1 ref={heading} tabIndex={-1}>
        Task list
      </h1>

      <form onSubmit={handleAdd}>
        <label htmlFor="title">New task</label>
        <input
          id="title"
          value={title}
          maxLength={200}
          onChange={(event) => setTitle(event.target.value)}
        />
        <button type="submit">Add task</button>
      </form>

      {error && <p role="alert">{error}</p>}

      {/* Safari needs this role to announce a list that has no bullets. */}
      <ul role="list">
        {tasks.map((task) => (
          <TaskItem key={task.id} task={task} onToggle={handleToggle} onDelete={handleDelete} />
        ))}
      </ul>

      <p role="status">{saving ? "Saving…" : summary}</p>
    </main>
  );
}
