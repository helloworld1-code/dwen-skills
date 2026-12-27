[All pages](README.md) · Next: [Original PSP](02-psp.md)

# ![Game engines](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/01-engines.svg)

A **game engine** is a program that draws pictures, plays sounds and reads controls, so you can work on the game. This page helps you choose one, install it and make your first game.

**On this page:** [Choose an engine](#choose-an-engine) · [Your computer](#your-computer) · [Install Godot](#install-godot) · [Look around](#look-around) · [GDScript basics](#gdscript-basics) · [Project 1: Five Taps](#project-1-five-taps) · [The other engines](#the-other-engines)

## Choose an engine

This guide uses **Godot 4.8**. It is free, small, and one project can become a browser, phone or computer game.

| Engine | Version checked | Language | Choose it when | Price |
|---|---|---|---|---|
| **Godot** | [4.8](https://godotengine.org/download/archive/), December 10, 2026 | GDScript or C# | It is your first game, or a 2D or smaller 3D game | Free, [MIT licence](https://godotengine.org/license/) |
| [**Unity**](#unity) | [6.7 LTS](https://unity.com/releases/unity-6), December 9, 2026 | C# | You want a phone or 3D game, and many job adverts and lessons | Free Personal plan up to a yearly money limit |
| [**Unreal Engine**](#unreal-engine) | [5.9](https://forums.unrealengine.com/t/unreal-engine-5-9-released/2880274), December 10, 2026 | Blueprint (visual) or C++ | You want very detailed 3D, and have a strong computer | Free to start, with a share of larger sales |
| [**Phaser**](#phaser) | [4.3.0](https://github.com/phaserjs/phaser), December 10, 2026 | JavaScript or TypeScript | You know web development and want a 2D browser game | Free, MIT licence |
| [**Babylon.js**](#babylonjs) | [9.40.0](https://github.com/BabylonJS/Babylon.js), December 14, 2026 | JavaScript or TypeScript | You know web development and want a 3D browser game | Free, Apache 2.0 licence |

"Free" is about the engine. Stores, developer accounts, art and music can still cost money.

## Your computer

Godot's [system requirements](https://docs.godotengine.org/en/stable/about/system_requirements.html) are low: 4 GB of memory and 200 MB of storage at least, and 8 GB and 2 GB recommended. The files for exporting can add up to 1.5 GB.

| Your device | Can it run the Godot editor? | Good to know |
|---|---|---|
| Windows 10 or 11 PC | Yes | There are Intel/AMD and Arm downloads |
| Mac with Apple silicon | Yes, macOS 13 or newer | Choose the **Apple silicon** download |
| Mac with Intel | Yes, macOS 11 or newer | Choose the **Intel** download, and **Compatibility** for your project |
| Linux PC | Yes, on a system from after 2018 | Intel/AMD and Arm downloads |
| Raspberry Pi 4 or 5 | Yes. Godot names them as examples | Expect small 2D projects |
| Chromebook | Only if it can run Android apps | It uses the Android editor below |
| Android phone or tablet | Yes, but [experimental](https://docs.godotengine.org/en/stable/tutorials/editor/using_the_android_editor.html) | Use a keyboard and mouse. No C# |
| iPad or iPhone | No official editor | [Xogot](https://xogot.com/) is a separate product from another maker |
| Any computer with a browser | Yes, the [web editor](https://editor.godotengine.org/releases/latest/) | For trying things. It cannot export, and does not warn you before you close unsaved work |

<details>
<summary><strong>What an older or weak computer can and cannot do</strong></summary>

- Choose the **Compatibility** renderer. It uses OpenGL and works on older graphics chips.
- Make 2D games. Large 3D scenes with many lights will be slow.
- Unity recommends at least 8 GB of memory. Unreal recommends 32 GB and a strong graphics card. An old laptop is a bad place for Unreal.
- An Intel Mac can make browser, Windows, Linux, Mac and Android games with Godot. It cannot run the newest Xcode, which you need for [iPhone games](03-ios.md).

I made and ran both example games on a 2017 MacBook Pro with an Intel processor.

</details>

## Install Godot

![](../assets/icons/circle-check.svg) **Run:** the Intel Mac download. ![](../assets/icons/book-open.svg) **Not run:** the others.

Download the **Standard** version from [godotengine.org/download](https://godotengine.org/download/). The .NET version is for C#, and its games [cannot be exported for browsers](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html). There is nothing to install: unpack it and open it.

<details>
<summary><strong>Windows</strong></summary>

1. Download the zip for your processor.
2. Right-click it and choose **Extract All**.
3. Open the Godot program in the new folder.

</details>

<details>
<summary><strong>Mac</strong></summary>

1. Open the Apple menu, then **About This Mac**. "Chip" means Apple silicon, "Processor: Intel" means Intel.
2. Download that version. Since 4.8 there is [no version for both](https://godotengine.org/releases/4.8/).
3. Unpack it, and move Godot to **Applications**.
4. Open it, and confirm that you want to open an app from the internet.

The official app is signed and checked by Apple. If your Mac says it cannot be verified, do not go around the warning. Delete it, and download it again from the official page.

</details>

<details>
<summary><strong>Linux, Arch Linux and Raspberry Pi</strong></summary>

Download the zip for your processor, unpack it and open it. Or use a package:

```bash
flatpak install --user flathub org.godotengine.Godot
```

On Arch Linux, [`godot`](https://archlinux.org/packages/extra/x86_64/godot/) is an official package. Arch needs a full update when you install something:

```bash
sudo pacman -Syu godot
```

</details>

<details>
<summary><strong>Chromebook and Android</strong></summary>

Get Godot from Google Play, through the link on [Godot's Android page](https://godotengine.org/download/android/). Godot calls this editor experimental, and its buttons are made for a mouse. A school can block Google Play on a Chromebook. Then use the web editor.

</details>

You do not need anything else yet. For later pages you will need:

| To make a game for | Also install |
|---|---|
| Browsers, Windows, Mac, Linux | Export templates: **Editor > Manage Export Templates** |
| Android | The Android tools. Godot 4.8 [can install them for you](04-android.md) |
| iPhone and iPad | [Xcode, on a new enough Mac](03-ios.md) |

## Look around

When Godot opens you see the **Project Manager**.

1. Click **Create**, type a name, and choose an empty folder.
2. Under **Renderer** choose **Compatibility**. It is the only one that works in browsers.
3. Click **Create** again. The editor opens.

| Part | What it is for |
|---|---|
| **Scene**, on the left | The parts of the scene you are working on |
| **FileSystem**, on the left | All files of the project |
| **The middle** | Where you see and move things, or write code |
| **Inspector**, on the right | The settings of the part you selected |
| **The bottom** | Messages, errors and the debugger |

Three words explain most of Godot:

- A **node** is one part with one job: a picture, a button, a sound, a timer.
- A **scene** is a group of nodes, saved as a file. A player, a menu and a level can each be a scene.
- A **signal** is a message from a node, such as "I was pressed". Your code can listen to it.

| Do this | Windows and Linux | Mac |
|---|---|---|
| Run the project | F5 | Cmd+B |
| Run only this scene | F6 | Cmd+R |
| Stop | F8 | Cmd+. |
| Search the built-in help | F1 | Option+Space |

## GDScript basics

GDScript is Godot's own language. It looks like Python: a tab at the start of a line shows what belongs together.

```gdscript
extends Node

const MAX_LIVES := 3            # Never changes.
var score := 0                  # Godot sees that this is a whole number.
var player_name: String = "Ada" # You can also write the type.
var items: Array[String] = ["key", "map"]


# Godot calls this once, when the node is ready.
func _ready() -> void:
	add_points(5)
	for item in items:
		print("You have a ", item)


func add_points(points: int) -> void:
	score += points
	if score >= 10:
		print(player_name, " wins")
	elif score > 0:
		print("Score: %d" % score)
```

| Write | Meaning |
|---|---|
| `extends Button` | This script adds to a button |
| `func name() -> void:` | A function that gives nothing back |
| `_ready()` | Runs once at the start |
| `_process(delta)` | Runs for every picture. `delta` is the time since the last one |
| `_physics_process(delta)` | Runs 60 times a second. For movement with collisions |
| `@export var speed := 200.0` | You can change it in the Inspector |
| `$Label` | The child node with the name Label |
| `%Label` | The same, anywhere in the scene, if you turned on **Access as Unique Name** |
| `button.pressed.connect(play)` | Call `play` when the button is pressed |

**Two traps.** `5 / 2` is `2`, because both numbers are whole. Write `5 / 2.0` for `2.5`. And a whole file must use tabs, or a whole file spaces: never both.

**Old lessons.** Many videos are about Godot 3, and their code does not run in Godot 4:

| Godot 3 | Godot 4 |
|---|---|
| `Sprite`, `KinematicBody2D`, `Spatial` | `Sprite2D`, `CharacterBody2D`, `Node3D` |
| `scene.instance()` | `scene.instantiate()` |
| `yield(...)` | `await ...` |
| `connect("pressed", self, "play")` | `pressed.connect(play)` |

The full list is in [Upgrading to Godot 4](https://docs.godotengine.org/en/stable/tutorials/migrating/upgrading_to_godot_4.html).

## Project 1: Five Taps

![](../assets/icons/circle-check.svg) **Run:** the tests, the Mac window and the browser version. [Details](22-tested.md#what-was-tested).

How fast can you tap five times? The first tap starts the clock and the fifth stops it.

![Five Taps in a browser: a grey button that fills the window, with the words Tap five times](../assets/screens/game-five-taps.jpg)

**The quick way:** in the Project Manager choose **Import**, and open `project.godot` in [`examples/01-five-taps`](examples/01-five-taps/). **To build it yourself:**

1. Create a project named `Five Taps` with the **Compatibility** renderer.
2. In the **Scene** dock choose **Other Node**. Search for `Button`, select it and click **Create**.
3. In the toolbar above the middle, open the anchor menu and choose **Full Rect**. The button now fills the screen.
4. In the Inspector, type `Tap five times` in **Text**. Set **Autowrap Mode** to **Word**. Under **Theme Overrides > Font Sizes**, set **Font Size** to 32.
5. Save the scene as `main.tscn`.
6. Right-click the button in the Scene dock and choose **Attach Script**. Name it `main.gd` and click **Create**.
7. Replace everything in the script with this:

```gdscript
extends Button

const TAPS_NEEDED := 5

var taps := 0
var started_at := 0


func _ready() -> void:
	pressed.connect(count_tap)
	grab_focus()  # Now the space bar and a controller work too.


func count_tap() -> void:
	if taps == 0:
		started_at = Time.get_ticks_msec()  # The first tap starts the clock.
	taps += 1
	if taps < TAPS_NEEDED:
		text = "%d of %d" % [taps, TAPS_NEEDED]
	else:
		var time := Time.get_ticks_msec() - started_at
		text = "Five taps in %d ms. Tap to play again." % time
		taps = 0
```

8. Run the project. Godot asks for a main scene: choose `main.tscn`.

After four taps you should see `4 of 5`. The fifth shows your time, and the sixth starts again at `1 of 5`.

**Why `get_ticks_msec`?** It counts milliseconds since the game started. The clock on the wall can change in the middle of a round, for example when the computer corrects its time. This one cannot.

**Try next:** keep the best time in a variable, ask for ten taps, or change the colour when the player beats the record. Then [put it in a browser](08-browser.md) and send a friend the link. The second game, with movement, sound and saving, is on [Game production](20-production.md).

## The other engines

![](../assets/icons/book-open.svg) **Not run.** These parts come from the linked official pages.

### Godot

![Godot](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/engine-godot.svg)

You keep everything you earn. You must [include Godot's licence text](https://godotengine.org/license/) with your game. A link to `godotengine.org/license` in the credits is enough. Godot has no long-term versions, so start a project with the newest stable one, and update small steps at a time. Make a copy or a Git commit first.

### Unity

![Unity](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/engine-unity.svg)

1. Install [Unity Hub](https://docs.unity.com/en-us/hub/install-hub), sign in, and add **Unity 6.7 LTS**. Add the modules for the devices you want.
2. In **Projects** choose **New project** and a template.
3. Learn in this order: C#, components, scenes, prefabs.

| | [Unity 6.7 needs](https://docs.unity.com/en-us/engine/6000.7/manual/get-started/install-and-upgrade/getting-started-installing-unity/system-requirements) |
|---|---|
| Windows | Windows 10 21H1 or newer, or Windows 11 21H2 or newer on Arm |
| Mac | macOS 13 or newer. Intel Macs still work, but Unity marks them as deprecated |
| Linux | Ubuntu 24.04 or 26.04 |
| Memory | 8 GB or more recommended |

**Price.** [Unity Personal](https://unity.com/products) is free for games and entertainment, while your money from the last 12 months [is not above US$200,000](https://unity.com/legal/editor-terms-of-service/software). If you work for a client, their money counts too. Pro costs US$210 a month, or from US$2,310 a year, and you need it for consoles.

### Unreal Engine

![Unreal Engine](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/engine-unreal.svg)

1. Install the [Epic Games Launcher](https://www.unrealengine.com/en-US/download) on Windows or a Mac, sign in, and install the engine. Linux has [its own download](https://dev.epicgames.com/documentation/unreal-engine/linux-development-quickstart-for-unreal-engine).
2. Choose **Games**, then **Third Person**, then **Blueprint**. Press **Play**.
3. Learn Blueprint first, then C++ if you need it.

| | Unreal 5.9 |
|---|---|
| [Windows](https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine) | Windows 10 22H2 at least. Recommended: Windows 11, 32 GB memory, a graphics card with 8 GB |
| [Mac](https://dev.epicgames.com/documentation/en-us/unreal-engine/macos-development-requirements-for-unreal-engine) | macOS 14.5 or newer, M1 or M2 at least depending on the features, M3 recommended. 16 GB memory at least, 32 GB recommended |
| [Linux](https://dev.epicgames.com/documentation/en-us/unreal-engine/linux-development-requirements-for-unreal-engine) | Ubuntu 22.04 and 32 GB memory recommended |

**Price.** [Free to start](https://www.unrealengine.com/en-US/license). You pay 5% of what one game earns above its first US$1 million, and sales in the Epic Games Store do not count. The [licence](https://www.unrealengine.com/eula/unreal) also has rules about reporting your sales, so read it before you sell anything.

### Phaser

![Phaser](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/engine-phaser.svg)

You need [Node.js and an editor](../web/01-setup.md). This makes a starter game:

```bash
npm create @phaserjs/game@latest
```

Phaser 4 is mostly for 2D. Many lessons are about Phaser 3, and [that code may not run](https://github.com/phaserjs/phaser) in Phaser 4.

### Babylon.js

![Babylon.js](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/engine-babylon.svg)

In a web project:

```bash
npm install babylonjs --save
```

Start with a camera, a light and one box, then test it on a real phone. The files on Babylon's own server are for learning only, so put your own copy next to a published game. For smaller downloads use the [`@babylonjs/core`](https://doc.babylonjs.com/setup/frameworkPackages/npmSupport/) package, and never mix the two.

---

[All pages](README.md) · Next: [Original PSP](02-psp.md)
