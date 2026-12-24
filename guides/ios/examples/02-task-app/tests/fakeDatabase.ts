import { DatabaseSync } from 'node:sqlite';
import type { SQLiteDatabase } from 'expo-sqlite';

/** A real SQLite database in memory, with the few methods this app calls. */
export function fakeDatabase() {
  const db = new DatabaseSync(':memory:');
  return {
    execAsync: async (sql: string) => db.exec(sql),
    getAllAsync: async (sql: string) => db.prepare(sql).all(),
    runAsync: async (sql: string, ...values: (string | number)[]) => db.prepare(sql).run(...values),
  } as unknown as SQLiteDatabase;
}
