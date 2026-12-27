<img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/blender-3d-skills.svg" alt="Blender 3D Skills">

Helps an AI coding tool build, change and check 3D models with Blender, and say only what it measured.

**Install:** open a terminal in your project folder and run this. You need [Node.js](https://nodejs.org/) 22.20 or newer.

```bash
npx skills add helloworld1-code/dwen-skills --skill blender-3d-skills
```

**Tests:** [what was tested](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md)

## See how it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/blender-3d-dark.svg">
  <img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/skills/assets/examples/blender-3d-light.svg" alt="Three pictures of a table: 74 cm high at the start, with its legs 10 cm through the floor without the skill, and standing on the floor at 84 cm with the skill.">
</picture>

This example comes from [the recorded tests](https://github.com/helloworld1-code/dwen-skills/blob/main/tests/README.md).

## What it does

- Finds the size, the use and the budget before it builds.
- Works in metres and keeps an old version of every file.
- Measures the exported file: size, lowest point, triangles, materials and faces that point inwards.
- Makes a small preview picture and looks at it.
- Says plainly when nothing was built, measured or seen.

## Skip it for

2D graphics.

## Try it

> Use blender-3d-skills to build a wooden crate, 60 cm wide, for a phone game.

> Use blender-3d-skills to check if this GLB is ready for a website. Do not change anything.

## Inside

| File | Read when |
|---|---|
| [SKILL.md](SKILL.md) | Always |
| [Budgets, textures and export](references/budgets-and-export.md) | There is no budget, or you export |
| [check_model.py](scripts/check_model.py) | It measures a file |
| [render_preview.py](scripts/render_preview.py) | It makes a small picture |

## Limits

- You need [Blender](https://www.blender.org/download/). Without it you get a script and a plan, not a model.
- The scripts were run with Blender 4.5.18 on an Intel Mac. Other versions were not tested.
- The budgets are starting points. Only a test in your game or on your device shows if they fit.

[Install or remove it](https://github.com/helloworld1-code/dwen-skills/blob/main/skills/README.md#install) · [MIT License](LICENSE)
