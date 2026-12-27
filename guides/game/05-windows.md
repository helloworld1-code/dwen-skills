Previous: [Android](04-android.md) · [All pages](README.md) · Next: [macOS](06-macos.md)

# ![Windows](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/05-windows.svg)

Turn your Godot game into a program that runs on any Windows 10 or 11 PC.

![](../assets/icons/circle-check.svg) **Run:** Star Catcher was exported for Windows, from a Mac. ![](../assets/icons/book-open.svg) **Not run:** starting it on a Windows PC, and everything else here. That comes from the linked official pages. To make apps instead of games, see the [Windows guide](../windows/README.md).

**On this page:** [What you need](#what-you-need) · [Export the game](#export-the-game) · [Which PCs?](#which-pcs) · [Controls](#controls) · [The blue warning](#the-blue-warning) · [Test before you share](#test-before-you-share)

## What you need

Only Godot and its Windows export template. You can make the Windows version on Windows, a Mac or Linux. You need a Windows PC to test it.

## Export the game

1. In **Editor > Manage Export Templates**, tick Windows and choose **Install Selected Templates**.
2. Open **Project > Export**, click **Add**, and choose **Windows Desktop**.
3. Choose the processor. `x86_64` is right for almost everyone.
4. Click **Export Project**, turn off **Export With Debug**, and save it in an empty folder.

You get two files: the `.exe` is the program and the `.pck` holds your game. **Send both.** Without the `.pck` the game does not start. Or turn on **Embed PCK** to get one file. That works while it is [smaller than about 3.89 GB](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_windows.html).

From a terminal, with a preset that has this name. The folder `build` must exist, with [an empty `.gdignore` file](08-browser.md#export-for-the-web) in it:

```bash
godot --headless --path . --export-release "Windows Desktop" build/FiveTaps.exe
```

## Which PCs?

| PC | What to do |
|---|---|
| Normal PC with Intel or AMD | `x86_64` |
| PC with an Arm processor | Make a second version with `arm64` |
| Old PC or weak graphics | Use the **Compatibility** renderer. It needs OpenGL 3.3 or Direct3D 11 |
| Windows 7 or 8 | Not supported. Godot games need [Windows 10](https://docs.godotengine.org/en/stable/about/system_requirements.html) |

## Controls

- Make everything work with the keyboard, the mouse and a controller. In Godot, add the keys and buttons to one action in **Project > Project Settings > Input Map**.
- The menus must work with a controller too. Call `grab_focus()` on the first button, as both examples do.
- Unplug the controller in the middle of a round. The game should pause.
- Offer a window and full screen. In Godot 4.8, **Alt+Enter** [already switches](https://docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.8.html).

## The blue warning

When people download a game without a signature, Windows shows **Windows protected your PC**. They must click **More info**, then **Run anyway**. On Windows 11, **Smart App Control** [can block it completely](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation).

A signature shows who made the file. It costs money, and a new signed file can still show a warning for some weeks.

| Way | [Price Microsoft gives](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/code-signing-options) | Good to know |
|---|---|---|
| Azure Artifact Signing | About US$9.99 a month | People on their own must [live in the USA or Canada](https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart) |
| OV certificate | US$150 to 300 a year | You buy it from a certificate company |
| EV certificate | US$400 a year or more | It no longer skips the warning |
| Microsoft Store, as MSIX | Signed for free | You need to pack the game as MSIX |

For a first game, skip this. Put it in a [browser](08-browser.md), or on [itch.io](15-itch-io.md) with a short note about the warning. Do not tell players to turn off their protection.

## Test before you share

Use another PC, or a new Windows user account, where Godot is not installed:

1. Download your own file, and unpack it in a folder with a space in its name.
2. Start it, play a round, and close it.
3. Start it again. Is the best score still there?
4. Replace it with a newer version. Is the score still there now?
5. Try a screen at 150% size, and a second screen.

Saves are in `%APPDATA%\Godot\app_userdata\` followed by the project's name, [unless you choose your own folder](https://docs.godotengine.org/en/stable/tutorials/io/data_paths.html). If you rename the project later, the game looks in a new folder and players lose their saves.

---

Previous: [Android](04-android.md) · [All pages](README.md) · Next: [macOS](06-macos.md)
