Previous: [Browser games](08-browser.md) · [All pages](README.md) · Next: [PlayStation](10-playstation.md)

# ![Steam Deck](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/09-steam-deck.svg)

Make your game work well on a small screen with a controller. What you do here also helps on every other device.

![](../assets/icons/book-open.svg) **Not run.** This page comes from the linked official pages. I do not have a Steam Deck.

**On this page:** [What it is](#what-it-is) · [Which version of your game?](#which-version-of-your-game) · [What Valve checks](#what-valve-checks) · [Test on a Deck](#test-on-a-deck) · [Test without a Deck](#test-without-a-deck) · [Your checklist](#your-checklist)

## What it is

The Steam Deck is a small PC in your hands. It runs **SteamOS**, a Linux system, and most games come from [Steam](13-steam.md). Valve also sells two other devices with SteamOS:

| Device | Screen and target | US price |
|---|---|---|
| Steam Deck OLED | 1280 × 800, playable at 30 pictures a second | [US$789 or 949](https://store.steampowered.com/news/group/45479024/view/672869045073085538) |
| [Steam Machine](https://store.steampowered.com/hardware/steammachine), a small PC for the TV | 1080p at 30 | [US$1,049 or 1,349](https://steamcommunity.com/groups/steam_hardware/announcements/detail/685257114654870246) |
| Steam Frame, a VR headset | [1280 × 720 at 30 for normal games](https://partner.steamgames.com/doc/steamhardware/steamframe/compat) | [US$1,059 or 1,299](https://steamcommunity.com/groups/steam_hardware/announcements/detail/692020124159311888) |

Prices were announced in 2026, and are not the same in every country. You do not have to buy one to begin.

## Which version of your game?

| Version | How it runs |
|---|---|
| [Linux](07-linux.md) `x86_64` | Directly |
| [Windows](05-windows.md) `x86_64` | Through **Proton**, which runs Windows games on Linux |

Start with one of them, and make it good. If you upload both, [Valve tests the Linux one first](https://partner.steamgames.com/doc/steamhardware/compat?l=english). Some systems against cheating need extra setup with Proton, and those that work deep inside Windows [do not work at all](https://partner.steamgames.com/doc/steamdeck/proton).

## What Valve checks

Valve gives each game one of four labels:

| Label | Meaning |
|---|---|
| **Verified** | Everything works without changes |
| **Playable** | It works, but the player may have to do something by hand |
| **Unsupported** | It does not work |
| **Unknown** | Not checked yet |

For **Verified**, the [rules](https://partner.steamgames.com/doc/steamhardware/compat?l=english) ask for this:

- **Controller:** the player can reach everything with the normal buttons, without changing settings.
- **Icons:** the pictures on screen match the controller in use. Never show only "Press Enter".
- **Typing:** if the player must write a name, a keyboard on the screen opens.
- **Picture:** the game supports 1280 × 800 or 1280 × 720.
- **Text:** you can read it from 30 cm. No letter is lower than 9 pixels. Aim for 12.
- **Speed:** at least 30 pictures a second with the first settings.
- **No warnings** that the system is not supported. A launcher must follow the same rules.

A game that is Verified on the Deck is also Verified on the Steam Machine. A bad label does not remove your game from Steam.

## Test on a Deck

Any normal Steam Deck [can be used for development](https://partner.steamgames.com/doc/steamdeck/faq). There is no special model.

1. Install **SteamOS Devkit Client** on your PC.
2. On the Deck, open **Settings > System** and turn on **Developer Mode**.
3. Open **Settings > Developer**, and choose **Pair new host**. Both devices must be in the same network. On the PC, click **Register** next to your Deck. Then approve it on the Deck. For a Windows version, first install and start any other Windows game from Steam on the Deck, so that Proton is there.
4. [Upload your game](https://partner.steamgames.com/doc/steamhardware/loadgames). It appears in the library as **Devkit Game**.

## Test without a Deck

| Way | What it can show |
|---|---|
| Play with a controller, in a window of 1280 × 800 | Menus, icons and text size |
| A PC with Linux and Steam | If Proton can run your Windows version |
| [SteamOS on another handheld or PC](https://help.steampowered.com/en/faqs/view/65B4-2AA3-5F37-4227) | Most of it. **Installing it deletes everything on that device** |
| A virtual machine | Only the menus. Not the speed |
| A friend with a Deck | The real thing |

To set the size in Godot, open **Project Settings > Display > Window**, and set **Window Width Override** to 1280 and **Window Height Override** to 800.

## Your checklist

Put the keyboard and mouse away. Then:

1. Start the game, and turn the sound down in its menu.
2. Play a round, save, go back to the menu and close it.
3. Do it again, but press the power button in the middle of a round, and wake the device after a minute.
4. Do it again without internet.
5. Play for 30 minutes. Watch the battery and listen to the fan.

Steps 3 to 5 are not in Valve's rules, but players notice them first.

---

Previous: [Browser games](08-browser.md) · [All pages](README.md) · Next: [PlayStation](10-playstation.md)
