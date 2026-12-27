Previous: [Game production](20-production.md) · [All pages](README.md) · Next: [What was tested, and sources](22-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/21-help.svg)

Find your message or problem, then try the fix.

**On this page:** [How to read an error](#how-to-read-an-error) · [Editor and code](#editor-and-code) · [The game runs, but](#the-game-runs-but) · [Exporting](#exporting) · [Browser](#browser) · [Phones](#phones) · [PSP](#psp) · [Where to ask](#where-to-ask) · [What to learn next](#what-to-learn-next)

## How to read an error

Look at the **bottom** of the editor. **Debugger > Errors** shows the message, the file and the line. Click it, and Godot opens that line. Fix the **first** error only, and run again: later errors are often caused by it.

## Editor and code

| You see | What it means | Try |
|---|---|---|
| `Expected indented block after "if" block.` | The line after `:` must start further in | Press Tab at the start of the line |
| `Used space character for indentation instead of tab as used before in the file.` | Tabs and spaces are mixed | In the script editor choose **Edit > Indentation > Convert Indent to Tabs** |
| `Identifier "scroe" not declared in the current scope.` | A name is spelled wrong, or made inside another function | Check the spelling. Make shared variables at the top of the file |
| `Node not found: "Name"`, or a message with `null instance` or `'Nil'` | `$Name` or `%Name` found nothing | Compare the name in the Scene dock. For `%`, turn on **Access as Unique Name** |
| `Could not find type "Rules" in the current scope.`, or `Identifier "Rules" not declared in the current scope.` | Godot has not read the project yet | Open it once in the editor, or run `godot --headless --path . --import` |
| Code from a video does not work | It is for Godot 3 | See [old lessons](01-engines.md#gdscript-basics) |
| Godot is slow or shows wrong colours | An old graphics chip | Click the renderer's name at the top right and choose **Compatibility** |

## The game runs, but

| Problem | Likely reason | Try |
|---|---|---|
| Nothing happens on a click | An invisible node on top takes it | Set its **Mouse > Filter** to **Ignore** |
| It is faster on another computer | Movement without `delta` | Multiply the speed by `delta` |
| A thing falls through the floor | No collision shape, or you moved it by setting `position` | Add a `CollisionShape2D`, and use `move_and_slide()` |
| The score is wrong in round two | Something was not set back | Make a new `Rules` object for each round, as Star Catcher does |
| One press counts many times | You ask "is it down?" in every picture | Use `is_action_just_pressed` |
| Your changes are gone | You changed the running game, not the scene | Stop the game first, then change the scene |

## Exporting

| You see | Try |
|---|---|
| `No export template found` | **Editor > Manage Export Templates**. The version must be exactly the same as the editor |
| `Invalid export preset name` | The name after `--export-release` must be the same as in **Project > Export** |
| It works in the editor, but a file is missing after the export | Check capital letters. Files such as `.json` and `.txt` must be added under **Resources > Filters to export non-resource files** |
| The `.exe` does nothing | The `.pck` must be next to it |
| macOS says the app cannot be checked | [Signing](06-macos.md#signing) |
| Windows protected your PC | [The blue warning](05-windows.md#the-blue-warning) |

## Browser

| Problem | Try |
|---|---|
| Only a black or grey page | Press F12 and read the **Console**. Did you open the file with a double-click? [Use a server](08-browser.md#try-it-on-your-computer) |
| A message about `SharedArrayBuffer` or cross-origin isolation | Turn off **Thread Support** and export again |
| No sound | Click in the game first |
| Works on your computer, not on itch.io | `index.html` must be at the top of the ZIP, not in a folder |
| The arrow keys scroll the page | Click in the game, or use the full screen button |

## Phones

| Problem | Try |
|---|---|
| `unauthorized` after `adb devices` | Unlock the phone and accept the question |
| `adb devices` shows nothing | Another cable. Many cables only charge |
| Google Play refuses your APK | It wants an [AAB file](04-android.md#make-the-google-play-file) |
| The iOS export stops | Fill in the Team ID and the Bundle Identifier |
| The iPhone game stops opening after a week | A [free account](03-ios.md#run-it-on-your-iphone) signs for 7 days |

## PSP

| Problem | Try |
|---|---|
| `psp-config: command not found` | Open a new terminal, and check the two `export` lines |
| CMake finds no project | The name must be `CMakeLists.txt`, with those capital letters. Run `psp-cmake ..` inside `build` |
| Works in PPSSPP, not on the PSP | Build with the [two extra options](02-psp.md#your-first-program) |

## Where to ask

- [Godot documentation](https://docs.godotengine.org/en/stable/)
- [Godot Forum](https://forum.godotengine.org/) and [Godot's list of communities](https://godotengine.org/community/)
- [Report a bug in Godot](https://github.com/godotengine/godot/issues), after you searched for it

Write your Godot version, your system, what you expected, what happened, and the smallest piece of code that shows it. Never post passwords or key files.

## What to learn next

1. **Finish and share one tiny game.** This teaches more than ten started ones.
2. Follow Godot's own [first 2D game](https://docs.godotengine.org/en/stable/getting_started/first_2d_game/index.html). It adds moving enemies and animation.
3. Copy the rules of an old arcade game with your own art.
4. Join a **game jam**. You make a small game in a few days, with others. See [itch.io's list](https://itch.io/jams).
5. Then try Godot's [first 3D game](https://docs.godotengine.org/en/stable/getting_started/first_3d_game/index.html).

---

Previous: [Game production](20-production.md) · [All pages](README.md) · Next: [What was tested, and sources](22-tested.md)
