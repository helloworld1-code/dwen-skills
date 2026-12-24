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
