# dwen-skills

Step-by-step development guides, with example projects you can run. Installable skills for AI coding tools are planned next.

## Guides

[![Web development guide](guides/assets/web-title.svg)](guides/web/README.md)

**[Read the web development guide](guides/web/README.md).** It covers what to download, which languages to learn, how to set up your computer, two projects, testing, security and putting your work online. It also has a section for each kind of device, including Intel Macs and Macs with Apple silicon.

| Guide | Status |
|---|---|
| [Web](guides/web/README.md) | Ready |
| iOS | Planned |
| Android | Planned |
| Desktop | Planned |
| Game | Planned |

Each guide marks what was run on a real machine and what comes from official documentation only. The web guide lists [what was tested](guides/web/README.md#18-what-was-tested) and what was not.

## Example projects

| Project | What it is | How to start it |
|---|---|---|
| [First page](guides/web/examples/01-first-page) | A tip calculator in HTML, CSS and JavaScript | Open `index.html` in a browser |
| [Task app](guides/web/examples/02-task-app) | A full app with React, Express and SQLite, with tests | Needs Node.js 26, or 24.15 or newer in the 24 line. Run the commands below |

From the main folder of this repository:

```bash
cd guides/web/examples/02-task-app
npm install
npm run build
npm start
```

Then open the address shown in the terminal.

## License

The guides and code are under the [MIT License](LICENSE).

The logos and icons come from other projects: [Devicon](https://devicon.dev/) ([MIT](guides/assets/icons/LICENSE-devicon.txt)), [Simple Icons](https://simpleicons.org/) (CC0) and [Lucide](https://lucide.dev/) ([ISC](guides/assets/icons/LICENSE-lucide.txt)). Logos are trademarks of their owners and are used only to name each technology.
