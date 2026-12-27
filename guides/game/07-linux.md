Previous: [macOS](06-macos.md) · [All pages](README.md) · Next: [Browser games](08-browser.md)

# ![Linux and Arch Linux](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/07-linux.svg)

Give your Godot game to Linux players, and learn what is different on Arch Linux.

![](../assets/icons/circle-check.svg) **Run:** Star Catcher was exported for Linux, from a Mac. ![](../assets/icons/book-open.svg) **Not run:** starting it on a Linux PC, and everything else here. That comes from the linked official pages. To make apps instead of games, see the [Linux guide](../linux/README.md).

**On this page:** [Export the game](#export-the-game) · [Which computers?](#which-computers) · [Arch Linux](#arch-linux) · [Common Linux problems](#common-linux-problems) · [Ways to share it](#ways-to-share-it)

## Export the game

You can do this on Windows, a Mac or Linux.

1. In **Editor > Manage Export Templates**, tick Linux and choose **Install Selected Templates**.
2. Open **Project > Export**, click **Add**, and choose **Linux**.
3. Choose the processor. `x86_64` is right for most PCs and the [Steam Deck](09-steam-deck.md).
4. Click **Export Project** and turn off **Export With Debug**.

You get a program and a `.pck` file. Keep them together. Pack them as `.tar.gz`, which remembers that the file is a program:

```bash
tar -czf FiveTaps-linux.tar.gz -C build .
```

If a player cannot start it, this gives the permission back:

```bash
chmod +x FiveTaps.x86_64
```

## Which computers?

| Computer | Choose |
|---|---|
| Normal PC, Steam Deck | `x86_64` |
| Raspberry Pi 4 or 5 with a 64-bit system, other Arm computers | `arm64` |
| Old 32-bit systems | `x86_32` or `arm32` |

Godot says a game needs [a Linux system from after 2018](https://docs.godotengine.org/en/stable/about/system_requirements.html). Its newest files may need a newer one than that, so test on the oldest system you want to support. If it starts only on yours, players will tell you quickly.

## Arch Linux

Arch gets new versions all the time. That is good for you as a developer, but it does not show if your game works on an older system.

Read the [news](https://archlinux.org/news/), then update everything and install Godot:

```bash
sudo pacman -Syu godot
```

Never install a package after `pacman -Sy` alone. An update of only one part [can break the system](https://wiki.archlinux.org/title/System_maintenance).

To test a Flatpak version of your game:

```bash
sudo pacman -S flatpak
```

To offer your game in the **AUR**, you write a small recipe called `PKGBUILD`. Read the [rules for packages](https://wiki.archlinux.org/title/AUR_submission_guidelines) first. AUR recipes come from users, not from Arch. After waves of harmful packages in 2026, the AUR [is not fully open](https://monthly-reports.archlinux.page/2026/11/), so you may not be able to make an account now.

## Common Linux problems

| Problem | Why, and what to do |
|---|---|
| A picture is missing only on Linux | `Star.png` and `star.png` are different files there. Use small letters for all names |
| The score is not saved | The game tried to write next to itself. Save in `user://` |
| Nothing happens on a double-click | It is not marked as a program. See `chmod` above, or start it from a terminal to read the message |
| Black window | An old graphics driver. Use **Compatibility**, and ask for the text from the terminal |
| No sound | Ask which sound system and distribution they use, and test there |

Test on two kinds of system, for example Arch and Ubuntu, with a keyboard and a controller, and under both X11 and Wayland.

## Ways to share it

| Way | Good for |
|---|---|
| [itch.io](15-itch-io.md) | The easiest start |
| [Steam](13-steam.md) | Most Linux players are there already |
| [Flathub](https://docs.flathub.org/docs/for-app-authors/requirements) | Free games and players without Steam |
| AUR | Arch users |

**Flathub and AI.** You must say if your game contains code made with AI. The packing file and your messages to the reviewers must not be written with AI. The example games in this guide were made with the help of an AI tool, so say so if you keep their code.

---

Previous: [macOS](06-macos.md) · [All pages](README.md) · Next: [Browser games](08-browser.md)
