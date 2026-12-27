Previous: [itch.io](15-itch-io.md) · [All pages](README.md) · Next: [Gamesoft](17-gamesoft.md)

# ![NetEase Games](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/16-netease.svg)

A very large studio group that makes many online games. Learn from its public talks, then build a tiny online game of your own.

**This is a study, not a partnership.** NetEase Games did not write or approve this page.

**On this page:** [What is public](#what-is-public) · [What you can learn](#what-you-can-learn) · [Practice: an arena for two](#practice-an-arena-for-two) · [Show your work](#show-your-work)

## What is public

- NetEase Games is the part of [NetEase, Inc.](https://www.neteasegames.com/about/) that makes and publishes online games.
- At the Game Developers Conference in 2025 its teams [explained their work](https://www.neteasegames.com/news/Corporate/20250312/37075_1218433.html): a changed drawing system in Unreal Engine for *Marvel Rivals*, and the light in the 16 × 16 km world of *Once Human*.

**Not known:** one engine for all its games. Different teams use different tools.

**Its names and logos** are trademarks. The [terms of use](https://protocol.unisdk.easebar.com/release/latest_v487.html) give no right to use them. That is why the banner shows a simple icon.

## What you can learn

Large teams change an engine only where their game needs it. You can do the same in small: use the normal tools, measure, and improve the one thing that is too slow.

## Practice: an arena for two

One room, two players, one goal in the middle. Who touches the goal gets a point. First to five wins. Use your own name, art and rules.

Build it in this order:

1. **On one computer.** Two players on one keyboard. Make it fun now, because online play will not.
2. **Rules on their own.** Put the points in a script that knows nothing about pictures.
3. **A server.** Use Godot's [multiplayer tools](https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html). A player's game only says "I moved here". The server decides about points.
4. **A bad connection.** Add a delay of 200 milliseconds on purpose. Is it still fair?
5. **A lost connection.** Close one game in the middle of a point, and join again. Both must show the same score.

The most important idea is **never believe the player's game**. This rule belongs on the server:

```gdscript
class_name ArenaScore
extends RefCounted

const WAIT_MS := 1000  # One point a second at most.
const POINTS_TO_WIN := 5

var points := {1: 0, 2: 0}
var last_point_at := -WAIT_MS


# The server calls this. "touching" is what the server sees, not what the player says.
func try_point(player: int, touching: bool, now_ms: int) -> bool:
	if not points.has(player) or not touching or winner() != 0:
		return false
	if now_ms - last_point_at < WAIT_MS:
		return false
	last_point_at = now_ms
	points[player] += 1
	return true


func winner() -> int:
	for player: int in points:
		if points[player] >= POINTS_TO_WIN:
			return player
	return 0
```

![](../assets/icons/circle-check.svg) **Run:** this script, with short tests. ![](../assets/icons/book-open.svg) **Not run:** a real online game.

## Show your work

- One video with both screens next to each other for a full match.
- The moment when one player loses the connection and comes back.
- Half a page: one problem where both sides showed something different, why, and how you fixed it.

---

Previous: [itch.io](15-itch-io.md) · [All pages](README.md) · Next: [Gamesoft](17-gamesoft.md)
