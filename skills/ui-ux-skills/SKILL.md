---
name: ui-ux-skills
description: "Use before reviewing, designing, building or changing anything people see on a screen - HTML and CSS files, a web page, mobile or desktop screen, dashboard, form, navigation, component, game menu, logo or icon. Also use when a page is about to ship, looks generic or crowded, is hard to read, breaks on phones, or needs a glass or Liquid Glass effect. Not for backend work, or for text fixes that leave the layout alone."
license: MIT
---

# UI/UX Skills

Design for the person doing the task. Keep what already works, change what was asked, and prove what you claim.

## Pick the path

| Request | What to do | What stays untouched |
|---|---|---|
| Review, audit, "what do you think" | [Review](#review) | Every file |
| A small change, such as text or one colour | Make that change and stop | Everything else |
| Improve or extend a screen | [Change](#change) | The parts the user did not name |
| A new screen in an existing product | [Change](#change), in the product's own style. Ask only if a choice changes the work | The other screens, except the link or step that opens the new one |
| A new product, or a full redesign | [New design](#new-design) | Every file, until the direction is agreed |

If the user limits the work ("only the header", "keep the colours"), that limit wins over every rule here.

## Look first

1. For a review or a change, find the screen, its styles and its scripts. If there is no screen, file or picture, ask for one. For a new screen or a new design, look at the project's other screens and brand files, and continue if there are none.
2. Note what the design already decided: colours, type, corners, spacing, components, tone. Treat these as chosen on purpose.
3. Name the person, their task and the one main action on the screen.
4. Ask a question only if the answer changes the work. A useful one is: "Which parts of the current design must stay?"

## Review

Read [references/review-checks.md](references/review-checks.md) before you write the review. Give the answer in this shape:

1. **Verdict.** One or two sentences: can people finish the task, and what stops them.
2. **Fix first.** Up to five findings, the most harmful first. Each has four parts:
   - **Where:** file and line, or the place on the screen
   - **Effect:** what happens to the person
   - **Change:** the exact change
   - **Check:** how to see that it worked
3. **States.** One table with a row for each state this screen can have: empty, loading, error, success, narrow screen, wide screen. Say what happens now in each. Leave the table out for a logo, an icon or a quick opinion.
4. **Smaller points.** One line each.
5. **Keep.** The choices that work and should survive.
6. **Read only and not checked.** What you judged only from the code, and what you did not look at.

If the user asks for a different number or shape, use theirs.

## Change

1. List the parts you will change. If a part was not named by the user, change it only when the requested change fails without it. If the user names a goal, such as "works on phones", change only what that goal needs and report the rest. If they name only the screen ("improve this page"), all of it is in scope: keep its style, content and structure, and fix the most harmful problems first.
2. If the request is about looks ("nicer", "cleaner", "modern"), change only the look: styles, and the markup they need. What the page sends, saves, checks and says after an action stays as it is. Put those faults in the report.
3. Reuse the project's own colours, sizes and components before adding new ones.
4. Check a phone request at the wide size too. Unless the user asked, the wide layout must look the same as before: put phone styles inside a narrow-width rule.
5. Report other faults you saw as a short list. Leave them in place.
6. Do the [last check](#last-check).

## New design

1. Give a short direction first: who it is for, the main action, the layout, colours with their jobs, type, and one idea that makes it recognisable. For a full redesign, also list what stays.
2. Wait for a yes, unless the user already gave a clear direction or told you to go ahead.
3. Read [references/design-system.md](references/design-system.md), set the small system first, then build the screens from it.
4. For pictures, logos and tab icons, read [references/images-and-icons.md](references/images-and-icons.md).
5. Design every state, not only the full and happy one.
6. Do the [last check](#last-check).

## Rules for what you make or change

In a review, or in parts you were not asked to change, report a broken rule and leave it.

- **Real controls.** Use the platform's own button, link, input and label. A clickable `div` cannot be reached by keyboard.
- **Visible focus.** Never remove a focus outline without a clear replacement.
- **Readable text.** 4.5:1 contrast for text, 3:1 for large text and for the edges that identify a control. Calculate it, do not guess.
- **Comfortable targets.** Aim for 44 to 48 pixels for touch. WCAG 2.2 level AA asks for at least 24, with some exceptions.
- **Clear words.** A button says what it does: "Place order", not "Submit".
- **Safe exits.** Keep a destructive action away from the main one, make it look different, and offer undo or a confirmation.
- **Honest content.** Never invent customers, ratings, quotes, numbers or awards. Mark missing content as a placeholder.
- **Honest states.** A form that is not connected must not show success. Before you write a message such as "We sent your receipt", check that the code really does it.

## Special topics

- Pictures, logos and tab icons, on any path: [references/images-and-icons.md](references/images-and-icons.md)
- Glass, glassmorphism or Liquid Glass on the web: [references/liquid-glass-web.md](references/liquid-glass-web.md)
- Movement: respect reduced motion, and use movement only to explain a change.

## Last check

For Change and New design. After a small change, one line that says if you saw the result is enough.

Open the result if you have a browser, simulator or device. Look at a narrow width (320 or 375) and a wide one, use the keyboard, and trigger the states you touched. Use a local or test copy and made-up data. Do not send a real order, payment or message to see a state.

End the reply with what you saw and what you did not:

- **Seen:** the browser or device, the width, and the states you opened
- **Read only:** what you judged from code
- **Not checked:** the rest

If you cannot open the result, say so in the first lines. Never write that a screen looks right when nobody has looked at it.
