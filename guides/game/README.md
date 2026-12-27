# ![Game development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/game-title.svg)

Make two small games with Godot, play them in a browser, and learn how to bring a game to phones, computers, consoles and stores.

**Last checked:** December 26, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free

**This is an independent guide.** It is not connected to or approved by any engine, console maker, store or studio named here.

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this. [What was tested](22-tested.md#what-was-tested) says where.
- ![](../assets/icons/book-open.svg) **Not run:** written from the linked official pages, but not tried here.

**Please know this first:** the two example games were tested on one Mac with an Intel processor, as Mac windows and in one browser. The other platforms were checked only against official pages. If something fails, look at [Errors](21-help.md) and please open an issue.

## Start here

1. Read [Game engines](01-engines.md), install Godot, and build **Five Taps**.
2. Put it on a web page with [Browser games](08-browser.md), and share it on [itch.io](15-itch-io.md).
3. Build **Star Catcher** in [Game production](20-production.md).
4. Then open only the pages for the devices you want.

## Which path is yours?

| Your device | Can you make games on it? | Easiest first release |
|---|---|---|
| Windows 10 or 11 PC | Yes, for browsers, Windows, Linux and Android | Browser |
| Mac with Apple silicon | Yes, for all of these and also iPhone | Browser |
| Mac with Intel | Yes, but not with the newest Xcode for iPhone | Browser |
| Linux PC | Yes, for browsers, Linux, Windows and Android | Browser |
| Raspberry Pi 4 or 5 | Small 2D games | Browser |
| Chromebook, Android tablet | With Godot's experimental Android editor | Browser |
| iPad, or only a browser | Try things in the [web editor](https://editor.godotengine.org/releases/latest/). It cannot export | None from this device |

More about each one, and its limits, is in [Your computer](01-engines.md#your-computer).

## Where can the game be played?

| Goal | What you need | Cost | Hard? |
|---|---|---|---|
| [Browser](08-browser.md) | Godot | Free | Easy |
| [Windows](05-windows.md), [Linux](07-linux.md) | Godot, and a PC to test on | Free. A Windows signature costs extra | Easy |
| [Android](04-android.md) | Godot and Android tools | Free. Google Play: US$25 once | Medium |
| [Mac](06-macos.md) | Godot, and a Mac to test on | Free. Without a warning for players: US$99 a year | Medium |
| [iPhone and iPad](03-ios.md) | A new enough Mac and Xcode | Free on your own device. App Store: US$99 a year | Medium |
| [Steam Deck](09-steam-deck.md) | A game that works with a controller | See [Steam](13-steam.md) | Medium |
| [PlayStation](10-playstation.md), [Xbox](11-xbox.md), [Nintendo Switch](12-nintendo-switch.md) | Approval from the maker first | Often shown only after approval | Hard |
| [Original PSP](02-psp.md) | C and community tools | Free. A hobby only | Hard |

## Pages

**Start**

| | Page | What is in it |
|---|---|---|
| 1 | [Game engines](01-engines.md) | Choose an engine, install it, learn GDScript, and build Five Taps |

**Devices**

| | Page | What is in it |
|---|---|---|
| 2 | [Original PSP](02-psp.md) | A small program in C with community tools |
| 3 | [iOS and iPadOS](03-ios.md) | Xcode, your iPhone, TestFlight and the App Store |
| 4 | [Android](04-android.md) | Your phone, the AAB file and Google Play |
| 5 | [Windows](05-windows.md) | The .exe, the blue warning and signatures |
| 6 | [macOS](06-macos.md) | Intel and Apple silicon, signing and notarization |
| 7 | [Linux and Arch Linux](07-linux.md) | Files for each processor, Arch, and common problems |
| 8 | [Browser games](08-browser.md) | Export, test and publish a web game |
| 9 | [Steam Deck](09-steam-deck.md) | Controller, small screen and Valve's checks |
| 10 | [PlayStation](10-playstation.md) | How to ask for access |
| 11 | [Xbox](11-xbox.md) | Developer Mode and ID@Xbox |
| 12 | [Nintendo Switch](12-nintendo-switch.md) | The developer portal and its steps |

**Stores**

| | Page | What is in it |
|---|---|---|
| 13 | [Steam](13-steam.md) | Fee, store page, builds, updates and dates |
| 14 | [Epic Games Store](14-epic-games-store.md) | Fee, share and rules |
| 15 | [itch.io](15-itch-io.md) | Publish a browser game for free |

**Learn from studios**

| | Page | Practice project |
|---|---|---|
| 16 | [NetEase Games](16-netease.md) | An online arena for two |
| 17 | [Gamesoft](17-gamesoft.md) | A puzzle room with two directions of gravity |
| 18 | [Gameloft](18-gameloft.md) | A time trial for phone and computer |
| 19 | [Supercell](19-supercell.md) | A very short strategy match |

**Finish it**

| | Page | What is in it |
|---|---|---|
| 20 | [Game production](20-production.md) | Build Star Catcher, test it, use Git, and prepare a release |
| 21 | [Errors and next steps](21-help.md) | Fixes for common errors, and what to learn after this |
| 22 | [What was tested, and sources](22-tested.md) | What was run, what was not, and the official pages used |

## What you will make

| Five Taps | Star Catcher |
|---|---|
| ![A grey button that fills the window, with the words Tap five times](../assets/screens/game-five-taps.jpg) | ![A yellow star falls towards a blue basket](../assets/screens/game-star-catcher-play.jpg) |
| How fast can you tap five times? | Catch falling stars, faster and faster, and beat your record |
| [Build it](01-engines.md#project-1-five-taps) | [Open and change it](20-production.md#build-star-catcher) |

The finished projects are in [`examples/`](examples/).

---

**Banners.** Each logo or product icon only names the product the page is about. No sponsor or partner is meant. Where a logo is shown, it belongs to its owner.

Godot logo © 2017 Andrea Calabró, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Git logo by Jason Long and HTML5 logo by W3C, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/). Babylon.js logo by the Babylon.js contributors, [CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/). The Android robot is reproduced or modified from work created and shared by Google and used according to terms described in the [Creative Commons](https://creativecommons.org/licenses/by/3.0/) 3.0 Attribution License. Icons on pages 16 to 19, 21 and 22 are from [Lucide](https://lucide.dev/).

Android is a trademark of Google LLC. Apple, iOS, macOS, Metal, TestFlight and Xcode are trademarks of Apple Inc. Windows and Xbox are trademarks of Microsoft. PlayStation and PSP are trademarks of Sony Interactive Entertainment. Nintendo Switch is a trademark of Nintendo. Steam and Steam Deck are trademarks of Valve Corporation. Linux® is the registered trademark of Linus Torvalds in the U.S. and other countries. Unity is a trademark of Unity Technologies. Unreal and Epic Games are trademarks of Epic Games, Inc. All other names belong to their owners.
