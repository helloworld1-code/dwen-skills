Previous: [The server and the database](06-server.md) · [All pages](README.md) · Next: [Put it online](08-publish.md)

# ![Test, fix and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/07-quality.svg)

Tests, finding bugs, accessibility, speed and security.

**On this page:** [Testing](#testing) · [Finding and fixing bugs](#finding-and-fixing-bugs) · [Accessibility and speed](#accessibility-and-speed) · [Security](#security)

## ![](../assets/icons/logos/vitest.svg) ![](../assets/icons/logos/testinglibrary.svg) Testing

In the terminal, in the task app folder from [Project 2](04-task-app.md), after `npm install`, run:

```bash
npm test
```

The task app has two kinds of tests. ![Run](../assets/icons/circle-check.svg)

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

## Finding and fixing bugs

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

## Accessibility and speed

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

## Security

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
- **Use HTTPS.** The hosts on the [Put it online](08-publish.md) page provide it.
- **Update packages** and run `npm audit`. It only finds problems that are already known.

---

Previous: [The server and the database](06-server.md) · [All pages](README.md) · Next: [Put it online](08-publish.md)
