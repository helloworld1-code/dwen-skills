Previous: [Gamesoft](17-gamesoft.md) · [All pages](README.md) · Next: [Supercell](19-supercell.md)

# ![Gameloft](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/18-gameloft.svg)

A studio group known for phone games, with racing games that run on many devices. Learn how one game can fit a phone and a computer, then build a small race.

**This is a study, not a partnership.** Gameloft did not write or approve this page.

**On this page:** [What is public](#what-is-public) · [What you can learn](#what-you-can-learn) · [Practice: a time trial](#practice-a-time-trial) · [Show your work](#show-your-work)

## What is public

- Gameloft has [made phone games since 2000](https://www.gameloft.com/about-us), in studios in several countries. It is [a Vivendi company](https://www.gameloft.com/newsroom/asphalt-legends-imsa-endurance-mode-spotlight).
- Players of *Asphalt Legends* on different devices [race against each other](https://www.gameloft.com/newsroom/asphalt-legends-imsa-endurance-mode-spotlight). The same page speaks of an improved engine of its own.
- Open jobs are on its [careers page](https://www.gameloft.com/careers).

**Not known:** a way to use that engine yourself, or a general program to send in your game. Its name and logo are trademarks.

## What you can learn

A phone and a computer have different controls and different power. The **rules** must still be the same, or players cannot race fairly.

## Practice: a time trial

One small track of your own, seen from above, with three checkpoints. Drive alone against the clock. No real cars, brands or tracks: they belong to somebody.

1. Draw the track, and a car as a simple shape.
2. Make two actions, `steer_left` and `steer_right`, in **Input Map**. Add keys and a controller. For touch, use the left and right half of the screen.
3. Put an `Area2D` on the finish line and on each checkpoint. Give them the numbers 0, 1 and 2.
4. Count laps with this script:

```gdscript
class_name LapTimer
extends RefCounted

const CHECKPOINTS := 3  # 0 is the finish line.

var next := 0
var lap_started_at := -1


# Returns the lap time in milliseconds, or -1 if no lap was finished.
func pass_checkpoint(number: int, now_ms: int) -> int:
	if number != next:
		return -1  # Wrong order: a shortcut, or driving backwards.
	next = (next + 1) % CHECKPOINTS
	if number != 0:
		return -1
	var lap := -1 if lap_started_at < 0 else now_ms - lap_started_at
	lap_started_at = now_ms
	return lap
```

![](../assets/icons/circle-check.svg) **Run:** this script, with short tests. ![](../assets/icons/book-open.svg) **Not run:** a full racing game.

A checkpoint counts only in the right order, so nobody can turn around at the start and win.

5. Pause when a phone call comes in, and show 3, 2, 1 before the race goes on.
6. Add a setting **Simple graphics**, without shadows and particles, for older phones.
7. Measure the time for each picture on your slowest device, in the busiest corner. Change one thing, and measure again.

## Show your work

- The same track on a phone and on a computer, next to each other.
- One lap where you tried to cheat, and the game did not count it.
- What was slow, what you changed, and the numbers before and after.

---

Previous: [Gamesoft](17-gamesoft.md) · [All pages](README.md) · Next: [Supercell](19-supercell.md)
