<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/tester-skills.svg" alt="Tester Skills">

Helps an AI coding tool test code, pages and apps, and report only what it really saw.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill tester-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/tester-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/tester-light.svg" alt="An order of exactly 1000. The check fails before the fix with 1080 and passes after it with 980.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Reads each test script before it runs, and keeps test data away from live data.
- Tests against your rules, including the exact limits and input that must be refused.
- Proves a fix: the check fails first, then passes.
- Uses five clear results: PASS, FAIL, BLOCKED, SKIPPED and NOT TESTED.
- Checks a website against 20 points before launch.

## Skip it for

Explaining code, and reviews of style or looks.

## Try it

> Use tester-skills to test this code against ACCEPTANCE.md and tell me if it is ready to release.

> Use tester-skills to check if this website is ready to launch. Do not change anything.

It works best when you have written down what must be true, even as a short list.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Browser checks](references/browser-checks.md) | Clicking through an app |
| [Website launch audit](references/website-launch-audit.md) | Before a website goes live |

## Limits

- It can run only the tools that your computer and AI tool have. The rest is reported as BLOCKED.
- The privacy and terms checks find gaps. They are not legal advice.
- Passing tests do not prove that there are no bugs.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
