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
