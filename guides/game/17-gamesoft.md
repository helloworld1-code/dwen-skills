Previous: [NetEase Games](16-netease.md) · [All pages](README.md) · Next: [Gameloft](18-gameloft.md)

# ![Gamesoft](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/17-gamesoft.svg)

A small studio with one known puzzle game on Steam. Learn how one clear idea can carry a game, then build a puzzle room of your own.

**This is a study, not a partnership.** Gamesoft did not write or approve this page.

**On this page:** [What is public](#what-is-public) · [What you can learn](#what-you-can-learn) · [Practice: a room with two gravities](#practice-a-room-with-two-gravities) · [Show your work](#show-your-work)

## What is public

[Steam](https://store.steampowered.com/app/509210/Clockwork/) names Gamesoft as developer and publisher of *Clockwork*, a puzzle and platform game from October 10, 2016. In it, the player controls time. The page names the company Gamesoft PTY LTD.

**Not known:** which engine it used, if the studio is still active, and if it looks for people. More than one company has a name like this. This page is only about the one on that Steam page.

## What you can learn

A puzzle game needs **one** idea that the player can use in many ways. Not ten ideas used once.

## Practice: a room with two gravities

This is my own exercise. It is not how *Clockwork* works. The player presses one button, and gravity turns around: the ceiling becomes the floor.

1. In a new 2D scene, add a `CharacterBody2D` with a `Sprite2D` and a `CollisionShape2D`.
2. Add a floor and a ceiling: two `StaticBody2D` nodes, each with a `CollisionShape2D`.
3. Attach this script to the player:

```gdscript
extends CharacterBody2D

const SPEED := 220.0
const GRAVITY := 900.0

var pull := 1.0  # 1 is down, -1 is up.


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		pull = -pull
		up_direction = Vector2(0, -pull)  # Tells Godot which side is the floor.
	velocity.x = Input.get_axis("ui_left", "ui_right") * SPEED
	velocity.y += GRAVITY * pull * delta
	move_and_slide()
```

![](../assets/icons/circle-check.svg) **Run:** this script. The player fell, turned gravity around, and landed on the ceiling.

`is_on_floor()` is in the `if`, so the player can turn gravity only while standing. Take it out, and the game becomes a different one. Try both.

Then make rooms:

| Room | What it teaches |
|---|---|
| 1 | Nothing dangerous. The only way on is over the ceiling, so the player finds the button |
| 2 | The same, with something dangerous on the floor |
| 3 | Turn at the right moment |
| 4 | The rule in a new way, for example with a box that also falls up |

Do not write how it works on the screen. If the room needs a text, change the room. Starting again must take less than a second.

## Show your work

- A first try, a mistake, the quick restart, and the solution.
- Two rooms that use the same rule in different ways.
- What a new player said when you asked: "Why did that work?"

---

Previous: [NetEase Games](16-netease.md) · [All pages](README.md) · Next: [Gameloft](18-gameloft.md)
