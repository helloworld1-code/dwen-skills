---
name: motion-skills
description: "Use before changing how anything on a screen opens, closes, slides, fades, moves or answers a tap or swipe, on a website or in a React Native or Expo app. Also use when a dialog, menu or page should feel smoother, faster or more alive, when one stutters, flickers or disappears after a quick reopen, and for reviewing or removing animations, gestures, haptics or reduced motion. Not for text, colour or layout changes alone, or for making videos."
license: MIT. Parts are adapted from Emil Kowalski's skills, see LICENSE-emil-kowalski.txt
---

# Motion Skills

Movement must help people understand or feel an answer to what they did. If it does neither, leave it out.

## Pick the path

| Request | What to do | May you change files? |
|---|---|---|
| Review the motion | Go through the steps below and [report](#report) | No |
| Fix something broken, such as a dialog that disappears | Fix the cause. Keep the look, times and curves as they are, and report what else you would change | Yes, for that fault |
| Add or improve motion | The steps below | Yes |
| "Make it feel alive" | Repair existing motion first. Then add at most three effects, each with a reason | Yes |

Then read the file for the platform before you write code:

- Website: [references/web.md](references/web.md)
- React Native or Expo: [references/expo.md](references/expo.md)

For another platform, use the steps here and its own official motion guide.

If the user limits the work ("only the dialog", "keep the layout"), that limit wins.

## The steps

### 1. How often do people see it?

| How often | Motion |
|---|---|
| All day: tabs, keyboard shortcuts, typing, scrolling, settings | None. Change at once |
| Many times a day: buttons, list rows | Under 150 ms and hardly visible, or none |
| Sometimes: dialogs, sheets, short messages | Normal |
| Rarely: first use, a finished goal | Room for a little joy |

If the user clearly asks for motion that this table advises against, say so in one sentence with the reason, then build the smallest version. Their decision wins.

### 2. What is it for?

Name one purpose: **answer** to an action, **place** (where something came from or went), **state** (what changed), **softening** a sudden jump, **explaining**, or **joy**. Joy is only for rare moments. If you cannot name one, do not build it.

### 3. What moves?

- Move and fade. Position, scale, rotation and opacity are cheap to draw. Width, height, margins and top or left make the page or screen work out its layout again on every frame.
- Never grow from nothing. Start at 95% size and invisible.
- Something leaves the way it came.

### 4. How fast?

Use the project's own times and curves if it has them. If not:

| What | Time |
|---|---|
| Press | 100 to 150 ms |
| Small change, menu | 150 to 250 ms |
| Dialog, sheet, message | 200 to 300 ms. Leaving is a little shorter |

- Coming, going or answering a tap: start fast, end soft (ease-out). Never start slow (ease-in): it feels late, also when something leaves.
- Moving from one place on the screen to another: ease-in-out. Constant movement, such as a progress bar: linear.
- Following a finger: a spring that keeps the finger's speed.

### 5. What if it is interrupted?

People tap twice, change their mind and press Escape early. Test open, close and open again before the movement ends. It must end in one clear state.

- Anything that waits for the end, such as a timer that hides a dialog, must be cancelled when the state changes again.
- Waiting code and the animation use the same length, also with reduced motion.
- Focus, clicks and screen readers follow the final state. Closed content cannot be reached.

### 6. Who does it hurt or leave out?

- With **reduced motion** on, remove sliding, scaling, parallax and bounce. A short fade or colour change that explains a state may stay. Everything still works. Ship this together with the motion.
- A swipe, drag or long press always has another way that people can see: a button or a menu. A screen reader action alone is not enough. If there is none, add a small one, and say so.
- Movement that starts by itself and lasts more than five seconds needs a way to pause it.
- Vibration or sound is never the only answer.

## Check it

Run it if you can: play it slowly, interrupt it, switch on reduced motion, use the keyboard, and try a narrow window. For an app, use a release build on a real phone, if possible a slow one. A simulator, a development build and code do not show if it is smooth.

Never write "smooth" or "feels right" about something that you only read. Say what you ran and what still needs a person or a device.

## Report

For a change, a few lines are enough:

- **Result:** what moves now, and what you left out and why
- **Values:** purpose, what moves, curve and time
- **Checked:** what you ran, and what is not tested

For a review, list the faults first and matters of taste last. For each: file and line, what the person notices, the change, and how to check it. Put broken behaviour and missing reduced motion above timing. Also name motion that should be removed, and motion that is good as it is.

## Credit

Parts of this skill and of both reference files are adapted from [Emil Kowalski's skills](https://github.com/emilkowalski/skills), MIT License. His notice is in [LICENSE-emil-kowalski.txt](LICENSE-emil-kowalski.txt).
