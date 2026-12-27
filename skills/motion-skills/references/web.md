# Motion on websites

## Choose the simplest tool

| Need | Tool |
|---|---|
| A state that turns on and off: press, open, colour | CSS transition. It can turn round halfway |
| Something appears | CSS transition with `@starting-style`, or a class added after the browser has seen the start state |
| A fixed movement, such as a loading sign | CSS animation |
| Control from code | `element.animate()` |
| Drag, springs, moving lists | A motion library that the project already has. Ask before you add one |

## Values

```css
:root {
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);
  --ease-in-out: cubic-bezier(0.77, 0, 0.175, 1);
  --ease-drawer: cubic-bezier(0.32, 0.72, 0, 1);
}
```

Use names that the project already has instead of adding a second set.

## Rules

- Name what changes: `transition: transform 150ms var(--ease-out)`. Not `transition: all`.
- Menus and small pop-ups grow from the button that opened them (`transform-origin`). Dialogs stay centred.
- Put movement on hover inside `@media (hover: hover) and (pointer: fine)`, because phones also send hover on a tap.
- Use transitions, not keyframes, for things that can be started twice quickly. Keyframes start again from the beginning.
- For text that folds open, a grid row from `0fr` to `1fr` fits any text length. It still costs layout work, so keep it short. Put the text in an inner box with `overflow: hidden`, `min-height: 0` and no margin or padding of its own, or the closed part keeps a gap. Hide closed content with `visibility: hidden`.
- Set `will-change` only on something that really stutters, and only for a short time.
- Movement that runs from page code stops when the page is busy. CSS movement of `transform` and `opacity` usually does not.

## A dialog that survives fast taps

If the project uses the `dialog` element or a library, keep it. This is for a dialog made of a normal box with `hidden`:

```css
.dialog { opacity: 0; transition: opacity 150ms var(--ease-out); }
.dialog.open { opacity: 1; transition-duration: 220ms; }
.panel { transform: scale(0.96); transition: transform 150ms var(--ease-out); }
.dialog.open .panel { transform: scale(1); transition-duration: 220ms; }

@media (prefers-reduced-motion: reduce) {
  .panel, .dialog.open .panel { transform: none; transition: none; }
}
```

```js
let closing = 0;

function openDialog() {
  closing++; // an older close must not hide it now
  dialog.inert = false;
  dialog.hidden = false;
  dialog.offsetWidth; // let the browser see the start state
  dialog.classList.add("open");
  firstField.focus();
}

async function closeDialog() {
  if (!dialog.classList.contains("open")) return;
  const mine = ++closing;
  dialog.classList.remove("open");
  dialog.inert = true; // no clicks or typing while it fades
  openButton.focus();
  const moves = dialog.getAnimations({ subtree: true }).filter((a) => a instanceof CSSTransition);
  await Promise.allSettled(moves.map((a) => a.finished));
  if (mine === closing) dialog.hidden = true; // not if it was opened again
}
```

It waits for the real transitions, so no time is written twice. With no transition it closes at once. Do not wait for every animation: a loading sign in the dialog never ends, so the dialog would never close. A dialog also needs Escape, focus that stays inside, and a name.

## Reduced motion

```css
@media (prefers-reduced-motion: reduce) {
  .toast { transform: none; transition: opacity 150ms; }
}
```

- Turn off what moves, one effect at a time. Switching off everything with one rule can break code that waits for an event.
- In code: `matchMedia("(prefers-reduced-motion: reduce)").matches`. Read it when the movement starts, because the setting can change.
- Smooth scrolling counts as movement.

## Check in the browser

1. In Chrome, open DevTools, then the Animations panel, and play at 10%.
2. Open, close and open again as fast as you can. Do the same with the keyboard.
3. In the Rendering panel, turn on "Emulate CSS media feature prefers-reduced-motion".
4. For stutter, record in the Performance panel with the processor slowed down. Look for long tasks and layout work in each frame.

More: [reduced motion](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@media/prefers-reduced-motion) and [starting styles](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@starting-style) on MDN, [animation from interactions](https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html) at W3C, and [Emil Kowalski's recipes](https://github.com/emilkowalski/skills/blob/main/skills/animate/RECIPES.md).
