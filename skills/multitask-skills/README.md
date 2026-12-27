<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/multitask-skills.svg" alt="Multitask Skills">

Helps an AI coding tool split a list of tasks, so that two workers never change the same file.

- **Name for installing:** `multitask-skills`
- **Status:** first version, 27 December 2026. See [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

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
