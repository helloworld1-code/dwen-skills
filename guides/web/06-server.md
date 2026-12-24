Previous: [React ideas you need](05-react.md) · [All pages](README.md) · Next: [Test, fix and protect your app](07-quality.md)

# ![](../assets/icons/logos/nodejs.svg) ![](../assets/icons/logos/express.svg) ![](../assets/icons/logos/sqlite.svg) The server and the database

This page explains the `server/` folder of the task app from [Project 2](04-task-app.md). Open that folder and read along. You do not need to type anything.

## ![](../assets/icons/logos/sqlite.svg) The database

In `server/db.ts`:

```ts
import { DatabaseSync } from "node:sqlite";

export type Task = { id: number; title: string; done: boolean };
type Row = { id: number; title: string; done: number };

const toTask = (row: Row): Task => ({ ...row, done: row.done === 1 });

export function openTaskStore(path: string) {
  const db = new DatabaseSync(path);
  db.exec(`
    CREATE TABLE IF NOT EXISTS tasks (
      id    INTEGER PRIMARY KEY,
      title TEXT    NOT NULL,
      done  INTEGER NOT NULL DEFAULT 0
    )
  `);

  // The ? marks keep user input separate from the SQL, which stops SQL injection.
  const all = db.prepare("SELECT id, title, done FROM tasks ORDER BY id");
  const insert = db.prepare("INSERT INTO tasks (title) VALUES (?) RETURNING id, title, done");
  const update = db.prepare("UPDATE tasks SET done = ? WHERE id = ? RETURNING id, title, done");
  const remove = db.prepare("DELETE FROM tasks WHERE id = ?");

  return {
    list: () => (all.all() as Row[]).map(toTask),
    add: (title: string) => toTask(insert.get(title) as Row),
    setDone(id: number, done: boolean) {
      const row = update.get(done ? 1 : 0, id) as Row | undefined;
      return row ? toTask(row) : undefined;
    },
    remove: (id: number) => remove.run(id).changes === 1,
    close: () => db.close(),
  };
}

export type TaskStore = ReturnType<typeof openTaskStore>;
```

- `CREATE TABLE IF NOT EXISTS` is safe to run every time the app starts.
- The `?` marks are **placeholders**. The database treats whatever goes there as a value, never as a command. **Never build SQL by joining text with user input.**
- SQLite has no true/false type, so the code stores `0` or `1` and converts it.

## ![](../assets/icons/logos/express.svg) The endpoints

In `server/app.ts`:

```ts
import express, { type ErrorRequestHandler } from "express";
import helmet from "helmet";
import type { TaskStore } from "./db.ts";

const MAX_TITLE = 200;

// Accept only plain whole numbers such as "12", not "0x1" or "1.0".
const toId = (text: string) => (/^[1-9]\d*$/.test(text) ? Number(text) : NaN);

export function createApp(store: TaskStore, webFolder?: string) {
  const app = express();

  // Adds security headers. One rule is off because it makes Safari ask for
  // https://localhost, which does not exist here, and show a blank page.
  app.use(helmet({ contentSecurityPolicy: { directives: { upgradeInsecureRequests: null } } }));
  app.use(express.json({ limit: "10kb" })); // refuses very large requests

  app.get("/api/tasks", (_req, res) => {
    res.json(store.list());
  });

  app.post("/api/tasks", (req, res) => {
    // Never trust the browser: check the input again on the server.
    const title = typeof req.body?.title === "string" ? req.body.title.trim() : "";
    if (title === "" || title.length > MAX_TITLE) {
      res.status(400).json({ error: `Title must be 1 to ${MAX_TITLE} characters.` });
      return;
    }
    res.status(201).json(store.add(title));
  });

  app.patch("/api/tasks/:id", (req, res) => {
    if (typeof req.body?.done !== "boolean") {
      res.status(400).json({ error: "done must be true or false." });
      return;
    }
    const task = store.setDone(toId(req.params.id), req.body.done);
    if (!task) {
      res.status(404).json({ error: "Task not found." });
      return;
    }
    res.json(task);
  });

  app.delete("/api/tasks/:id", (req, res) => {
    if (!store.remove(toId(req.params.id))) {
      res.status(404).json({ error: "Task not found." });
      return;
    }
    res.status(204).end();
  });

  // After "npm run build", this server also sends the finished website.
  if (webFolder) app.use(express.static(webFolder));

  // Keep technical details in the server log, not in the reply.
  const onError: ErrorRequestHandler = (error, _req, res, _next) => {
    const status = error.status >= 400 && error.status < 500 ? error.status : 500;
    if (status === 500) console.error(error);
    res.status(status).json({ error: status === 500 ? "Something went wrong." : "Bad request." });
  };
  app.use(onError);

  return app;
}
```

Each endpoint works in the same order: check any input, do the work, and return a clear status.

## ![](../assets/icons/logos/nodejs.svg) Starting it

In `server/index.ts`:

```ts
import { join } from "node:path";
import { createApp } from "./app.ts";
import { openTaskStore } from "./db.ts";

const root = join(import.meta.dirname, "..");
const port = Number(process.env.PORT ?? 3000);
const store = openTaskStore(process.env.DATABASE_FILE ?? join(root, "tasks.db"));

createApp(store, join(root, "dist")).listen(port, (error) => {
  if (error) throw error;
  console.log(`Server ready at http://localhost:${port}`);
});
```

With no host name given, the server accepts connections from your **whole network**, not only your computer. Hosting services need this. This app has no sign-in, so do not run it on public Wi-Fi with private data in it.

`PORT` and `DATABASE_FILE` are **environment variables**, which are settings that live outside the code. Hosts use them, and they are where passwords and keys belong. Node.js can read them from a file with `node --env-file=.env` ([source](https://nodejs.org/api/environment_variables.html)). Never commit `.env`.

## Which database?

| | ![](../assets/icons/logos/sqlite.svg) SQLite | ![](../assets/icons/logos/postgresql.svg) PostgreSQL |
|---|---|---|
| Setup | None, it is one file | A separate server or a hosted service |
| Good for | Learning, small apps, one server | Many users, several servers |
| Watch out | The file is lost on hosts that do not keep files | More to set up and look after |

If you choose PostgreSQL, versions 15 to 19 are supported on December 24, 2026 ([source](https://www.postgresql.org/support/versioning/)).

---

Previous: [React ideas you need](05-react.md) · [All pages](README.md) · Next: [Test, fix and protect your app](07-quality.md)
