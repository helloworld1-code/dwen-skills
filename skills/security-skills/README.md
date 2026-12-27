<img src="https://raw.githubusercontent.com/helloworld1-code/dwen-skills/main/skills/assets/security-skills.svg" alt="Security Skills">

Helps an AI coding tool find real security problems, fix them with proof, and keep your secrets out of its answers.

- **Name for installing:** `security-skills`
- **Status:** first version, 26 December 2026. See [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Reviews access, secrets, input, sign-in and settings, with the worst problems first.
- Says for each problem where it is, how it could be used, how to fix it and how to check the fix.
- Fixes one problem at a time, and tests the real route before and after.
- Helps after a leaked key: what to replace first, and what it cannot do for you.
- Reads an AI skill, plugin or MCP server before you install it.

## Skip it for

Explaining code, legal advice, and attacks on systems that are not yours.

## Try it

> Use security-skills to review this app before we release it. Do not change anything.

> Use security-skills to check if this downloaded skill is safe to install.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Review checks](references/review-checks.md) | Reviewing code, APIs, uploads, servers or phone apps |
| [Leaked secret or break-in](references/incident.md) | Something already went wrong |
| [Safe setup of AI coding tools](references/ai-tool-setup.md) | Before you install a skill, plugin or server |

## Limits

- A review finds some problems, not all. It does not prove that an app is secure.
- It cannot replace a key in your provider's account. You do that step.
- It is not a professional penetration test or legal advice.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
