<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/dwen-skills.svg" alt="Dwen Skills">

Useful skills for your vibe coding experience.

A skill is a folder of instructions that an AI coding tool reads when a task fits. Each one here works alone. Install one, a few or all of them.

## Skills

| Skill | What it helps with | Status |
|---|---|---|
| [UI/UX](ui-ux-skills/README.md) | Designing and reviewing screens | First version |
| [Tester](tester-skills/README.md) | Testing, proving fixes, checking a website before launch | First version |
| [Security](security-skills/README.md) | Protecting code, data and access, and checking AI tools before you install them | First version |
| [Motion](motion-skills/README.md) | Movement with a purpose, on websites and in Expo apps | First version |
| [Blender 3D](blender-3d-skills/README.md) | Building, changing and checking 3D models with Blender | First version |
| [Lesswater](lesswater-skills/README.md) | Less reading, repeating and talking, with the needed check kept | First version |
| [Multitask](multitask-skills/README.md) | Splitting a list of tasks, for people or helper agents | First version |
| [Legality](legality-skills/README.md) | Licence and privacy gaps before you publish or sell | First version |
| [Format Structure](format-structure-skills/README.md) | Adding, formatting and moving files the way your project does | First version |
| [AI Slop](ai-slop-skills/README.md) | Finding false claims, fake features and filler | First version |

## Install

Read a skill before you install it. It can lead an AI tool to run commands with your permissions.

### With the skills command

This uses [skills](https://github.com/vercel-labs/skills), a free tool by Vercel Labs. You need [Node.js](https://nodejs.org/) 22.20 or newer. Run it in your project folder.

```bash
npx skills add helloworld1-code/dwen-skills --skill ui-ux-skills
```

Change the name at the end to install another skill. Leave out `--skill ui-ux-skills` to choose from a list.

The tool sends anonymous usage data to its maker. To turn that off on Mac and Linux, run this first in the same window:

```bash
export DISABLE_TELEMETRY=1
```

In Windows PowerShell, use this instead:

```powershell
$env:DISABLE_TELEMETRY = "1"
```

To remove a skill:

```bash
npx skills remove ui-ux-skills
```

### By hand

1. Download this repository: **Code**, then **Download ZIP** on GitHub.
2. Copy the whole skill folder, such as `ui-ux-skills`, into the folder your AI tool reads. In a project, Claude Code reads `.claude/skills/` and Codex reads `.agents/skills/`. For other tools, check their documentation.
3. Start a new session and use one of the example requests on the skill's page.

To remove it, delete that folder.

If your AI tool cannot load skills, give it the `SKILL.md` file and ask it to follow it.

## What was tested

See [the test page](../tests/README.md). It lists each case, the tool and version, and what was not tested.

## Licence

[MIT](../LICENSE). The banners contain icons from Lucide, under [their own licence](assets/LICENSE-lucide.txt), and letters drawn with the Geist typeface. The Motion skill contains text adapted from [Emil Kowalski's skills](https://github.com/emilkowalski/skills), under [his MIT licence](motion-skills/LICENSE-emil-kowalski.txt).
