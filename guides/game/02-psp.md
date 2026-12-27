Previous: [Game engines](01-engines.md) · [All pages](README.md) · Next: [iOS and iPadOS](03-ios.md)

# ![Original PSP](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/02-psp.svg)

Make a small program for the original PlayStation Portable, with free tools made by its community. This is a hobby path: you cannot sell the result through Sony.

![](../assets/icons/book-open.svg) **Not run.** This page comes from the linked official pages. I have not built a PSP program.

**On this page:** [Know this first](#know-this-first) · [What you need](#what-you-need) · [Install the tools](#install-the-tools) · [Your first program](#your-first-program) · [Your first game](#your-first-game) · [Limits](#limits)

## Know this first

- **It is separate from Godot.** You write in C, and nothing from [Five Taps](01-engines.md#project-1-five-taps) can be used here.
- **The store is closed.** Sony closed the PSP store in 2016, and [purchases inside games ended on July 6, 2021](https://www.playstation.com/en-ca/support/important-notice/).
- **PSPDEV is not from Sony.** It is an [open-source community project](https://pspdev.github.io/) and says so itself.
- **Use only your own programs.** Sony's [software terms](https://www.playstation.com/en-us/legal/software-eula/) forbid going around its protection. This guide does not cover copied games or changing the PSP's system.

## What you need

| | What | Price |
|---|---|---|
| Needed | [PSPDEV](https://github.com/pspdev/pspdev/releases) v20261203, the compiler and libraries | Free |
| Needed | CMake, which starts the build. The official examples need 3.11 or newer | Free |
| Needed | A code editor | Free |
| Good to have | [PPSSPP](https://www.ppsspp.org/download/) 2.0.2, which acts like a PSP on your computer | Free |
| Good to have | A real PSP and a Memory Stick, for the final test | Second-hand |

PPSSPP [needs no files from a PSP](https://www.ppsspp.org/docs/faq/) to run your own program.

**Learn in this order:** C (variables, functions, arrays, pointers), then CMake, then the PSP's own functions for the screen and the buttons.

## Install the tools

<details>
<summary><strong>Mac, Intel or Apple silicon</strong></summary>

1. Install the programs listed in [PSPDEV's Mac guide](https://pspdev.github.io/installation/macos.html). It uses Homebrew.
2. Download the PSPDEV file for your processor: `x86_64` is Intel, `arm64` is Apple silicon. Unpack it in your home folder, so you get a `pspdev` folder there.
3. Add these two lines to the file `~/.zprofile`, then open a new Terminal window:

```bash
export PSPDEV="$HOME/pspdev"
export PATH="$PATH:$PSPDEV/bin"
```

4. macOS blocks the downloaded tools. PSPDEV's guide removes that mark. Do it only for this folder, and only if you downloaded it from the official page:

```bash
xattr -rd com.apple.quarantine "$HOME/pspdev"
```

</details>

<details>
<summary><strong>Windows, Intel/AMD or Arm</strong></summary>

PSPDEV works inside **WSL**, which runs Linux in Windows.

1. Open PowerShell as administrator, run this, and restart:

```powershell
wsl --install
```

2. In the Ubuntu window, follow [PSPDEV's Windows guide](https://pspdev.github.io/installation/windows.html). A PC with an Arm processor needs the `arm` file.
3. Keep your code inside Ubuntu, and run all build commands there.

</details>

<details>
<summary><strong>Ubuntu, Debian and Fedora</strong></summary>

Follow the guide for [Debian and Ubuntu](https://pspdev.github.io/installation/debian.html) or the matching one for Fedora. Unpack PSPDEV in your home folder, and add the two `export` lines from the Mac steps to `~/.bashrc`.

</details>

<details>
<summary><strong>Arch Linux</strong></summary>

There is a community package, [`psp-sdk-bin`](https://aur.archlinux.org/packages/psp-sdk-bin). On December 26, 2026 it was marked as out of date (version 20260801). Anyone can upload AUR packages, so read the `PKGBUILD` file before you build it:

```bash
git clone https://aur.archlinux.org/psp-sdk-bin.git
```

```bash
cd psp-sdk-bin && less PKGBUILD
```

```bash
makepkg -si
```

</details>

**Check it.** This should print the folder of your tools:

```bash
psp-config --pspdev-path
```

## Your first program

1. Make an empty folder.
2. Copy `main.c` and `CMakeLists.txt` of **Hello World** from [PSPDEV's basic programs](https://pspdev.github.io/basic_programs.html) into it. Keep the capital letters in `CMakeLists.txt`.
3. Build it:

```bash
mkdir build && cd build
```

```bash
psp-cmake .. && make
```

You get `EBOOT.PBP`, the file a PSP can open. Open it in PPSSPP.

**On a real PSP.** For a PSP with Sony's normal system, [PSPDEV says to build with two more options](https://pspdev.github.io/tips_tricks.html), so you do not have to change the PSP:

```bash
psp-cmake -DBUILD_PRX=1 -DENC_PRX=1 .. && make
```

Make a folder with the name of your program inside `PSP/GAME` on the Memory Stick, and copy `EBOOT.PBP` into it.

If you update the PSP's system, do not turn it off or take out the Memory Stick or charger. [Sony warns](https://manuals.playstation.net/document/en/psp/current/settings/update.html) that a stopped update can damage it.

## Your first game

Build it in small steps, and test after each one:

1. Print text. That is Hello World.
2. Draw a rectangle. Use PSPDEV's **drawing** example. The screen is 480 × 272.
3. Move it with the buttons. Use the **controller** example.
4. Give one point for each press. Remember if the button was down in the last picture, and count only when it goes from up to down. Then holding it gives one point, not hundreds.
5. Add a clear end, and a button to start again.

## Limits

| The PSP | What it means for you |
|---|---|
| Small screen, 480 × 272 | Big letters, few things at once |
| Little memory and an old processor | Small pictures and short sounds |
| No store | You share the file yourself. Friends need a PSP or PPSSPP |
| An emulator is not a PSP | A game can work in PPSSPP and still fail on a real one |

Want to publish or sell a game? Choose [browser](08-browser.md), [Steam](13-steam.md) or [phones](04-android.md) instead. For modern consoles from Sony, see [PlayStation](10-playstation.md).

---

Previous: [Game engines](01-engines.md) · [All pages](README.md) · Next: [iOS and iPadOS](03-ios.md)
