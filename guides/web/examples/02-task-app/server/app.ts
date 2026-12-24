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
