<img src="https://raw.githubusercontent.com/helloworld1-code/dwen-skills/main/skills/assets/tester-skills.svg" alt="Tester Skills">

Helps an AI coding tool test code, pages and apps, and report only what it really saw.

- **Name for installing:** `tester-skills`
- **Status:** first version, 26 December 2026. See [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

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
