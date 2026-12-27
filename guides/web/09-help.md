Previous: [Put it online](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/09-help.svg)

Fixes for common errors, and what to learn after this guide.

**On this page:** [Common errors](#common-errors) · [What to learn next](#what-to-learn-next)

## Common errors

| You see | Why | Fix |
|---|---|---|
| `command not found: node`, or on Windows `'node' is not recognized` | Node.js is not installed, or the terminal is old | Reopen the terminal, then reinstall Node.js |
| `EADDRINUSE` | Another program uses that port, often your own server in another terminal | Stop it with `Ctrl+C`. Or set `PORT` to another number, and change `3000` to match in `vite.config.ts` |
| Running scripts is disabled (PowerShell) | PowerShell blocks script files | Type `npm.cmd` instead of `npm`, or use Command Prompt |
| `Cannot find module` or `Cannot find package` | Packages are missing, or a path is wrong | Run `npm install`, then check the import path |
| "Could not load your tasks" in the app | The page is running but the server is not | Start `npm run dev:api` in a second terminal |
| `Unexpected token '<'`, or in Firefox `JSON.parse: unexpected character` | The server sent an HTML page, not JSON | Look at the request in the Network tab. The address is probably wrong |
| `blocked by CORS policy` | The page called a server on another address | Use the proxy while developing, and one address when published |
| The screen does not update | You changed state directly | Use the setter with a new list or object |
| `Too many re-renders` | You called a function instead of passing it | `onClick={save}`, not `onClick={save()}` |
| `Each child in a list should have a unique "key"` | List rows have no key | Add `key={task.id}` |
| A TypeScript error, but the app still runs | Node.js and Vite remove types without checking them | Run `npm run typecheck` |
| `EBADENGINE` warning | Your Node.js version is too old or not supported | Install the current LTS |
| `localhost:3000` shows `Cannot GET /` | There is no `dist/` folder yet | While developing, use the address from `npm run dev:web`. For `npm start`, run `npm run build` first |
| A blank page in Safari only, on `http://localhost` | A security header tells Safari to use `https` | Turn that rule off, as `server/app.ts` does |

## What to learn next

In this order:

1. **Rebuild the task app without looking.** This teaches more than another tutorial.
2. **Add a feature on your own**, such as editing a title or a due date. Change the database, server, screen and tests.
3. **Sign-in and permissions**, so each person has their own list.
4. **PostgreSQL**, and how to change a database safely with migrations.
5. **A framework.** [Next.js](https://nextjs.org/docs) combines the page and the server, and helps when search engines or first-load speed matter.
6. **Automatic checks** with GitHub Actions on every push.

### Older advice to avoid

| If a tutorial says | Do this now |
|---|---|
| `npx create-react-app` | `npm create vite@latest` or a framework |
| React class components | Function components with hooks |
| `var` | `const`, or `let` if it changes |
| `ReactDOM.render(...)` | `createRoot(...).render(...)`. React 19 removed the old one |
| Install `body-parser` | `express.json()`, which is built in |
| Layout with `float` | Flexbox or Grid |

---

Previous: [Put it online](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
