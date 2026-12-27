<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/ai-slop-skills.svg" alt="AI Slop Skills">

Helps an AI coding tool find text, pages and code that claim more than they do, and fix them without touching your style.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill ai-slop-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/ai-slop-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/ai-slop-light.svg" alt="The page of a swimming club. The 10,000 swimmers and the quote from an Olympic swimmer are invented. The blue to green gradient is the club flag and stays.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Checks each claim against the project before it judges the wording.
- Puts false things first: invented numbers, invented quotes, and forms that only pretend to work.
- Keeps real quotes, facts and every style that you chose on purpose.
- Makes a fake feature honest instead of hiding it.
- Does not help to hide AI use where it must be declared.

## Skip it for

Ordinary edits, and questions about what code does.

## Try it

> Use ai-slop-skills to review this page. Do not change anything.

> Use ai-slop-skills to make this README plain and honest. Keep all facts.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Signs of slop](references/signs.md) | A review, or cleaning up a whole project |

## Limits

- It cannot tell if a text was written by AI. Nobody can prove that from the style.
- A claim without a source stays open until you give one.

## Credit

The idea of looking for signs comes from [Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) and [Humanizer](https://github.com/blader/humanizer). No text was copied from them.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
