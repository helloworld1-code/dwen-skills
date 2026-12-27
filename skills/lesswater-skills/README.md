<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/lesswater-skills.svg" alt="Lesswater Skills">

Helps an AI coding tool do the same work with less reading, less repeating and less talking.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill lesswater-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/lesswater-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/lesswater-light.svg" alt="A build log with 24,005 lines. The skill searches for the first error and reads only a few lines around it.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Picks one of three modes: Eco, Balanced or Deep.
- Keeps large logs and built files out of its searches.
- Still runs the check that shows the work is right, also when usage is almost gone.
- Never gives a number for savings that nobody measured.

## Skip it for

Ordinary small tasks. The skill has to be read too, so it can cost more than it saves.

## Try it

> Use lesswater-skills. Why did the build fail? The log is in build.log.

> Use lesswater-skills in Eco mode to fix this one bug.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |

## Limits

- On two small tasks, three runs each, it did not lower the cost in a way that counts: about 4% more for one task and about 1% less for the other. Long tasks were not measured. [The numbers](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md#lesswater).
- It cannot see your usage limit. Tell it when you have one.
- The name is a picture for using less. It is not a claim about water or energy.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
