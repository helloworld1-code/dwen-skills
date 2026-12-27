Previous: [PlayStation](10-playstation.md) · [All pages](README.md) · Next: [Nintendo Switch](12-nintendo-switch.md)

# ![Xbox](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/11-xbox.svg)

Microsoft lets you learn on a normal Xbox, and has a program for small studios that want to sell games.

![](../assets/icons/book-open.svg) **Not run.** This page comes from the linked official pages.

**On this page:** [Two different ways](#two-different-ways) · [Developer Mode](#developer-mode) · [ID@Xbox](#idxbox) · [Engines](#engines) · [Get your game ready](#get-your-game-ready)

## Two different ways

They have similar names, but they are not the same:

| | Developer Mode | ID@Xbox |
|---|---|---|
| For | Learning and trying | Selling a game |
| Who | Anyone with a Microsoft app developer account | Studios that Microsoft accepted |
| Kind of game | UWP, an older type of Windows app | A real console game, made with the GDK |
| Can you sell it? | **No.** The Xbox store [no longer accepts UWP games](https://learn.microsoft.com/en-us/windows/uwp/xbox-apps/frequently-asked-questions) | Yes, after Microsoft's tests |
| Normal Xbox as test device? | Yes | Yes, [new since December 2026](https://news.xbox.com/en-us/2026/12/02/making-easier-build-and-ship-games-xbox/) |

## Developer Mode

1. Open a [Microsoft developer account](https://learn.microsoft.com/en-us/windows/apps/publish/partner-center/open-a-developer-account). Microsoft says it is free if you start at `storedeveloper.microsoft.com`.
2. On an Xbox One, Series X or Series S, install the app **Xbox Dev Mode** and [follow its steps](https://learn.microsoft.com/en-us/windows/uwp/xbox-apps/devkit-activation).
3. The console restarts in Developer Mode.

**Know this first.** You cannot play your normal games in this mode. You can switch back. Each account can activate only a limited number of consoles. Microsoft has put these documents in its archive, so do not build a business on them. Godot 4.8 [has no UWP version](https://github.com/godotengine/godot/tree/4.8-stable/platform).

## ID@Xbox

Since [December 2, 2026](https://news.xbox.com/en-us/2026/12/02/making-easier-build-and-ship-games-xbox/), Microsoft no longer has to approve your idea first. You still go through [these steps](https://docs.xbox.com/home/onboarding):

1. Make a Microsoft account only for this.
2. Register as a partner, and sign the agreement to keep secrets. It usually arrives in about 20 minutes.
3. Join Partner Center and prove who you are. Have your papers ready: step 2 already asks for a **legal business name and an address**, and step 4 asks for a **business number**, such as a tax ID.
4. Apply to ID@Xbox and describe your game.
5. Sign the agreements for publishing.

You must be 18 or older. A parent or guardian [can start for a younger person](https://developer.microsoft.com/en-US/games/publish). The public pages do not say if a person without a business is accepted. Ask before you register a company only for this.

**Then you can use a normal Xbox for development.** Microsoft calls it [XRAD](https://docs.xbox.com/home/setup-install/retail-console-dev-kits). It is only for members of ID@Xbox, and can do less than a special developer console. With **Xbox Playtest** you can let up to 10,000 people try the game before it is finished.

## Engines

| Engine | For Xbox |
|---|---|
| Godot | Free console versions are [planned for 2027](https://godotengine.org/article/godot-foundation-receives-donation-of-console-porting-technology-from-w4-games), for accepted developers. Until then ask a company on [Godot's list](https://godotengine.org/consoles/). Some do the work for you, others offer a console version that you use yourself, after the console maker accepted you |
| Unity | [Approval and a paid plan](https://unity.com/solutions/console) |
| Unreal | [Approval from Microsoft, then from Epic](https://dev.epicgames.com/community/learning/knowledge-base/B9xk/getting-started-with-console-development-for-unreal-engine-and-epic-online-services) |

## Get your game ready

- Build a good [Windows version](05-windows.md) first. It is the closest thing to an Xbox that you can test at home.
- Play it with an Xbox controller, from a sofa, on a TV.
- Test two players: which controller belongs to whom, and what happens when one disconnects?
- The Series S is weaker than the Series X. Plan for the weaker one.
- Prepare the [age rating](10-playstation.md#age-ratings).

---

Previous: [PlayStation](10-playstation.md) · [All pages](README.md) · Next: [Nintendo Switch](12-nintendo-switch.md)
