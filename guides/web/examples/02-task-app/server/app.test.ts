import assert from "node:assert/strict";
import { mkdtempSync, rmSync } from "node:fs";
import type { Server } from "node:http";
import type { AddressInfo } from "node:net";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { after, before, test } from "node:test";
import { createApp } from "./app.ts";
import { openTaskStore, type Task } from "./db.ts";

const store = openTaskStore(":memory:"); // a temporary database just for tests
let server: Server;
let base: string;

before(async () => {
  await new Promise<void>((ready) => {
    server = createApp(store).listen(0, "127.0.0.1", () => ready());
  });
  base = `http://127.0.0.1:${(server.address() as AddressInfo).port}/api/tasks`;
});

after(() => {
  server.close();
  store.close();
});

const send = (method: string, url: string, body: unknown) =>
  fetch(url, {
    method,
    headers: { "Content-Type": "application/json" },
    body: typeof body === "string" ? body : JSON.stringify(body),
  });

test("adds, completes and deletes a task", async () => {
  const created = await send("POST", base, { title: "  Buy milk  " });
  assert.equal(created.status, 201);
  const task = await created.json();
  assert.deepEqual(task, { id: 1, title: "Buy milk", done: false });

  const updated = await send("PATCH", `${base}/1`, { done: true });
  assert.equal(((await updated.json()) as Task).done, true);

  assert.equal((await fetch(`${base}/1`, { method: "DELETE" })).status, 204);
  assert.deepEqual(await (await fetch(base)).json(), []);
});

test("rejects bad input", async () => {
  assert.equal((await send("POST", base, { title: "   " })).status, 400);
  assert.equal((await send("POST", base, { title: "x".repeat(201) })).status, 400);
  assert.equal((await send("POST", base, {})).status, 400);
  assert.equal((await send("POST", base, "{not json")).status, 400);
  assert.equal((await send("PATCH", `${base}/1`, { done: "yes" })).status, 400);
});

test("returns 404 for a task that does not exist", async () => {
  assert.equal((await send("PATCH", `${base}/999`, { done: true })).status, 404);
  const { id: real } = store.add("Must survive");
  for (const id of ["abc", `0x${real.toString(16)}`, `${real}.0`, `-${real}`]) {
    assert.equal((await fetch(`${base}/${id}`, { method: "DELETE" })).status, 404);
  }
  assert.ok(store.remove(real));
});

test("stores SQL-looking text as plain text", async () => {
  const title = "'); DROP TABLE tasks; --";
  await send("POST", base, { title });
  const tasks = (await (await fetch(base)).json()) as Task[];
  assert.equal(tasks.at(-1)?.title, title);
});

test("sends security headers", async () => {
  const res = await fetch(base);
  assert.ok(res.headers.get("content-security-policy"));
  assert.equal(res.headers.get("x-content-type-options"), "nosniff");
  assert.equal(res.headers.get("x-powered-by"), null);
  // Safari shows a blank page on http://localhost if this rule is on.
  assert.ok(!res.headers.get("content-security-policy")?.includes("upgrade-insecure-requests"));
});

test("keeps tasks after a restart", () => {
  const folder = mkdtempSync(join(tmpdir(), "task-app-"));
  const file = join(folder, "test.db");
  const first = openTaskStore(file);
  first.add("Still here");
  first.close();

  const second = openTaskStore(file);
  assert.equal(second.list()[0]?.title, "Still here");
  second.close();
  rmSync(folder, { recursive: true });
});
