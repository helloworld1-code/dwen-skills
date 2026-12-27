<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/motion-skills.svg" alt="Motion Skills">

Helps an AI coding tool decide what should move, build it so that fast taps do not break it, and leave out the rest.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill motion-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/motion-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/motion-light.svg" alt="A dialog is closed and quickly opened again. Before the fix it disappears. After the fix it stays open.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Asks first how often people see the movement and what it is for.
- Gives clear times and curves for websites, React Native and Expo.
- Makes dialogs, tabs and swipes end in the right state when someone changes their mind.
- Adds a version for people who turn on reduced motion, and another way to do every swipe.
- Never calls something smooth that nobody has seen.

## Skip it for

Changes to text, colour or layout alone, and making videos.

## Try it

> Use motion-skills to review the animations on this page. Do not change anything.

> Use motion-skills to make this dialog feel smoother. Keep the layout.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Websites](references/web.md) | CSS and browser motion |
| [React Native and Expo](references/expo.md) | Phone apps |

## Limits

- How movement feels must be judged by a person, on a real device.
- The Expo advice was checked against the official documentation. It was not run on a phone.

## Credit

Parts are adapted from [Emil Kowalski's skills](https://github.com/emilkowalski/skills), under [his MIT licence](LICENSE-emil-kowalski.txt).

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
