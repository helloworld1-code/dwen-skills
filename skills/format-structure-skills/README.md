<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/format-structure-skills.svg" alt="Format Structure Skills">

Helps an AI coding tool follow the rules that your project already has when it adds, formats, moves or reorganises files.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill format-structure-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/format-structure-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/format-structure-light.svg" alt="The file money.js moves from utils to lib. Five other files that point to it are repaired, also a script that builds the path while it runs.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Reads the settings and the neighbouring files first.
- Formats only the files that you name.
- Looks for every pointer to a file before it moves the file, also paths that are put together while the program runs.
- Runs the scripts after a move, not only the tests.
- Shows a map and waits for your yes before a large reorganisation.

## Skip it for

Fixing a bug in one place, and questions about what code does.

## Try it

> Use format-structure-skills to move this file. Keep the public names working.

> Use format-structure-skills to tell me if this folder structure needs a change.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |

## Limits

- It cannot see who outside the project links to your files. Tell it which names must stay.
- A search can miss a path that comes from a database or another project.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
