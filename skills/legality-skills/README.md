<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/legality-skills.svg" alt="Legality Skills">

Helps an AI coding tool find out what your project uses, what the terms allow, and what is still unknown.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill legality-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/legality-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/legality-light.svg" alt="A paid app is checked. The song and one package may not be used, three things are not cleared, and three can be used under a condition. The answer is: not yet.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Lists packages, copied code, fonts, pictures, music and personal data.
- Gives each thing one result: can be used, can be used if, not for this use, or not cleared.
- Names the source and the date for each rule.
- Leaves things without permission out of the credits page, and tells you why.
- Never says that a project is legal or safe.

## Skip it for

Writing contracts, and court cases.

## Try it

> Use legality-skills to check if we can sell this app. Do not change anything.

> Use legality-skills to write the credits page.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Licences](references/licences.md) | Code, pictures, music, fonts, and who owns them |
| [Personal data and app stores](references/privacy-and-stores.md) | The project collects data or goes to a store |

## Limits

- This is not legal advice. It prepares the questions for a person who can answer them.
- The reference covers common licences, the Philippines, the App Store and Google Play. It does not cover the laws of other countries.
- Laws and store rules change. The pages were read on 27 December 2026.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
