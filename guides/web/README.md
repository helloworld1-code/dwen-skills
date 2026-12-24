# ![Web development guide](../assets/web-title.svg)

Build a web page, then a full web app with a server and a database, then put it online.

**Last checked:** December 24, 2026 · **Level:** beginner to intermediate · **Cost to follow:** free

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real machine. [Section 18](#18-what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

## Contents

1. [What you can build](#1-what-you-can-build)
2. [What you need, and your device](#2-what-you-need)
3. [What to download](#3-what-to-download)
4. [Languages to learn, in order](#4-languages-to-learn-in-order)
5. [How the web works](#5-how-the-web-works)
6. [Set up your computer](#6-set-up-your-computer)
7. [Project 1: your first page](#7-project-1-your-first-page)
8. [Project 2: a full web app](#8-project-2-a-full-web-app)
9. [React ideas you need](#9-react-ideas-you-need)
10. [The server and the database](#10-the-server-and-the-database)
11. [Testing](#11-testing)
12. [Finding and fixing bugs](#12-finding-and-fixing-bugs)
13. [Accessibility and speed](#13-accessibility-and-speed)
14. [Security](#14-security)
15. [Put it online](#15-put-it-online)
16. [Common errors](#16-common-errors)
17. [What to learn next](#17-what-to-learn-next)
18. [What was tested](#18-what-was-tested)
19. [Official sources](#19-official-sources)

## 1. What you can build

| Type | Example | What it needs |
|---|---|---|
| Static site | Portfolio, landing page, documentation | HTML, CSS, a little JavaScript |
| Interactive app | Calculator, dashboard, editor | The above, plus React |
| Full-stack app | Task list, shop, booking system | The above, plus a server and a database |

The web is a good first platform. You only need a browser and a text editor to start, most 64-bit Windows, macOS and Linux computers work, and there is no app store to wait for.

This guide builds two projects:

1. **A tip calculator** with only HTML, CSS and JavaScript.
2. **A task list** with React, a Node.js server and a SQLite database.

The finished code for both is in [`examples/`](examples/).

## 2. What you need

| Item | Minimum | Notes |
|---|---|---|
| Computer | Windows, macOS or Linux | An older laptop is fine for both projects |
| Operating system | One that still gets security updates | The exact versions depend on your computer. See [Pick your device](#pick-your-device) |
| Memory | 1 GB for VS Code itself | That is VS Code's own figure. A browser and dev tools need more, so 8 GB is a comfortable amount (my suggestion, not an official figure) |
| Storage | A few GB free | VS Code takes under 500 MB. Each project also downloads its own packages |
| Browser | Chrome, Edge, Firefox or Safari | Test in more than one before you publish |
| Internet | Needed to install packages | The projects run offline after that |

<a id="pick-your-device"></a>

### Pick your device

Both projects were run on an Intel Mac and on Linux. The other rows come from the tools' official support pages and were not run. What changes between devices is which versions you can install and which optional tools work. Open yours:

| Your device | Should run both projects | Docker Desktop (optional) | Main limit |
|---|---|---|---|
| ![](../assets/icons/logos/apple.svg) Mac with Apple silicon | Yes | Yes | Few, if macOS is current |
| ![](../assets/icons/logos/apple.svg) Mac with Intel | Yes, on macOS 13.5 or newer | Yes, on macOS 15 or newer | New tools are dropping Intel Macs |
| ![](../assets/icons/logos/windows.svg) Windows PC, Intel or AMD | Yes | Yes, with 8 GB of memory | Some commands differ from macOS and Linux |
| ![](../assets/icons/logos/windows.svg) Windows PC, Arm | Yes | Early access only | Some tools have no Arm version yet |
| ![](../assets/icons/logos/linux.svg) Linux PC | Yes | Yes | You look after more of the setup yourself |
| Chromebook | Yes, with Linux turned on | Not covered here | School and work devices may block Linux |
| Tablet or phone | Only through a cloud computer | No | Needs internet and has a monthly free limit |

**Not sure which one you have?**

- **Mac:** open the Apple menu, then **About This Mac**. It says **Chip** (for example Apple M2) on Apple silicon, or **Processor** (for example Intel Core i5) on Intel. The model year and macOS version are there too.
- **Windows:** open **Settings**, **System**, **About**, and read **System type**. It says x64-based or ARM-based.
- **Linux:** run `uname -m`. `x86_64` means Intel or AMD, and `aarch64` means Arm.

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**You can use everything in this guide.** Every Mac with Apple silicon can run macOS 27, the current version ([Apple](https://www.apple.com/os/macos/)).

- **Download:** the **Apple silicon** or **arm64** version when a page offers a choice. For Node.js, the normal macOS installer works.
- **Avoid Intel versions of tools.** They need Rosetta, which Apple is ending for almost all apps starting with macOS 28 ([Apple](https://support.apple.com/en-us/102527)).
- **Watch for:** servers often use Intel or AMD chips. If you build a Docker image for one, you may need to add `--platform linux/amd64`.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**Both projects run well, but the time left is short.** macOS 26 is the last version for any Intel Mac. The newest macOS your Mac can officially use depends on its year, and that decides which tools you get:

| Intel Mac | Newest official macOS | What it means |
|---|---|---|
| MacBook Pro 16-inch (2019), MacBook Pro 13-inch with four ports (2020), iMac 27-inch (2020), Mac Pro (2019) | 26 | All tools here work |
| MacBook Pro 2018 to 2020 (other models), MacBook Air 2020, iMac 2019, iMac Pro 2017, Mac mini 2018 | 15 | All tools here work today |
| MacBook Air 2018 and 2019 | 14 | See the limits below |
| MacBook Pro 2017, MacBook 2017, iMac 2017 | 13 | See the limits below |

Sources: Apple's lists for macOS [26](https://support.apple.com/en-us/122867), [15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113) and [13](https://support.apple.com/en-us/102861).

**What each tool needs**

| Tool | On an Intel Mac |
|---|---|
| Node.js 26 | macOS 13.5 or newer. Node.js plans Intel Mac support until early 2028 ([source](https://github.com/nodejs/node/blob/v26.15.1/BUILDING.md)) |
| VS Code | The current version needs macOS 15. On 13 and 14, version 1.150 is the last one and gets no more fixes ([source](https://code.visualstudio.com/docs/supporting/faq)) |
| Docker Desktop | macOS 15 or newer today, because it supports the current macOS and the two before it ([source](https://docs.docker.com/desktop/setup/install/mac-install/)) |
| Playwright | macOS 14 or newer ([source](https://playwright.dev/docs/intro)) |
| Homebrew | Avoid it for a new setup. It no longer builds packages for Intel Macs and plans to stop working on them in or after September 2027 ([source](https://docs.brew.sh/Support-Tiers)) |

**What to do**

- **Download:** the **Intel** or **x64** version when a page offers a choice.
- **Use the installers from section 3** instead of Homebrew.
- **On macOS 13 or 14:** both projects should still run, but these versions of VS Code no longer get fixes, and macOS 13 is no longer in Apple's [security updates](https://support.apple.com/en-us/100100). You can edit in the browser at [vscode.dev](https://vscode.dev/) and run commands in the Terminal app.
- **If it feels slow:** close other apps, keep one project open at a time, and skip Docker, which needs at least 4 GB of memory for itself and your system.

**About unofficial upgrades.** Tools such as OpenCore Legacy Patcher can put a newer macOS on an older Mac. Apple does not support this, and an update can break it. This guide was tested on such a Mac and everything worked, but that is one computer, not a promise. Back up first if you choose to do it.

**If your Mac can no longer be updated,** installing Linux on it, or using a cloud computer, keeps it useful for web development.

</details>

<details>
<summary><strong>Windows PC</strong></summary>

**Everything in this guide should work** on 64-bit Windows. This part comes from official pages and was not run on Windows.

- **Windows 11 is the safe choice.** Windows 10 support ended on October 14, 2025. Microsoft's extra security updates for home users run until October 12, 2027, and you have to join that programme ([Microsoft](https://support.microsoft.com/en-us/windows/windows-10-support-has-ended-on-october-14-2025-2ca8b313-1946-43d3-b55c-2b95b107f281)).
- **32-bit Windows does not work.** Neither Node.js 26 nor current VS Code supports it.
- **Intel or AMD:** choose **x64**. **Arm** (such as Snapdragon): choose **ARM64**. Node.js supports both, and tests x64 more fully.
- **Docker Desktop** needs 8 GB of memory and virtualization turned on. The Arm version is still early access ([source](https://docs.docker.com/desktop/setup/install/windows-install/)).
- **In PowerShell,** use `npm.cmd` if `npm` is blocked.

</details>

<details>
<summary><strong>Linux PC</strong></summary>

**Everything in this guide works.** The task app was tested on Debian with Node.js 24 and 26. It is also a good way to give an old computer a new life.

- **System:** Ubuntu 20.04, Debian 10 or newer is enough for Node.js 26, but use a version that still gets updates.
- **Chip:** 64-bit Intel, AMD or Arm. 32-bit Arm, such as an older Raspberry Pi system, is only experimental in Node.js and no longer supported by VS Code.
- **Safari is not available,** so test your site in Safari on someone's iPhone or Mac before you publish.

</details>

<details>
<summary><strong>Chromebook</strong></summary>

**It should work after you turn on Linux** in the ChromeOS settings. This was not run on a Chromebook.

- School and work Chromebooks may block Linux. Ask the administrator.
- Then follow the Linux steps. VS Code and Node.js install inside the Linux part.
- Android emulators and graphics acceleration are not supported in it yet. Web development does not need them ([Google](https://support.google.com/chromebook/answer/9145439)).

</details>

<details>
<summary><strong>Tablet or phone</strong></summary>

**You can write and preview code, but not run Node.js on the device itself.** This was not tried on a tablet or phone.

- **Project 1:** edit the files at [vscode.dev](https://vscode.dev/). It has no terminal, so it cannot run Project 2.
- **Project 2:** use [GitHub Codespaces](https://docs.github.com/en/codespaces/overview), a computer in the cloud that you open in the browser.
- **Free limit:** a personal GitHub account gets 120 hours and 15 GB of storage each month. The smallest machine uses 2 of those hours for each hour it runs, so that is about 60 real hours ([source](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)). Stop it when you finish.
- Add a keyboard if you can. A small screen is hard work.

</details>

### Accounts

**Only when you publish:** a free [GitHub](https://github.com/) account to store code, and an account with a host. Your own domain name is optional and costs money every year.

## 3. What to download

### Required

| Tool | What it does | Get it | Check it |
|---|---|---|---|
| A modern browser | Shows and inspects your pages | You already have one | Open it |
| ![](../assets/icons/logos/vscode.svg) Visual Studio Code | Code editor, free for private and commercial use | [code.visualstudio.com](https://code.visualstudio.com/) | Open it |
| ![](../assets/icons/logos/nodejs.svg) Node.js 26 (LTS) | Runs JavaScript outside the browser. Includes `npm`, which installs packages | [nodejs.org/en/download](https://nodejs.org/en/download) | `node --version` |
| ![](../assets/icons/logos/git.svg) Git | Saves the history of your code | [git-scm.com/install](https://git-scm.com/install/) | `git --version` |

**Which Node.js?** Choose one marked **LTS** (long-term support). Node.js says real applications should only use LTS releases. On the date above that means 26, 24 or 22. Your computer decides which file to download, so check [Pick your device](#pick-your-device) first. Project 2 needs 24.15 or newer in the 24 line, or any 26.

### Installed for you, inside each project

You do not download these by hand. `npm install` reads `package.json` and puts them in a `node_modules` folder.

| Package | Version tested | What it does | Used by visitors? |
|---|---|---|---|
| ![](../assets/icons/logos/react.svg) `react`, `react-dom` | 19.3.1 | Builds the screen from components | Yes |
| ![](../assets/icons/logos/express.svg) `express` | 5.3.0 | Receives web requests on the server | Server only |
| `helmet` | 9.0.0 | Adds security headers | Server only |
| ![](../assets/icons/logos/vite.svg) `vite` | 8.4.6 | Development server and build tool | No |
| `@vitejs/plugin-react` | 6.4.0 | Lets Vite understand React files | No |
| ![](../assets/icons/logos/typescript.svg) `typescript` | 7.1.2 | Finds type mistakes before you run the code | No |
| ![](../assets/icons/logos/vitest.svg) `vitest`, `jsdom` | 5.1.2, 31.3.0 | Run screen tests without a real browser | No |
| ![](../assets/icons/logos/testinglibrary.svg) `@testing-library/react` | 16.3.3 | Tests the screen the way a person uses it | No |
| `oxlint` | 1.99.0 | Warns about likely mistakes | No |

There is no database to install. SQLite is built into Node.js as `node:sqlite`. Node.js marks it as a **release candidate**, so it is close to final but not yet called stable ([source](https://nodejs.org/api/sqlite.html)).

### Optional

| Tool | When you want it |
|---|---|
| ![](../assets/icons/logos/tailwindcss.svg) [Tailwind CSS](https://tailwindcss.com/docs/installation/using-vite) | You prefer writing styles as class names |
| ![](../assets/icons/logos/playwright.svg) [Playwright](https://playwright.dev/docs/intro) | You want tests that click through your site in real browsers |
| ![](../assets/icons/logos/postgresql.svg) [PostgreSQL](https://www.postgresql.org/download/) | Your app outgrows SQLite, or your host does not keep files |
| ![](../assets/icons/logos/docker.svg) [Docker Desktop](https://docs.docker.com/get-started/get-docker/) | You want to run the app on Linux exactly as a server would |

## 4. Languages to learn, in order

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

To run it, do [section 6](#6-set-up-your-computer) first, because this needs Node.js. Then:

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

## 5. How the web works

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

## 6. Set up your computer

### ![](../assets/icons/logos/apple.svg) macOS

1. Install VS Code from [code.visualstudio.com](https://code.visualstudio.com/). ![From docs, not run](../assets/icons/book-open.svg)
2. Install the Node.js 26 LTS package from [nodejs.org](https://nodejs.org/en/download). ![From docs, not run](../assets/icons/book-open.svg)
3. Install Git: open the **Terminal** app and run the command below. A window opens. Choose **Install** and wait for it to finish. ![From docs, not run](../assets/icons/book-open.svg)

```bash
xcode-select --install
```

### ![](../assets/icons/logos/windows.svg) Windows ![From docs, not run](../assets/icons/book-open.svg)

1. Install VS Code and Node.js 26 LTS from the same links. Microsoft suggests installing Node.js directly on Windows if you are new, and using WSL (Linux inside Windows) if you prefer Bash or will publish to Linux ([source](https://learn.microsoft.com/en-us/windows/dev-environment/javascript/nodejs-on-windows)).
2. Install Git from [git-scm.com](https://git-scm.com/install/windows), or run the command below in PowerShell. The Git for Windows project does not maintain that package, so its version may differ:

```powershell
winget install --id Git.Git -e --source winget
```

### ![](../assets/icons/logos/linux.svg) Linux ![From docs, not run](../assets/icons/book-open.svg)

Follow [nodejs.org/en/download](https://nodejs.org/en/download) for Node.js, since your system's own package may be old. Install Git with your package manager, for example `sudo apt install git` on Ubuntu.

### Check everything ![Run](../assets/icons/circle-check.svg)

Close and reopen the terminal, then run:

```bash
node --version
npm --version
git --version
```

Each should print a version number. `node` should say `v26` or `v24`.

**On Windows**, PowerShell may say that running scripts is disabled. Type `npm.cmd` instead of `npm`, for example `npm.cmd install`, or use Command Prompt. You do not need to change any security setting. ![From docs, not run](../assets/icons/book-open.svg)

### ![](../assets/icons/logos/git.svg) Tell Git who you are

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

This name and email are stored in every commit, and **anyone can read them if the repository is public**. GitHub can give you a private `noreply` address to use instead ([how](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/setting-your-commit-email-address)).

<a id="7-project-1-your-first-page"></a>

## ![](../assets/icons/logos/html.svg) ![](../assets/icons/logos/css.svg) ![](../assets/icons/logos/javascript.svg) 7. Project 1: your first page

You will build a tip calculator. No installs are needed. ![Run](../assets/icons/circle-check.svg)

Make a folder named `first-page` and open it in VS Code with **File**, then **Open Folder**. Use **File**, then **New File** to create the three files below with exactly these names.

On Windows, turn on **View**, **Show**, **File name extensions** in File Explorer, so you can see if a file was saved as `index.html.txt` by mistake.

### ![](../assets/icons/logos/html.svg) `index.html`: the content

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Tip calculator</title>
    <meta name="description" content="Work out a tip and the total bill." />
    <link rel="stylesheet" href="styles.css" />
    <script src="script.js" defer></script>
  </head>
  <body>
    <main>
      <h1>Tip calculator</h1>

      <form id="tip-form">
        <label for="bill">Bill amount</label>
        <input id="bill" name="bill" type="number" min="0" step="0.01" required />

        <label for="percent">Tip percent</label>
        <input id="percent" name="percent" type="number" min="0" max="100" value="10" required />

        <button type="submit">Calculate</button>
      </form>

      <p id="result" role="status"></p>
    </main>
  </body>
</html>
```

- `lang="en"` tells screen readers and translators which language the page uses.
- The `viewport` line makes the page fit a phone screen.
- Each `<label for="bill">` matches an `id="bill"`. Tapping the label then selects the box, and screen readers read it aloud.
- `defer` runs the script after the page has been read.
- `role="status"` makes screen readers announce the answer when it appears.

### ![](../assets/icons/logos/css.svg) `styles.css`: the look

```css
:root {
  color-scheme: light dark;
  --accent: #1d4ed8;
}

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, sans-serif;
  line-height: 1.5;
}

main {
  max-width: 28rem;
  margin: 0 auto;
  padding: 2rem 1rem;
}

form {
  display: grid;
  gap: 0.5rem;
}

input,
button {
  font: inherit;
  padding: 0.75rem;
  border-radius: 0.5rem;
  border: 1px solid #767676;
}

button {
  margin-top: 0.5rem;
  border-color: var(--accent);
  background: var(--accent);
  color: white;
  cursor: pointer;
}

:focus-visible {
  outline: 3px solid CanvasText;
  outline-offset: 2px;
}

/* On wider screens, put each label beside its input. */
@media (min-width: 40rem) {
  form {
    grid-template-columns: 8rem 1fr;
    align-items: center;
  }

  button {
    grid-column: 2;
  }
}
```

- **Start with the phone.** The main rules are for small screens, and `@media (min-width: 40rem)` adds the wider layout.
- `color-scheme: light dark` lets the browser use dark colours when the visitor's device does.
- `display: grid` with `gap` spaces things out without margins on every item.
- `:focus-visible` shows keyboard users where they are. Never remove it without a replacement.

### ![](../assets/icons/logos/javascript.svg) `script.js`: the behaviour

```js
const form = document.querySelector("#tip-form");
const result = document.querySelector("#result");

function calculateTip(bill, percent) {
  const tip = bill * (percent / 100);
  return { tip, total: bill + tip };
}

form.addEventListener("submit", (event) => {
  // Stop the browser from reloading the page.
  event.preventDefault();

  const data = new FormData(form);
  // Form values are always text, so turn them into numbers.
  const { tip, total } = calculateTip(
    Number(data.get("bill")),
    Number(data.get("percent")),
  );

  // textContent shows plain text, so typed HTML can never run.
  result.textContent = `Tip: ${tip.toFixed(2)}. Total: ${total.toFixed(2)}.`;
});
```

Double-click `index.html` to open it. Enter a bill of `50` with a tip of `10` and you should see **Tip: 5.00. Total: 55.00.**

**Try it yourself**

1. Add a box for the number of people and show the amount each person pays.
2. Change `--accent` and check the button text is still easy to read.
3. Press only Tab and Enter to use the page. Can you always see where you are?

<a id="8-project-2-a-full-web-app"></a>

## ![](../assets/icons/logos/react.svg) ![](../assets/icons/logos/nodejs.svg) ![](../assets/icons/logos/sqlite.svg) 8. Project 2: a full web app

A task list that saves to a database. Run the finished version first, then read how it works. ![Run](../assets/icons/circle-check.svg)

### Run it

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

### What each file does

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

### The commands

| Command | What it does |
|---|---|
| `npm run dev:api` | Starts the server and restarts it when you save |
| `npm run dev:web` | Starts the page and updates it when you save |
| `npm run typecheck` | Checks types |
| `npm run lint` | Looks for likely mistakes |
| `npm test` | Runs all tests |
| `npm run build` | Makes the finished website in `dist/` |
| `npm start` | Runs the server, which also serves `dist/` at `http://localhost:3000` |

### Why two terminals?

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

### ![](../assets/icons/logos/vite.svg) Starting your own from zero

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

<a id="9-react-ideas-you-need"></a>

## ![](../assets/icons/logos/react.svg) 9. React ideas you need

**Component.** A function that returns what should appear on screen. Its name starts with a capital letter.

**Props.** Values passed into a component. They are read-only. This row receives a task and two functions to call:

```tsx
import type { Task } from "./api.ts";

type TaskItemProps = {
  task: Task;
  onToggle: (task: Task) => void;
  onDelete: (task: Task) => void;
};

export function TaskItem({ task, onToggle, onDelete }: TaskItemProps) {
  return (
    <li>
      <label>
        <input type="checkbox" checked={task.done} onChange={() => onToggle(task)} />
        <span className={task.done ? "done" : undefined}>{task.title}</span>
      </label>
      <button type="button" aria-label={`Delete ${task.title}`} onClick={() => onDelete(task)}>
        Delete
      </button>
    </li>
  );
}
```

The row never changes the task itself. It calls `onToggle` or `onDelete`, and the parent does the work. Data goes down, events go up.

**State.** Values a component remembers. Changing state with its setter makes React draw the screen again.

```tsx
const [tasks, setTasks] = useState<Task[]>([]);
const [title, setTitle] = useState("");
const [page, setPage] = useState<"loading" | "failed" | "ready">("loading");
const [saving, setSaving] = useState(false);
const [error, setError] = useState("");
```

**Updating a list.** Make a new list each time. If you change the old one with `push`, React may not notice.

| To | Write |
|---|---|
| Add | `setTasks((old) => [...old, task])` |
| Change one | `setTasks((old) => old.map((t) => (t.id === saved.id ? saved : t)))` |
| Remove one | `setTasks((old) => old.filter((t) => t.id !== task.id))` |

**Effects.** `useEffect` connects your component to something outside React. Here it loads the tasks when the page opens:

```tsx
function load() {
  listTasks()
    .then((saved) => {
      setTasks(saved);
      setPage("ready");
    })
    .catch(() => setPage("failed"));
}

// Load the saved tasks once, when the page opens.
useEffect(load, []);
```

The empty `[]` means "only when the component first appears". In development, `StrictMode` runs it twice on purpose to help you find bugs. For bigger apps, use a data-loading library or a framework instead of writing this by hand.

**Every screen that loads data has four states.** Design all of them: loading, empty, error and loaded. This is the whole component:

```tsx
import { type SubmitEvent, useEffect, useRef, useState } from "react";
import { addTask, deleteTask, listTasks, setTaskDone, type Task } from "./api.ts";
import { TaskItem } from "./TaskItem.tsx";

export default function App() {
  const [tasks, setTasks] = useState<Task[]>([]);
  const [title, setTitle] = useState("");
  const [page, setPage] = useState<"loading" | "failed" | "ready">("loading");
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const heading = useRef<HTMLHeadingElement>(null);

  function load() {
    listTasks()
      .then((saved) => {
        setTasks(saved);
        setPage("ready");
      })
      .catch(() => setPage("failed"));
  }

  // Load the saved tasks once, when the page opens.
  useEffect(load, []);

  // Make one change at a time, and show one friendly message if it fails.
  async function run(change: () => Promise<void>) {
    if (saving) return;
    setSaving(true);
    setError("");
    try {
      await change();
    } catch {
      setError("That did not work. Please try again.");
    } finally {
      setSaving(false);
    }
  }

  function handleAdd(event: SubmitEvent<HTMLFormElement>) {
    event.preventDefault();
    const clean = title.trim();
    if (clean === "") return;
    void run(async () => {
      const task = await addTask(clean);
      setTasks((old) => [...old, task]); // make a new array, never push
      // Empty the box, unless something new was typed while saving.
      setTitle((now) => (now.trim() === clean ? "" : now));
    });
  }

  const handleToggle = (task: Task) =>
    run(async () => {
      const saved = await setTaskDone(task.id, !task.done);
      setTasks((old) => old.map((t) => (t.id === saved.id ? saved : t)));
    });

  const handleDelete = (task: Task) =>
    run(async () => {
      await deleteTask(task.id);
      setTasks((old) => old.filter((t) => t.id !== task.id));
      heading.current?.focus(); // the deleted button had the keyboard focus
    });

  if (page === "loading") return <main>Loading…</main>;

  if (page === "failed") {
    return (
      <main>
        <p role="alert">Could not load your tasks. Is the server running?</p>
        <button type="button" onClick={load}>
          Try again
        </button>
      </main>
    );
  }

  // Worked out from tasks, so it does not need its own state.
  const left = tasks.filter((t) => !t.done).length;
  const summary = tasks.length > 0 ? `${left} left to do` : "No tasks yet. Add your first one above.";

  return (
    <main>
      <h1 ref={heading} tabIndex={-1}>
        Task list
      </h1>

      <form onSubmit={handleAdd}>
        <label htmlFor="title">New task</label>
        <input
          id="title"
          value={title}
          maxLength={200}
          onChange={(event) => setTitle(event.target.value)}
        />
        <button type="submit">Add task</button>
      </form>

      {error && <p role="alert">{error}</p>}

      {/* Safari needs this role to announce a list that has no bullets. */}
      <ul role="list">
        {tasks.map((task) => (
          <TaskItem key={task.id} task={task} onToggle={handleToggle} onDelete={handleDelete} />
        ))}
      </ul>

      <p role="status">{saving ? "Saving…" : summary}</p>
    </main>
  );
}
```

Details worth noticing:

- `left` is not state. If you can work something out from what you already have, just calculate it.
- The form is hidden when loading fails. Otherwise you could add a task to a list you cannot see.
- `saving` allows one change at a time, so pressing Enter twice does not save the task twice.
- After a delete, keyboard focus moves to the heading. The button that had it is gone.

**Talking to the server** is kept in one file, so the rest of the app does not deal with addresses or status codes:

```ts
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
```

<a id="10-the-server-and-the-database"></a>

## ![](../assets/icons/logos/nodejs.svg) ![](../assets/icons/logos/express.svg) ![](../assets/icons/logos/sqlite.svg) 10. The server and the database

### ![](../assets/icons/logos/sqlite.svg) The database

```ts
import { DatabaseSync } from "node:sqlite";

export type Task = { id: number; title: string; done: boolean };
type Row = { id: number; title: string; done: number };

const toTask = (row: Row): Task => ({ ...row, done: row.done === 1 });

export function openTaskStore(path: string) {
  const db = new DatabaseSync(path);
  db.exec(`
    CREATE TABLE IF NOT EXISTS tasks (
      id    INTEGER PRIMARY KEY,
      title TEXT    NOT NULL,
      done  INTEGER NOT NULL DEFAULT 0
    )
  `);

  // The ? marks keep user input separate from the SQL, which stops SQL injection.
  const all = db.prepare("SELECT id, title, done FROM tasks ORDER BY id");
  const insert = db.prepare("INSERT INTO tasks (title) VALUES (?) RETURNING id, title, done");
  const update = db.prepare("UPDATE tasks SET done = ? WHERE id = ? RETURNING id, title, done");
  const remove = db.prepare("DELETE FROM tasks WHERE id = ?");

  return {
    list: () => (all.all() as Row[]).map(toTask),
    add: (title: string) => toTask(insert.get(title) as Row),
    setDone(id: number, done: boolean) {
      const row = update.get(done ? 1 : 0, id) as Row | undefined;
      return row ? toTask(row) : undefined;
    },
    remove: (id: number) => remove.run(id).changes === 1,
    close: () => db.close(),
  };
}

export type TaskStore = ReturnType<typeof openTaskStore>;
```

- `CREATE TABLE IF NOT EXISTS` is safe to run every time the app starts.
- The `?` marks are **placeholders**. The database treats whatever goes there as a value, never as a command. **Never build SQL by joining text with user input.**
- SQLite has no true/false type, so the code stores `0` or `1` and converts it.

### ![](../assets/icons/logos/express.svg) The endpoints

```ts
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
```

Each endpoint works in the same order: check any input, do the work, and return a clear status.

### ![](../assets/icons/logos/nodejs.svg) Starting it

```ts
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
```

With no host name given, the server accepts connections from your **whole network**, not only your computer. Hosting services need this. This app has no sign-in, so do not run it on public Wi-Fi with private data in it.

`PORT` and `DATABASE_FILE` are **environment variables**, which are settings that live outside the code. Hosts use them, and they are where passwords and keys belong. Node.js can read them from a file with `node --env-file=.env` ([source](https://nodejs.org/api/environment_variables.html)). Never commit `.env`.

### Which database?

| | ![](../assets/icons/logos/sqlite.svg) SQLite | ![](../assets/icons/logos/postgresql.svg) PostgreSQL |
|---|---|---|
| Setup | None, it is one file | A separate server or a hosted service |
| Good for | Learning, small apps, one server | Many users, several servers |
| Watch out | The file is lost on hosts that do not keep files | More to set up and look after |

If you choose PostgreSQL, versions 15 to 19 are supported on the date above ([source](https://www.postgresql.org/support/versioning/)).

<a id="11-testing"></a>

## ![](../assets/icons/logos/vitest.svg) ![](../assets/icons/logos/testinglibrary.svg) 11. Testing

```bash
npm test
```

There are two kinds here. ![Run](../assets/icons/circle-check.svg)

**Server tests** start the real server with a temporary database, then send real requests. They cover bad input and a restart too, not only normal use:

```ts
test("rejects bad input", async () => {
  assert.equal((await send("POST", base, { title: "   " })).status, 400);
  assert.equal((await send("POST", base, { title: "x".repeat(201) })).status, 400);
  assert.equal((await send("POST", base, {})).status, 400);
  assert.equal((await send("POST", base, "{not json")).status, 400);
  assert.equal((await send("PATCH", `${base}/1`, { done: "yes" })).status, 400);
});
```

**Screen tests** act like a person: find a box by its label, type, click a button, and check the result.

```tsx
test("adds a task", async () => {
  vi.mocked(api.addTask).mockResolvedValue({ id: 2, title: "Write code", done: false });
  render(<App />);
  await screen.findByText("Read the guide");

  await userEvent.type(screen.getByLabelText("New task"), "Write code");
  await userEvent.click(screen.getByRole("button", { name: "Add task" }));

  expect(await screen.findByText("Write code")).toBeTruthy();
  expect(api.addTask).toHaveBeenCalledWith("Write code");
});
```

If a test cannot find a box by its label, a screen reader user probably cannot either. That makes these tests a small accessibility check too.

For tests in real browsers, add [Playwright](https://playwright.dev/docs/intro). ![From docs, not run](../assets/icons/book-open.svg)

## 12. Finding and fixing bugs

Open your browser's developer tools with `F12`, or `Cmd+Option+I` on a Mac. In Safari, first turn on the developer features in Settings, under Advanced.

| Tab | Use it to |
|---|---|
| Console | Read errors. Start with the **first** one |
| Network | See each request, its status and its reply |
| Elements (Inspector in Firefox) | See and try out HTML and CSS |
| Device toolbar (Responsive Design Mode in Firefox) | See the page at phone sizes |

A method that works:

1. Read the whole error message, including the file and line.
2. Find out which side is failing. Is the request in the Network tab? What status came back?
3. Make the problem happen every time.
4. Change **one** thing, then try again.
5. Write a test so it cannot come back.

## 13. Accessibility and speed

### Accessibility

The standard is [WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/). Level AA is the usual goal. Start here:

- Use the right element: `<button>` for actions, `<a>` for links, real headings in order.
- Give every input a `<label>`, and every meaningful image an `alt` text.
- Make everything work with only the keyboard, with a visible focus outline.
- Keep text contrast at 4.5:1 or more (3:1 for large text).
- Do not use colour alone to show meaning.

Automatic checkers only find some problems. Also try the page yourself with a keyboard and a screen reader.

### Speed

Google's Core Web Vitals set a "good" level for three things ([source](https://web.dev/articles/vitals)):

| Measure | What it means | Good |
|---|---|---|
| LCP | How soon the main content appears | 2.5 seconds or less |
| INP | How quickly the page reacts | 200 milliseconds or less |
| CLS | How much the page jumps around | 0.1 or less |

They are judged at the 75th percentile of real visits, for phones and computers separately. The quickest wins are usually smaller images, a set `width` and `height` on each image, and less JavaScript.

## 14. Security

What the task app already does:

| Risk | What the app does |
|---|---|
| SQL injection | Uses `?` placeholders |
| Typed HTML running as code | React shows it as text |
| Bad or huge input | Checks type and length on the server, and limits request size |
| Leaking details | Logs the real error, sends a general message |
| Weak browser defaults | Sends security headers with Helmet |

**What it does not do: there is no sign-in.** Everyone who can open the site shares one list and can delete anything. Do not put private data in it, and do not leave it online as it is.

Before a real launch:

- **Add sign-in with a trusted service or library.** Do not invent your own. If you must store passwords, use Argon2id, never plain text or a fast hash like SHA-256 ([OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html)).
- **Check permission on every request.** Being signed in does not mean this person may see this item. Broken access control is number one in the [OWASP Top 10:2025](https://owasp.org/Top10/2025/).
- **Limit how often someone can try** to sign in or send forms.
- **Keep secrets on the server.** Anything in `src/` reaches every visitor. In Vite, so does any variable starting with `VITE_`.
- **Use HTTPS.** The hosts below provide it.
- **Update packages** and run `npm audit`. It only finds problems that are already known.

## 15. Put it online

### ![](../assets/icons/logos/github.svg) First, save it to GitHub

Your project needs a `.gitignore` file before the first commit, so that packages, data and secrets stay out. The task app already has one. A basic version is:

```text
node_modules/
dist/
*.db
.env
.env.*
!.env.example
*.local
```

```bash
git init -b main
git add .
git status
git commit -m "First version"
```

Read the `git status` list **before** you commit. Then:

1. Create a new repository on GitHub. Do not add a README, license or `.gitignore` there, because it must start empty.
2. Copy the commands under "push an existing repository" and run them in the terminal.
3. If you are asked to sign in, do it in the browser. Your GitHub password does not work in the terminal ([why](https://docs.github.com/en/get-started/git-basics/about-remote-repositories)).

### ![](../assets/icons/logos/github.svg) Project 1: GitHub Pages, free ![From docs, not run](../assets/icons/book-open.svg)

1. Push the three files to a **public** repository. Private ones need a paid plan.
2. Open **Settings**, then **Pages**.
3. Under **Source**, choose **Deploy from a branch**, then pick `main` and `/ (root)`, and save.

Limits: the site can be up to 1 GB, with a soft limit of 100 GB of traffic a month, and it may not be used to run an online business or shop ([source](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits)).

GitHub Pages only serves files. It cannot run Project 2's server.

### ![](../assets/icons/logos/render.svg) Project 2: a host that runs Node.js ![From docs, not run](../assets/icons/book-open.svg)

These steps are for Render, because it runs a normal Node.js server without changing the code.

1. Push the project to GitHub.
2. In the Render dashboard, choose **New**, then **Web Service**, and connect the repository.
3. Set the build command to `npm ci --include=dev && npm run build`.
4. Set the start command to `npm start`.
5. Choose the **Free** type and create it.

Know the limits of the free type ([source](https://render.com/docs/free)):

- It sleeps after 15 minutes without visitors, and takes about a minute to wake up.
- **Files are lost whenever it sleeps, restarts or redeploys, and that includes the SQLite file.** Your tasks will disappear.
- Free PostgreSQL databases expire after 30 days.

To keep data, use a paid service with a [persistent disk](https://render.com/docs/disks) and set `DATABASE_FILE` to a path on it, or move to a hosted PostgreSQL database.

### Other hosts

| Host | Good for | Note |
|---|---|---|
| ![](../assets/icons/logos/cloudflareworkers.svg) [Cloudflare Workers](https://developers.cloudflare.com/workers/platform/pricing/) | Static sites and small APIs | Free: 100,000 requests a day, and static files are not counted. Express with a local file needs changes |
| ![](../assets/icons/logos/netlify.svg) [Netlify](https://www.netlify.com/pricing/) | Static sites and small functions | Has a free plan that works with credits |
| ![](../assets/icons/logos/vercel.svg) [Vercel](https://vercel.com/docs/plans/hobby) | Next.js and other frontends | Has a free Hobby plan, for personal or non-commercial use only ([terms](https://vercel.com/legal/terms)) |

Prices and limits change often. Check the linked page before you choose.

### Before you share the link

- [ ] `npm run typecheck`, `npm run lint`, `npm test` and `npm run build` all pass
- [ ] It works in two browsers and on a real phone. To try your phone first, run `npm run dev:web -- --host` and open the **Network** address it prints, with the phone on the same Wi-Fi. Only do this on a network you trust
- [ ] It works with only a keyboard
- [ ] No passwords, keys or personal data in the code **or in the Git history**
- [ ] Error, empty and loading screens look right
- [ ] It has a title, a description and an icon
- [ ] You know how you would undo a bad update

## 16. Common errors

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

## 17. What to learn next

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

## 18. What was tested

Tested on December 24, 2026.

| What | Where | Result |
|---|---|---|
| Both practice files in section 4 | macOS 15, Intel, Node.js 26 | ![](../assets/icons/circle-check.svg) Ran as shown |
| Tip calculator | Built-in Chromium browser, laptop and phone sizes | ![](../assets/icons/circle-check.svg) Worked |
| Task app: install, type check, lint, 13 automated tests, build, `npm start` | macOS 15, Intel, Node.js 26 | ![](../assets/icons/circle-check.svg) Passed |
| Same task app checks | Linux (Debian) in Docker, Node.js 24 and 26 | ![](../assets/icons/circle-check.svg) Passed |
| Adding, ticking, deleting and refreshing by hand | Built-in Chromium browser on macOS | ![](../assets/icons/circle-check.svg) Worked |
| The built app opens | Safari's engine (WebKit) on macOS, not the Safari app | ![](../assets/icons/circle-check.svg) Opened |

The Mac was an older Intel model that Apple does not officially support on macOS 15. It used an unofficial patcher, so an official setup could behave differently.

**Not tested:**

- Windows, Chromebooks, tablets, and Macs with Apple silicon
- Firefox, the Safari app, and a real phone
- Screen readers
- Installing VS Code, Node.js and Git from the start
- Publishing to GitHub Pages, Render or any other host

If a step does not work for you, please open an issue with your system, your `node --version` and the full error message.

## 19. Official sources

All opened on December 24, 2026.

- **Learn:** [MDN Web Docs](https://developer.mozilla.org/en-US/docs/Learn_web_development), [React](https://react.dev/learn), [TypeScript](https://www.typescriptlang.org/docs/), [Node.js](https://nodejs.org/en/learn), [Express](https://expressjs.com/), [Vite](https://vite.dev/guide/), [Vitest](https://vitest.dev/guide/)
- **Versions:** [Node.js releases](https://nodejs.org/en/about/previous-releases), [React versions](https://react.dev/versions), [PostgreSQL versions](https://www.postgresql.org/support/versioning/), [npm registry](https://www.npmjs.com/)
- **Quality:** [WCAG](https://www.w3.org/WAI/standards-guidelines/wcag/), [Web Vitals](https://web.dev/articles/vitals)
- **Security:** [OWASP Top 10](https://owasp.org/Top10/2025/), [OWASP Cheat Sheets](https://cheatsheetseries.owasp.org/), [Helmet](https://helmet.js.org/)
- **Hosting:** [GitHub Pages](https://docs.github.com/en/pages), [Render](https://render.com/docs), [Cloudflare Workers](https://developers.cloudflare.com/workers/), [Netlify](https://docs.netlify.com/), [Vercel](https://vercel.com/docs)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. Logos are trademarks of their owners and are used only to name each technology. The title uses the [Bricolage Grotesque](https://fonts.google.com/specimen/Bricolage+Grotesque) typeface (SIL Open Font License).
