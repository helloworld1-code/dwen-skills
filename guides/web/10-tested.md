Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/10-tested.svg)

What ran on a real machine, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Official sources](#official-sources)

## What was tested

Tested on December 24, 2026.

| What | Where | Result |
|---|---|---|
| Both practice files on the [Web basics](02-basics.md) page | macOS 15, Intel, Node.js 26 | ![](../assets/icons/circle-check.svg) Ran as shown |
| Tip calculator | Built-in Chromium browser, laptop and phone sizes | ![](../assets/icons/circle-check.svg) Worked |
| Task app: install, type check, lint, 13 automated tests, build, `npm start` | macOS 15, Intel, Node.js 26 | ![](../assets/icons/circle-check.svg) Passed |
| Same task app checks | Linux (Debian) in Docker, Node.js 24 and 26 | ![](../assets/icons/circle-check.svg) Passed |
| Tip calculator published on GitHub Pages, then updated | Real GitHub repository, opened in the built-in Chromium browser at laptop and phone sizes | ![](../assets/icons/circle-check.svg) Worked. Pages was turned on with GitHub's command-line tool, not the Settings page |
| Vite's React and TypeScript starter: create, install, start | macOS 15, Intel, Node.js 26 | ![](../assets/icons/circle-check.svg) Started. Questions were skipped by using the defaults |
| Screenshots of both projects | Google Chrome on macOS, laptop and phone sizes | ![](../assets/icons/circle-check.svg) Taken from the running apps |
| Adding, ticking, deleting and refreshing by hand | Built-in Chromium browser on macOS | ![](../assets/icons/circle-check.svg) Worked |
| The built app opens | Safari's engine (WebKit) on macOS, not the Safari app | ![](../assets/icons/circle-check.svg) Opened |

The Mac was an older Intel model that Apple does not officially support on macOS 15. It used an unofficial patcher, so an official setup could behave differently.

**Not tested:**

- Windows, Chromebooks, tablets, and Macs with Apple silicon
- Firefox, the Safari app, and a real phone
- Screen readers
- Installing VS Code, Node.js and Git from the start
- Publishing to Render or any host other than GitHub Pages

If a step does not work for you, please open an issue with your system, your `node --version` and the full error message.

## Official sources

All opened on December 24, 2026.

- **Learn:** [MDN Web Docs](https://developer.mozilla.org/en-US/docs/Learn_web_development), [React](https://react.dev/learn), [TypeScript](https://www.typescriptlang.org/docs/), [Node.js](https://nodejs.org/en/learn), [Express](https://expressjs.com/), [Vite](https://vite.dev/guide/), [Vitest](https://vitest.dev/guide/)
- **Versions:** [Node.js releases](https://nodejs.org/en/about/previous-releases), [React versions](https://react.dev/versions), [PostgreSQL versions](https://www.postgresql.org/support/versioning/), [npm registry](https://www.npmjs.com/)
- **Quality:** [WCAG](https://www.w3.org/WAI/standards-guidelines/wcag/), [Web Vitals](https://web.dev/articles/vitals)
- **Security:** [OWASP Top 10](https://owasp.org/Top10/2025/), [OWASP Cheat Sheets](https://cheatsheetseries.owasp.org/), [Helmet](https://helmet.js.org/)
- **Hosting:** [GitHub Pages](https://docs.github.com/en/pages), [Render](https://render.com/docs), [Cloudflare Workers](https://developers.cloudflare.com/workers/), [Netlify](https://docs.netlify.com/), [Vercel](https://vercel.com/docs)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). The Chrome and Edge logos in the title come from [SVG Logos](https://github.com/gilbarbara/logos) (CC0), and the Safari one was redrawn. Status icons, and the icons in the banners of pages 9 and 10, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. Logos are trademarks of their owners and are used only to name each technology. The titles use the [Fraunces](https://fonts.google.com/specimen/Fraunces) typeface (SIL Open Font License).

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
