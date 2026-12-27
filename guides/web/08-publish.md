Previous: [Test, fix and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Put it online](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/08-publish.svg)

## ![](../assets/icons/logos/github.svg) First, save it to GitHub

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

## ![](../assets/icons/logos/github.svg) Project 1: GitHub Pages, free

1. Push the three files to a **public** repository. Private ones need a paid plan. Keep `index.html` in the main folder, not inside another folder. ![Run](../assets/icons/circle-check.svg)
2. Open **Settings**, then **Pages**. ![From docs, not run](../assets/icons/book-open.svg)
3. Under **Source**, choose **Deploy from a branch**, then pick `main` and `/ (root)`, and save. ![From docs, not run](../assets/icons/book-open.svg)
4. Wait, then open `https://YOUR-NAME.github.io/YOUR-REPOSITORY/`. The first time took about a minute here. GitHub says it can take up to 10 minutes ([source](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site)). ![Run](../assets/icons/circle-check.svg)

**See a real one:** the tip calculator is live at [helloworld1-code.github.io/tip-calculator](https://helloworld1-code.github.io/tip-calculator/), from [this repository](https://github.com/helloworld1-code/tip-calculator). For that test, steps 2 and 3 were done with GitHub's command-line tool and the same choices, not by clicking through the Settings page.

**To update your page,** save your changes and push again. GitHub publishes them by itself, which also took about a minute here: ![Run](../assets/icons/circle-check.svg)

```bash
git add .
git commit -m "Describe your change"
git push
```

If you still see the old page, wait a little and refresh. Browsers may keep a copy for up to 10 minutes.

Limits: the site can be up to 1 GB, with a soft limit of 100 GB of traffic a month, and it may not be used to run an online business or shop ([source](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits)).

GitHub Pages only serves files. It cannot run Project 2's server.

## ![](../assets/icons/logos/render.svg) Project 2: a host that runs Node.js ![From docs, not run](../assets/icons/book-open.svg)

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

## Other hosts

| Host | Good for | Note |
|---|---|---|
| ![](../assets/icons/logos/cloudflareworkers.svg) [Cloudflare Workers](https://developers.cloudflare.com/workers/platform/pricing/) | Static sites and small APIs | Free: 100,000 requests a day, and static files are not counted. Express with a local file needs changes |
| ![](../assets/icons/logos/netlify.svg) [Netlify](https://www.netlify.com/pricing/) | Static sites and small functions | Has a free plan that works with credits |
| ![](../assets/icons/logos/vercel.svg) [Vercel](https://vercel.com/docs/plans/hobby) | Next.js and other frontends | Has a free Hobby plan, for personal or non-commercial use only ([terms](https://vercel.com/legal/terms)) |

Prices and limits change often. Check the linked page before you choose.

## Before you share the link

- [ ] `npm run typecheck`, `npm run lint`, `npm test` and `npm run build` all pass
- [ ] It works in two browsers and on a real phone. To try your phone first, run `npm run dev:web -- --host` and open the **Network** address it prints, with the phone on the same Wi-Fi. Only do this on a network you trust
- [ ] It works with only a keyboard
- [ ] No passwords, keys or personal data in the code **or in the Git history**
- [ ] Error, empty and loading screens look right
- [ ] It has a title, a description and an icon
- [ ] You know how you would undo a bad update

---

Previous: [Test, fix and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
