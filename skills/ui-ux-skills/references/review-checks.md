# Review checks

Go through every group. Report only what you find, with evidence. An empty group needs no comment.

## The task

- Can the person finish the task? Follow the code from the first tap to the final message.
- Is the data they typed really sent? Is a refused request shown as a failure?
- Can a double tap send it twice?
- Is the main action clear within a few seconds? Is there only one?
- Are there steps, fields or decisions that could go?

## States

| State | Look for |
|---|---|
| Empty | An explanation and a next step, not a blank area |
| Loading | A sign that something is happening, and no second press |
| Error | What went wrong, what to do now, and the typed text still there |
| Success | A clear confirmation and what happens next |
| Disabled | A visible reason |
| Long content | Long names, large numbers and translated text still fit |

## Reading and order

- One clear heading, then a visible order of importance.
- Body text around 16 pixels or more, and lines of about 45 to 75 characters.
- Related things are close together and separate groups have space between them.
- Things that should line up do.

## Navigation and pictures

- The current place is marked, labels are clear, and there is a way back.
- Pictures load, suit the content, are sharp and are not stretched.
- The logo and the shared components look the same on every screen.

## Colour

- Contrast calculated for text, placeholders, borders of inputs and text over pictures.
- Colour is never the only sign of an error, a choice or a status.
- Strong colour is kept for the things that matter.

## Controls

- Radio buttons choose one of several. Checkboxes choose any number, or give agreement. Switches change a setting at once.
- Every input has a label that stays visible. Placeholder text is an example, not a label.
- Input types and autofill are set, so phones show the right keyboard.
- Hover, focus, pressed and disabled looks exist and match across the product.
- Popups appear only when the person must decide something.

## Keyboard and screen reader

- Every action works with Tab, Enter, Space and Escape, in a sensible order.
- Focus is visible, moves into a dialog and returns when it closes.
- Pictures with meaning have a description. Icon buttons have a name.
- Changing messages are announced, for example with `role="status"`.
- The page has a language and one main heading.

## Sizes

- The viewport tag is present on web pages.
- The page does not scroll sideways at 320 CSS pixels. Data tables, maps, diagrams and games may scroll inside their own area.
- The layout changes shape for small and large screens. It does not only shrink.
- Fixed bars respect the safe areas of phones and do not cover content or the keyboard.
- Touch targets are about 44 to 48 pixels, and at least 24 for WCAG 2.2 level AA, with some exceptions.
- Text can be enlarged to 200% without losing content.

## Signs of a generic design

Point these out only when they do not suit the product. A choice made on purpose stays.

- purple gradients, glow or glass with no link to the brand
- three equal cards when one point matters most
- the same section shape repeated down the page
- emoji or sparkles as decoration on headings and buttons
- grand slogans that do not say what the product does
- made-up numbers, logos or quotes
- a fake terminal window in a product that is not for developers

Sources: [WCAG 2.2](https://www.w3.org/TR/WCAG22/) for contrast, target size, resizing and the 320 pixel width. Text size and line length are common practice, not a standard.
