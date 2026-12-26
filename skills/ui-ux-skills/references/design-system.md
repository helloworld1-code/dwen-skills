# A small design system

Set these before building screens. If the project already has them, use those and add only what is missing.

## Direction

Write four lines and keep to them:

1. **For:** who uses it, where and in what mood
2. **Main action:** the one thing each screen is for
3. **Feel:** two or three words that fit the product, such as "calm and exact"
4. **Mark:** one idea people would remember, such as a type choice, a shape or a way of showing data

Pick one direction. Minimal, glass, dark and soft can each work. Mixing all of them looks like no decision was made. Use reference pictures for their principles, never to copy a logo, name or layout.

## Foundation

| Part | Decide | Good start |
|---|---|---|
| Colour | background, surface, text, quiet text, border, main, success, warning, error | One strong colour, used for actions |
| Type | one family, or two with different jobs | 5 or 6 sizes, 2 or 3 weights |
| Space | one scale | 4, 8, 12, 16, 24, 32, 48, 64 |
| Corners | one value per size of element | Small on controls, larger on panels |
| Depth | border, shadow or tint | One method, 2 levels |
| Icons | one set and one line width | Same size in the same place |
| Movement | what moves and for how long | 100 to 250 ms for small changes |

Name colours by job (`--text-quiet`), not by look (`--grey-3`). Dark mode then only changes values. Choose dark colours by hand and calculate their contrast again. Do not invert the light ones.

## Layout

- Give the most important thing the most room. Let size, weight and space show the order before colour does.
- Mix large and small on purpose. A page where everything is medium is hard to scan.
- Break the pattern once where it helps, for example with one wide section, and keep the rest steady.
- On small screens, move and reorder. Put the main action within reach of a thumb.

## Which component

| Need | Use |
|---|---|
| Short feedback, maybe with undo | Snackbar or toast |
| Extra options on a phone | Bottom sheet |
| A decision that cannot wait | Dialog |
| 3 to 5 main places on a phone | Bottom navigation with labels |
| Many places on a wide screen | Sidebar |
| A setting that applies at once | Switch |
| Filters and small categories | Chips |
| Values that people compare | Table with aligned numbers |
| Things people browse | Cards, with name and price easy to find |

Mark the current place in navigation with more than colour. Keep labels on icons unless the meaning cannot be mistaken.

For each component, define default, hover, focus, pressed, disabled, loading and error where it can happen.

## Words

- Say what the product does, for whom, and what they get.
- Name buttons after the action. For a destructive one, name the thing too: "Delete project".
- An error says what happened and what to do next.
- Use the same word for the same thing everywhere.
