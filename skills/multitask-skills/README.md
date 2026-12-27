<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/multitask-skills.svg" alt="Multitask Skills">

Helps an AI coding tool split a list of tasks, so that two workers never change the same file.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill multitask-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/multitask-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/multitask-light.svg" alt="Six tasks are split. Person A gets tasks 1, 2 and 3, person B gets task 4, person C gets task 5, and task 6 waits for your yes.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Lists which files each task writes and what it needs first.
- Gives tasks that share a file to one owner.
- Uses helper agents only when the parts are independent and your tool has them.
- Holds tasks such as sending or publishing until you say yes.
- Checks the joined result itself, and says honestly how the work ran.

## Skip it for

One small task.

## Try it

> Use multitask-skills to do everything in TASKS.md.

> Use multitask-skills to plan how three people can work on this. Do not change anything.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |

## Limits

- Not every tool has helper agents. Without them the skill works through the list in order.
- Helpers use more tokens, because each one has to read the project.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
