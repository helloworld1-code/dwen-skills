Previous: [Project 2: a full web app](04-task-app.md) · [All pages](README.md) · Next: [The server and the database](06-server.md)

# ![React ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/05-react.svg)

These ideas are explained with the code of the task app from [Project 2](04-task-app.md). Open that folder and read along. You do not need to type anything. The row is in `src/TaskItem.tsx`, the main screen is in `src/App.tsx`, and the code that talks to the server is in `src/api.ts`.

## Component

A function that returns what should appear on screen. Its name starts with a capital letter.

## Props

Values passed into a component. They are read-only. This row receives a task and two functions to call:

```tsx
import type { Task } from "./api.ts";

type TaskItemProps = {
  task: Task;
  onToggle: (task: Task) => void;
  onDelete: (task: Task) => void;
};

export function TaskItem({ task, onToggle, onDelete }: TaskItemProps) {
  return (
    <li>
      <label>
        <input type="checkbox" checked={task.done} onChange={() => onToggle(task)} />
        <span className={task.done ? "done" : undefined}>{task.title}</span>
      </label>
      <button type="button" aria-label={`Delete ${task.title}`} onClick={() => onDelete(task)}>
        Delete
      </button>
    </li>
  );
}
```

The row never changes the task itself. It calls `onToggle` or `onDelete`, and the parent does the work. Data goes down, events go up.

## State

Values a component remembers. Changing state with its setter makes React draw the screen again.

```tsx
const [tasks, setTasks] = useState<Task[]>([]);
const [title, setTitle] = useState("");
const [page, setPage] = useState<"loading" | "failed" | "ready">("loading");
const [saving, setSaving] = useState(false);
const [error, setError] = useState("");
```

## Updating a list

Make a new list each time. If you change the old one with `push`, React may not notice.

| To | Write |
|---|---|
| Add | `setTasks((old) => [...old, task])` |
| Change one | `setTasks((old) => old.map((t) => (t.id === saved.id ? saved : t)))` |
| Remove one | `setTasks((old) => old.filter((t) => t.id !== task.id))` |

## Effects

`useEffect` connects your component to something outside React. Here it loads the tasks when the page opens:

```tsx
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
```

The empty `[]` means "only when the component first appears". In development, `StrictMode` runs it twice on purpose to help you find bugs. For bigger apps, use a data-loading library or a framework instead of writing this by hand.

## Every screen that loads data has four states

Design all of them: loading, empty, error and loaded. This is the whole component:

```tsx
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
```

Details worth noticing:

- `left` is not state. If you can work something out from what you already have, just calculate it.
- The form is hidden when loading fails. Otherwise you could add a task to a list you cannot see.
- `saving` allows one change at a time, so pressing Enter twice does not save the task twice.
- After a delete, keyboard focus moves to the heading. The button that had it is gone.

**Talking to the server** is kept in one file, so the rest of the app does not deal with addresses or status codes:

```ts
export type Task = { id: number; title: string; done: boolean };

async function request<T>(path: string, options?: RequestInit): Promise<T> {
  const res = await fetch(`/api/tasks${path}`, {
    headers: { "Content-Type": "application/json" },
    ...options,
  });
  // fetch does not throw for 404 or 500, so check res.ok yourself.
  if (!res.ok) throw new Error(`Request failed with status ${res.status}`);
  return res.status === 204 ? (undefined as T) : ((await res.json()) as T);
}

export const listTasks = () => request<Task[]>("");

export const addTask = (title: string) =>
  request<Task>("", { method: "POST", body: JSON.stringify({ title }) });

export const setTaskDone = (id: number, done: boolean) =>
  request<Task>(`/${id}`, { method: "PATCH", body: JSON.stringify({ done }) });

export const deleteTask = (id: number) => request<void>(`/${id}`, { method: "DELETE" });
```

---

Previous: [Project 2: a full web app](04-task-app.md) · [All pages](README.md) · Next: [The server and the database](06-server.md)
