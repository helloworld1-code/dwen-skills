Previous: [Project 1: your first page](03-first-page.md) · [All pages](README.md) · Next: [React ideas you need](05-react.md)

# ![](../assets/icons/logos/react.svg) ![](../assets/icons/logos/nodejs.svg) ![](../assets/icons/logos/sqlite.svg) Project 2: a full web app

A task list that saves to a database. Run the finished version first, then read how it works. ![Run](../assets/icons/circle-check.svg)

| Laptop size | Phone size |
|---|---|
| <img src="../assets/screens/task-app-laptop.png" alt="Task list with two finished tasks, two open tasks and the text 2 left to do, laptop size" width="520"> | <img src="../assets/screens/task-app-phone.png" alt="Task list with two finished tasks, two open tasks and the text 2 left to do, phone size" width="225"> |

## Run it

You need VS Code and Node.js 26, or 24.15 or newer in the 24 line. If you do not have them, do [Set up your computer](01-setup.md) first.

1. On the main page of this repository, choose **Code**, then **Download ZIP**, and unzip it. On Windows, right-click the file and choose **Extract All**.
2. In VS Code, choose **File**, then **Open Folder**, and open `guides/web/examples/02-task-app`. You should see `package.json` in the list.
3. Choose **View**, then **Terminal**, and run:

```bash
npm install
```

npm may warn that `fsevents` has an install script it did not run. The app worked with that warning here, so you can leave it.

Now start the server:

```bash
npm run dev:api
```

It prints `Server ready at http://localhost:3000` and keeps running, so leave it open. Do not visit that address yet. It shows `Cannot GET /` until you build the page.

Open a **second** terminal in the same folder and start the web page:

```bash
npm run dev:web
```

Open the **Local** address it prints, normally `http://localhost:5173`. Add a task, refresh the page, and it is still there. Press `Ctrl+C` in each terminal to stop.

## What each file does

```text
02-task-app/
├── index.html            the page React fills in
├── package.json          packages and commands
├── package-lock.json     exact versions, so every install matches
├── vite.config.ts        build, proxy and test settings
├── tsconfig*.json        TypeScript settings (browser and server)
├── .oxlintrc.json        linter settings
├── .gitignore            files Git should not save
├── public/               files copied as they are, such as the icon
├── src/                  runs in the browser
│   ├── main.tsx          starts React
│   ├── App.tsx           the main screen
│   ├── TaskItem.tsx      one row
│   ├── api.ts            talks to the server
│   ├── index.css
│   └── App.test.tsx
└── server/               runs on the server
    ├── index.ts          starts the server
    ├── app.ts            API endpoints and checks
    ├── db.ts             database
    └── app.test.ts
```

## The commands

| Command | What it does |
|---|---|
| `npm run dev:api` | Starts the server and restarts it when you save |
| `npm run dev:web` | Starts the page and updates it when you save |
| `npm run typecheck` | Checks types |
| `npm run lint` | Looks for likely mistakes |
| `npm test` | Runs all tests |
| `npm run build` | Makes the finished website in `dist/` |
| `npm start` | Runs the server, which also serves `dist/` at `http://localhost:3000` |

## Why two terminals?

While you work, Vite serves the page on port 5173 and your server runs on port 3000. `vite.config.ts` passes `/api` requests from one to the other:

```ts
import react from "@vitejs/plugin-react";
import { defineConfig } from "vitest/config";

export default defineConfig({
  plugins: [react()],
  server: {
    // While developing, send /api requests to the Node server.
    proxy: { "/api": "http://localhost:3000" },
  },
  test: {
    environment: "jsdom",
    include: ["src/**/*.test.tsx"],
  },
});
```

When published, there is only one server, so nothing in your page code has to change.

## ![](../assets/icons/logos/vite.svg) Starting your own from zero

The example began from Vite's official React and TypeScript template: ![Run](../assets/icons/circle-check.svg)

```bash
npm create vite@latest my-app -- --template react-ts
```

It asks a few questions, such as which linter to use. Press Enter to accept each suggestion. If it does not start the app for you, run:

```bash
cd my-app
npm install
npm run dev
```

`npx create-react-app` appears in many old tutorials. The React team deprecated it in February 2025 ([source](https://react.dev/blog/2025/02/14/sunsetting-create-react-app)). Use Vite to learn, or a framework such as Next.js for a larger site.

---

Previous: [Project 1: your first page](03-first-page.md) · [All pages](README.md) · Next: [React ideas you need](05-react.md)
