/** One task, as the screen uses it. */
export type Task = { id: number; title: string; done: boolean };

export const MAX_TITLE = 120;

/** Returns the cleaned title, or an error message the screen can show. */
export function checkTitle(text: string): { title: string } | { error: string } {
  const title = text.trim();
  if (title === '') return { error: 'Write a task first.' };
  if (title.length > MAX_TITLE) return { error: `Use ${MAX_TITLE} characters or fewer.` };
  return { title };
}

export function leftToDo(tasks: Task[]): string {
  return `${tasks.filter((task) => !task.done).length} left to do`;
}
