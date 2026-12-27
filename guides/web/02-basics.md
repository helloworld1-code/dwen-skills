Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first page](03-first-page.md)

# ![Web basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/02-basics.svg)

The languages to learn, and how a page, a server and a database work together.

**On this page:** [Languages to learn, in order](#languages-to-learn-in-order) · [How the web works](#how-the-web-works)

## Languages to learn, in order

| Order | Language | What it is for | Learn enough to |
|---|---|---|---|
| 1 | ![](../assets/icons/logos/html.svg) HTML | The content and its meaning | Write a page with headings, links, images and a form |
| 2 | ![](../assets/icons/logos/css.svg) CSS | How it looks | Lay out a page that works on a phone and a laptop |
| 3 | ![](../assets/icons/logos/javascript.svg) JavaScript | How it behaves | Read a form, change the page, load data |
| 4 | ![](../assets/icons/logos/typescript.svg) TypeScript | JavaScript with types | Describe the shape of your data |
| 5 | SQL | Asking a database for data | Read, add, change and delete rows |

React is not a language. It is a JavaScript library, so learn it after step 3. Skipping to React early is a common reason beginners get stuck, because they cannot tell which part is React and which part is JavaScript.

### ![](../assets/icons/logos/javascript.svg) JavaScript you will use every day ![Run](../assets/icons/circle-check.svg)

```js
const name = "Mia"; // const: the name cannot point to something else
let count = 0; // let: it can
count = count + 1;

const greeting = `Hello, ${name}`; // backticks put values inside text

const double = (n) => n * 2; // arrow function

const prices = [10, 25, 40];
const doubled = prices.map(double); // a new list: [20, 50, 80]
const cheap = prices.filter((p) => p < 30); // keeps some: [10, 25]
const more = [...prices, 60]; // a copy with one added

const task = { id: 1, title: "Study", done: false };
const finished = { ...task, done: true }; // a copy with one change
const { title } = finished; // takes one value out

console.log(greeting, doubled, cheap, more, finished, title);
```

To run it, do the [setup page](01-setup.md) first, because this needs Node.js. Then:

1. Make a folder. In VS Code, choose **File**, then **Open Folder**, and open it.
2. Save the code there as `practice.js`.
3. Choose **View**, then **Terminal**. The terminal is where you type commands, and it opens in your folder.
4. Run `node practice.js`.

`map`, `filter` and `...` matter most. React needs you to make new lists and objects instead of changing old ones, and these are how you do it.

### ![](../assets/icons/logos/typescript.svg) TypeScript in one minute ![Run](../assets/icons/circle-check.svg)

```ts
type Task = { id: number; title: string; done: boolean };

function describe(task: Task): string {
  return `${task.title}: ${task.done ? "done" : "to do"}`;
}

console.log(describe({ id: 1, title: "Study", done: false }));
```

Save it as `practice.ts` in the same folder and run `node practice.ts`. Current Node.js runs simple TypeScript directly by removing the types. It does **not** check them, so real projects also run `tsc`, the TypeScript checker ([source](https://nodejs.org/api/typescript.html)).

## How the web works

```mermaid
sequenceDiagram
    participant B as Browser (React)
    participant S as Server (Express)
    participant D as Database (SQLite)
    B->>S: POST /api/tasks with a title
    S->>S: Is the title valid?
    S->>D: INSERT the task
    D-->>S: The saved row
    S-->>B: 201 Created, the task as JSON
    B->>B: Show the new task
```

- The **browser** (frontend) shows the page. Anyone can read or change the code that runs there.
- The **server** (backend) is a program you control. It checks everything and decides what is allowed.
- The **database** keeps data after the server stops.
- They talk with **HTTP requests**. An address your server answers, such as `/api/tasks`, is an **API endpoint**.

| Method | Meaning | | Status | Meaning |
|---|---|---|---|---|
| `GET` | Read | | `200`, `201`, `204` | Worked, created, worked with nothing to return |
| `POST` | Create | | `400` | The request was wrong |
| `PATCH` | Change part of something | | `404` | Not found |
| `DELETE` | Remove | | `500` | The server failed |

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first page](03-first-page.md)
