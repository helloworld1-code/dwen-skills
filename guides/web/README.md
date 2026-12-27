# <picture><source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/web-title-dark.svg"><img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/web-title.svg" alt="Web development guide"></picture>

Build a web page, then a full web app with a server and a database, then put it online.

**Last checked:** December 24, 2026 · **Level:** beginner to intermediate · **Cost to follow:** free

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real machine. [What was tested](10-tested.md#what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

## Pages

New to web development? Read them in order. Already set up? Start at page 3.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your device and its limits, what to download, and installing it |
| 2 | [Web basics](02-basics.md) | HTML, CSS, JavaScript, TypeScript and SQL, and how the web works |
| 3 | [Project 1: your first page](03-first-page.md) | Build a tip calculator with HTML, CSS and JavaScript |
| 4 | [Project 2: a full web app](04-task-app.md) | Run a full app with React, a server and a database |
| 5 | [React ideas you need](05-react.md) | Components, state, effects and forms, using the task app |
| 6 | [The server and the database](06-server.md) | API endpoints, checking input, and SQLite or PostgreSQL |
| 7 | [Test, fix and protect your app](07-quality.md) | Tests, finding bugs, accessibility, speed and security |
| 8 | [Put it online](08-publish.md) | GitHub, GitHub Pages, Render and other hosts |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## What you can build

| Type | Example | What it needs |
|---|---|---|
| Static site | Portfolio, landing page, documentation | HTML, CSS, a little JavaScript |
| Interactive app | Calculator, dashboard, editor | The above, plus React |
| Full-stack app | Task list, shop, booking system | The above, plus a server and a database |

The web is a good first platform. You only need a browser and a text editor to start, most 64-bit Windows, macOS and Linux computers work, and there is no app store to wait for.

## What you will make

### A tip calculator

Made with only HTML, CSS and JavaScript. [Build it](03-first-page.md).

| Laptop size | Phone size |
|---|---|
| <img src="../assets/screens/tip-calculator-laptop.png" alt="Tip calculator showing a bill of 850, a 10 percent tip of 85.00 and a total of 935.00, laptop size" width="520"> | <img src="../assets/screens/tip-calculator-phone.png" alt="Tip calculator showing a bill of 850, a 10 percent tip of 85.00 and a total of 935.00, phone size" width="225"> |

### A task list

Made with React, a Node.js server and a SQLite database. [Run it](04-task-app.md).

| Laptop size | Phone size |
|---|---|
| <img src="../assets/screens/task-app-laptop.png" alt="Task list with two finished tasks, two open tasks and the text 2 left to do, laptop size" width="520"> | <img src="../assets/screens/task-app-phone.png" alt="Task list with two finished tasks, two open tasks and the text 2 left to do, phone size" width="225"> |

The finished code for both is in [`examples/`](examples/).
