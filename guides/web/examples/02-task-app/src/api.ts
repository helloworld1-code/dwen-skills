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
