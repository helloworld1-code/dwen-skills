import type { SQLiteDatabase } from 'expo-sqlite';
import type { Task } from './taskRules';

type Row = { id: number; title: string; done: number };

/** Runs once when the database opens. It is safe to run again. */
export async function setUpDatabase(db: SQLiteDatabase) {
  await db.execAsync(`
    CREATE TABLE IF NOT EXISTS tasks (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      done INTEGER NOT NULL DEFAULT 0 CHECK (done IN (0, 1))
    );
  `);
}

export async function listTasks(db: SQLiteDatabase): Promise<Task[]> {
  const rows = await db.getAllAsync<Row>('SELECT id, title, done FROM tasks ORDER BY id');
  return rows.map((row) => ({ id: row.id, title: row.title, done: row.done === 1 }));
}

// The question marks keep typed text separate from the SQL, so it can never run as a command.
export async function addTask(db: SQLiteDatabase, title: string) {
  await db.runAsync('INSERT INTO tasks (title) VALUES (?)', title);
}

export async function setDone(db: SQLiteDatabase, id: number, done: boolean) {
  await db.runAsync('UPDATE tasks SET done = ? WHERE id = ?', done ? 1 : 0, id);
}

export async function deleteTask(db: SQLiteDatabase, id: number) {
  await db.runAsync('DELETE FROM tasks WHERE id = ?', id);
}
