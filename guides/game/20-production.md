Previous: [Supercell](19-supercell.md) · [All pages](README.md) · Next: [Errors and next steps](21-help.md)

# ![Game production](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/20-production.svg)

A game is more than code. This page builds the second game, **Star Catcher**, the way a small team would: rules first, then the screen, then tests, versions and release.

**On this page:** [The plan](#the-plan) · [Build Star Catcher](#build-star-catcher) · [Test it](#test-it) · [Version control](#version-control) · [Art and sound](#art-and-sound) · [Who does what](#who-does-what) · [Before you release](#before-you-release)

## The plan

Write these four lines before you open the editor. If you cannot, the idea is still too big.

| Question | Star Catcher |
|---|---|
| What does the player do? | Move a basket left and right |
| What is the goal? | Catch as many falling stars as you can |
| How do you lose? | Miss three stars |
| Why play again? | To beat your best score |

A first game should take one screen and one rule. Add things only after a friend has played it.

## Build Star Catcher

![](../assets/icons/circle-check.svg) **Run:** the tests, the Mac window and the browser version. [Details](22-tested.md#what-was-tested).

| Start | Play |
|---|---|
| ![The start screen of Star Catcher, with a Start button and a sound switch](../assets/screens/game-star-catcher-start.jpg) | ![A yellow star falls towards a blue basket](../assets/screens/game-star-catcher-play.jpg) |

The finished project is in [`examples/02-star-catcher`](examples/02-star-catcher/). In Godot's Project Manager choose **Import** and open its `project.godot`. The code below shows only the important parts, and some of it is shortened. The complete code is in the files of the project.

| File | Its one job |
|---|---|
| [`rules.gd`](examples/02-star-catcher/rules.gd) | Score, lives and speed. It draws nothing |
| [`save_file.gd`](examples/02-star-catcher/save_file.gd) | Remembers the best score and the sound setting |
| [`main.gd`](examples/02-star-catcher/main.gd) | Moves things, draws them and listens to the player |
| [`main.tscn`](examples/02-star-catcher/main.tscn) | The scene: labels, buttons and two sounds |
| [`tests/test.gd`](examples/02-star-catcher/tests/test.gd) | Checks all of the above |

### 1. The rules

```gdscript
class_name Rules
extends RefCounted

const START_LIVES := 3
const START_SPEED := 180.0
const TOP_SPEED := 520.0

var score := 0
var lives := START_LIVES


func catch_star() -> void:
	if not is_over():
		score += 1


func miss_star() -> void:
	lives = maxi(lives - 1, 0)


func is_over() -> bool:
	return lives == 0


func star_speed() -> float:
	return minf(START_SPEED + score * 12.0, TOP_SPEED)
```

`class_name` gives the script a name, so other scripts can write `Rules.new()`. `RefCounted` is a plain object that Godot removes when nobody uses it any more. Because there is no drawing here, a test can check the rules in a moment.

### 2. Move things at the same speed everywhere

```gdscript
func _process(delta: float) -> void:
	if not playing:
		return
	move_basket(basket_x + Input.get_axis("ui_left", "ui_right") * BASKET_SPEED * delta)
	star.y += rules.star_speed() * delta
```

Godot calls `_process` once for every picture it draws. `delta` is the time since the last one, in seconds. Speed × `delta` gives the same movement on a slow phone and a fast computer. If you forget `delta`, the game runs twice as fast on a 120 Hz screen as on a 60 Hz screen.

`Input.get_axis` gives a number from -1 to 1. The built-in actions `ui_left` and `ui_right` already include the arrow keys and a controller.

### 3. Touch and mouse

```gdscript
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
	elif playing and (event is InputEventScreenDrag or event is InputEventScreenTouch or event is InputEventMouseMotion):
		move_basket(event.position.x)
```

`_unhandled_input` gets only what the buttons did not use. So a press on **Pause** does not also move the basket.

### 4. Pause when the player leaves

```gdscript
func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		if playing:
			toggle_pause()
```

A phone call or a click on another window should never cost a life.

### 5. Save the best score

```gdscript
func load_file() -> void:
	var file := ConfigFile.new()
	if file.load(path) != OK:
		return  # No file yet, or a damaged one. Keep the values above.
	var saved_best: Variant = file.get_value("game", "best", 0)
	if saved_best is int and saved_best >= 0:
		best = saved_best
```

The path starts with `user://`. That is a folder Godot makes for each game, and [the only one you can always write to](https://docs.godotengine.org/en/stable/tutorials/io/data_paths.html). `res://`, your project folder, is read-only in an exported game.

The code checks the type of what it reads. Players can edit the file, and files can break. Never trust a saved score for prizes or an online ranking: check those on a server.

### Your turn

Try one change at a time, and run the game after each:

1. Change `START_LIVES` to 5.
2. Make the basket narrower as the score grows.
3. Add a red star that costs a life when you catch it. Put the rule in `rules.gd`, and write a test for it first.

## Test it

Run this inside the project folder. `godot` stands for the place where your Godot program is. On a Mac that is usually `/Applications/Godot.app/Contents/MacOS/Godot`.

```bash
godot --headless --path . --import
```

```bash
godot --headless --path . --script res://tests/test.gd
```

The first command reads the sounds and class names. You need it once after you download the project. After a line with Godot's version, each check of the second should start with `PASS`, and the last line should say `All tests passed.` The test of Five Taps ends after its eight `PASS` lines.

Tests cannot tell you if a game is fun, so also do this:

- Give it to someone who has never seen it. Say nothing, and watch where they stop.
- Play with only a keyboard, then only a controller, then only touch.
- Turn the sound off. Can you still tell what happens?
- Leave in the middle of a round, and come back.
- Play on the slowest device you want to support.

**Find what is slow.** Run the game from the editor and open **Debugger**, then **Profiler** or **Monitors**. A game at 60 pictures a second has about 16.7 milliseconds for each one. Measure, change one thing, and measure again. See [Godot's debugging tools](https://docs.godotengine.org/en/stable/tutorials/scripting/debug/overview_of_debugging_tools.html).

## Version control

**Git** keeps every version of your project, so you can always go back. New to it? The web guide shows how to [install and set it up](../web/01-setup.md).

1. Make a `.gitignore` file in the project folder, with two lines. If Godot already made this file, open it and add the line that is missing. `.godot/` holds files that Godot makes again by itself, and can hold passwords for exporting. `build/` holds finished games.

```
.godot/
build/
```

2. Save the first version:

```bash
git init
```

```bash
git add .
```

```bash
git commit -m "First playable version"
```

3. Make a new commit each time something works. Write what changed: "Add pause", not "update".

| File | In Git? |
|---|---|
| `.gd`, `.tscn`, `project.godot`, pictures and sounds | Yes |
| `.uid` and `.import` files | Yes. Godot uses them to find files after you move or rename them |
| `export_presets.cfg` | Yes. It holds [no passwords](https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html) in Godot 4.8 |
| `.godot/`, exported games, key files | No |

**Large files.** GitHub [warns at 50 MB and refuses files over 100 MB](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github). [Git LFS](https://git-lfs.com/) keeps large pictures, sounds and models outside the normal history. A free GitHub account has [10 GB of space and 10 GB of downloads](https://docs.github.com/en/billing/concepts/product-billing/git-lfs) for it. A small 2D game does not need it.

## Art and sound

Star Catcher has no picture files. The basket and star are drawn by code, and its two sounds are simple tones made with a small Python script. That is enough to find out if a game is fun.

When you want real art, these sites are a good start:

| Site | Has | Licence |
|---|---|---|
| [Kenney](https://kenney.nl/support) | Pictures, 3D models, sounds | CC0: use them freely, also in a game you sell. No credit needed |
| [OpenGameArt](https://opengameart.org/content/faq) | Pictures, music, sounds | Different for each file. Read it |
| [Freesound](https://freesound.org/help/faq/) | Sounds | CC0, CC BY (name the maker), or CC BY-NC (**not** in a game that earns money) |

Keep a file named `CREDITS.md`. For each picture, sound and font, write the name, the maker, the link and the licence, on the day you download it. Looking for them a year later takes days.

"Free download" does not mean that you may use it in a game. No licence means no permission. Fan art of a known game or film belongs to its owner, even if you drew it.

## Who does what

One person can do all of this. It still helps to see the jobs, and to finish one before you start the next.

| Job | First thing to make | It is done when |
|---|---|---|
| Game design | One rule, one goal, one way to lose | Somebody else can explain a round |
| Programming | Input, score and restart | A new round never keeps the old score |
| Controls | Keyboard, touch and controller | One press does one thing |
| Screens and access | Menus that work without a mouse | A player can finish with no sound, and without telling colours apart |
| Art | A few pictures in one style | Each has a licence and loads on the slowest device |
| Sound | Two or three effects and a switch | The game still makes sense when muted |
| Saving | Best score and settings | A missing or broken file does not stop the game |
| Online play | A server that counts the points | A cheating player cannot change the score |
| Speed | One heavy test scene | You measured before and after each change |
| Testing | A short list to play through | A new install and an update both pass |
| Helping players | One address for questions | You could repeat a reported problem, and fixed it |

Leave online play for a later game. It is much more work than it looks.

## Before you release

- [ ] The game starts on a computer without Godot.
- [ ] The first round makes sense without explanation.
- [ ] It works with every control the store page promises.
- [ ] Sound can be turned off, and text is easy to read.
- [ ] It pauses when the player leaves.
- [ ] The score survives closing, and survives an update.
- [ ] A missing or broken save file does not crash it.
- [ ] Every picture, sound and font is in `CREDITS.md`.
- [ ] Godot's licence, or a link to it, is in the credits.
- [ ] The store pictures show the real game.
- [ ] There is an address for problems, and you kept the old version in case the new one fails.

**Next:** [Browser games](08-browser.md) shows how to export it, and [itch.io](15-itch-io.md) how to publish it for free.

---

Previous: [Supercell](19-supercell.md) · [All pages](README.md) · Next: [Errors and next steps](21-help.md)
