Previous: [Web basics](02-basics.md) · [All pages](README.md) · Next: [Project 2: a full web app](04-task-app.md)

# ![](../assets/icons/logos/html.svg) ![](../assets/icons/logos/css.svg) ![](../assets/icons/logos/javascript.svg) Project 1: your first page

You will build a tip calculator. No installs are needed. ![Run](../assets/icons/circle-check.svg)

| Laptop size | Phone size |
|---|---|
| <img src="../assets/screens/tip-calculator-laptop.png" alt="Tip calculator showing a bill of 850, a 10 percent tip of 85.00 and a total of 935.00, laptop size" width="520"> | <img src="../assets/screens/tip-calculator-phone.png" alt="Tip calculator showing a bill of 850, a 10 percent tip of 85.00 and a total of 935.00, phone size" width="225"> |

Make a folder named `first-page` and open it in VS Code with **File**, then **Open Folder**. Use **File**, then **New File** to create the three files below with exactly these names.

On Windows, turn on **View**, **Show**, **File name extensions** in File Explorer, so you can see if a file was saved as `index.html.txt` by mistake.

## ![](../assets/icons/logos/html.svg) `index.html`: the content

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

## ![](../assets/icons/logos/css.svg) `styles.css`: the look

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

## ![](../assets/icons/logos/javascript.svg) `script.js`: the behaviour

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

---

Previous: [Web basics](02-basics.md) · [All pages](README.md) · Next: [Project 2: a full web app](04-task-app.md)
