Previous: [Errors and next steps](21-help.md) · [All pages](README.md)

# ![What was tested](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/22-tested.svg)

What ran, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Not tested](#not-tested) · [Known limits](#known-limits) · [Official sources](#official-sources)

## What was tested

On December 26, 2026, with Godot 4.8 (`4.8.stable.official.6b1d9928d`) on a 2017 MacBook Pro with an Intel processor, Intel Iris Plus Graphics 640 and macOS 15:

| Check | Five Taps | Star Catcher |
|---|---|---|
| Automatic tests | 8 of 8 passed | 15 of 15 passed |
| Opens as a Mac window from Godot | Yes, no errors | Yes, no errors |
| Export for the web, with Thread Support off | Yes | Yes |
| Played in a browser based on Chromium | Mouse and space bar | Mouse, arrow keys, Enter and Esc |
| Shown at the size of a phone screen | | Yes, but with a mouse, not a finger |

In the browser I also paused Star Catcher and went on, lost a round, loaded the page again, and the best score was still there.

I exported Star Catcher as a Mac app for Intel (`x86_64`), with Godot's built-in ad-hoc signature. The app opened on the same Mac without errors. It was not notarized, and I did not test it on another Mac.

I also exported Star Catcher for Windows and for Linux (both `x86_64`) without errors. That shows the export works. It does not show that the game runs there: I had no Windows or Linux computer to start it on.

The short scripts on pages 16 to 19 passed their checks in Godot.

The error messages about code and exporting in [Errors](21-help.md) were made on purpose with Godot 4.8 and copied from it, when they are written `like this`.

**To run the tests yourself,** see [Test it](20-production.md#test-it). For Five Taps the last part is `res://test.gd`.

## Not tested

- Any iPhone, iPad, Android device, Steam Deck, PSP or console.
- The games on a real Windows or Linux computer, or on a Mac with Apple silicon.
- Safari, Firefox and real phone browsers.
- A real finger on a touch screen, and a real controller.
- Whether the sounds are nice to hear. The tests only show that playing them gives no error.
- Signing with a paid certificate, notarization, any upload, any payment and any store.
- The commands for PSP, Android, Linux packages, Unity, Unreal, Phaser and Babylon.js.
- Anything behind a login or a secrecy agreement.

## Known limits

- Star Catcher has black bars when the window has another shape. That keeps the round fair on every screen. Five Taps fills the whole window.
- A web game made with Godot is large: the engine alone is about 32 MB before it is made smaller for sending.
- Star Catcher has no online ranking, because scores saved on the player's device can be changed.

## Official sources

Each page links its sources next to the text they support. These are the main ones:

- [Godot documentation](https://docs.godotengine.org/en/stable/), [Godot 4.8](https://godotengine.org/releases/4.8/) and its [licence](https://godotengine.org/license/)
- [Unity plans](https://unity.com/products) and [Unity requirements](https://docs.unity.com/en-us/engine/6000.7/manual/get-started/install-and-upgrade/getting-started-installing-unity/system-requirements)
- [Unreal Engine documentation](https://dev.epicgames.com/documentation/en-us/unreal-engine/) and [licence](https://www.unrealengine.com/en-US/license)
- [Phaser](https://docs.phaser.io/) and [Babylon.js](https://doc.babylonjs.com/)
- [PSPDEV](https://pspdev.github.io/) and [PPSSPP](https://www.ppsspp.org/)
- [Apple Developer](https://developer.apple.com/) and [Android Developers](https://developer.android.com/), with [Play Console Help](https://support.google.com/googleplay/android-developer/)
- [Microsoft Learn](https://learn.microsoft.com/en-us/windows/apps/) and [Xbox documentation](https://docs.xbox.com/)
- [Steamworks documentation](https://partner.steamgames.com/doc/home)
- [PlayStation Partners](https://partners.playstation.net/) and [Nintendo Developer Portal](https://developer.nintendo.com/)
- [Epic Games Store documentation](https://dev.epicgames.com/docs/epic-games-store) and [itch.io creator guide](https://itch.io/docs/creators/getting-started)

Prices, rules and dates change. Look at the linked page before you pay or publish.

---

Previous: [Errors and next steps](21-help.md) · [All pages](README.md)
