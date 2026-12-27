Previous: [Gameloft](18-gameloft.md) · [All pages](README.md) · Next: [Game production](20-production.md)

# ![Supercell](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/19-supercell.svg)

A studio known for phone games with short matches. Learn how to make a small choice interesting, then build a match that takes two minutes.

**This is a study, not a partnership.** Supercell did not write or approve this page.

**On this page:** [What is public](#what-is-public) · [What you can learn](#what-you-can-learn) · [Practice: a very short strategy match](#practice-a-very-short-strategy-match) · [Show your work](#show-your-work)

## What is public

- Supercell was [founded in 2010](https://supercell.com/en/about-us/) and has teams in Helsinki, London, Shanghai, Seoul and San Francisco.
- It says that [its games run on Titan](https://outreach.supercell.com/game-tech-landing-page), an engine of its own.
- A job for a new project, R.I.S.E, [asks for Unreal Engine and C++](https://supercell.com/en/careers/senior-client-programmer-project-rise/bdc0c3c3-f381-48c7-bcb1-101cc21b1466/). So not every team works with the same tools.
- It also [puts money into other studios](https://investments.supercell.com/investments/).

**Not known:** a public download of Titan, or a promise of money for anyone who asks.

**Be careful with fan games.** Its [Fan Content Policy](https://supercell.com/en/fan-content-policy/) allows some fan work, such as guides and videos, if you do not charge for it. Adverts, donations and coaching are the exceptions. It does **not** allow games with its characters, not even free ones.

## What you can learn

Short matches need choices that are easy to see and hard to make. "Attack now, or save for something stronger?" is enough for a whole game.

## Practice: a very short strategy match

A board of 3 × 5 fields. Each player has energy that grows by one each turn, and two actions with your own names:

| Action | Costs | Does |
|---|---|---|
| Scout | 1 | Moves one field, and is weak |
| Tower | 3 | Stays where it is, and is strong |

Who reaches the other side first wins.

1. Play it on **paper** with a friend. Change the numbers until both actions are useful.
2. Build it for one player against a simple computer that picks a random legal move.
3. Ask players: "What would you do differently next time?" If they have no answer, the choice is not interesting yet.
4. Change **one** number, play ten matches, and write down who won.
5. Add a reward after each match. Think of a phone that loses its connection and asks twice:

```gdscript
class_name Rewards
extends RefCounted

var coins := 0
var claimed: Dictionary[String, bool] = {}


# Asking twice for the same match gives the coins only once.
func claim(match_id: String, amount: int) -> bool:
	if amount <= 0 or claimed.has(match_id):
		return false
	claimed[match_id] = true
	coins += amount
	return true
```

![](../assets/icons/circle-check.svg) **Run:** this script, with short tests. ![](../assets/icons/book-open.svg) **Not run:** a full strategy game.

In an online game this list lives on the server, not on the phone.

6. Only now think about playing online. Read the [arena practice](16-netease.md#practice-an-arena-for-two) first.

**Paid random boxes** bring strict rules. [Apple](https://developer.apple.com/app-store/review/guidelines/) and [Google](https://support.google.com/googleplay/android-developer/answer/9858738?hl=en) want you to show the chances before the player pays, and in Europe [PEGI gives such games at least a 16](https://pegi.info/what-do-the-labels-mean) since June 2026. Leave them out.

## Show your work

- One full match, without talking over it.
- Your table of ten matches before and after you changed a number.
- The moment when the game is asked twice for a reward, and gives it once.

---

Previous: [Gameloft](18-gameloft.md) · [All pages](README.md) · Next: [Game production](20-production.md)
