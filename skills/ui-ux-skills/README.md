<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/ui-ux-skills.svg" alt="UI/UX Skills">

Helps an AI coding tool design, build and review screens: web pages, apps, dashboards, forms and game menus.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill ui-ux-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/ui-ux-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/ui-ux-light.svg" alt="A checkout page on a phone. Before, it is made for 960 pixels, so the phone shrinks it until it is hard to read. After, everything fits.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md). In this test, the AI had no browser. The pictures were taken afterwards.

## What it does

- Reviews a screen with a short list of the most harmful problems first. Each one has the place, the effect, the change and a way to check it.
- Checks empty, loading, error and success states, and narrow and wide screens.
- Changes only what you asked for and keeps your existing style.
- Agrees on a direction with you before a new design or a full redesign.
- Says what it saw on a screen and what it only read in the code.

## Skip it for

Work on servers and databases, and text fixes that leave the layout alone.

## Try it

> Use ui-ux-skills to review this checkout form. Keep the existing visual style. Do not edit files.

> Use ui-ux-skills to make this page work on phones. Leave the desktop layout as it is.

If the AI has no screen, file or picture to look at, it should ask you for one.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Review checks](references/review-checks.md) | Reviewing a screen |
| [Design system](references/design-system.md) | Starting a new design |
| [Pictures, logos and icons](references/images-and-icons.md) | Adding pictures or a logo |
| [Liquid Glass for the web](references/liquid-glass-web.md) | Making glass effects |

## Limits

- It works from what the AI tool can see. Without a browser or device, looks are not checked.
- It does not replace testing with real people or an accessibility expert.
- The lens in the Liquid Glass page is a method to follow, not finished code.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)

## See also

[Taste Skill](https://github.com/Leonxlnx/taste-skill) by Leonxlnx is another author's skill about visual taste. Nothing from it is copied here.
