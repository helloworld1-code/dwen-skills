Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/10-tested.svg)

What ran, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Not tested](#not-tested) · [Official sources](#official-sources)

## What was tested

**So far, only the parts without a window, and only on a Mac.** On December 25, 2026, with Python 3.9.6 on macOS 15:

| What | Tip calculator | Task list |
|---|---|---|
| Tests, with `python3 -m unittest` | ![](../assets/icons/circle-check.svg) 4 tests passed | ![](../assets/icons/circle-check.svg) 6 tests passed, two of them with a real SQLite file |

These tests cover the maths, the input checks, saving, deleting, a failed save and a damaged file. They do not use GTK.

## Not tested

- **Anything on Linux.** That includes WSL, virtual machines, Raspberry Pi, Chromebooks and Codespaces
- **The windows of both apps.** They may contain mistakes
- The install commands, and the first window on page 1
- The practice code on page 2, and the examples on pages 5, 6 and 7
- The Flatpak recipe, the menu entry, the metainfo file and the icon
- Screen readers, large text and high contrast
- Flathub, the Snap Store and the other ways to publish

If you try a step, please open an issue and say whether it worked. Add the answers of `cat /etc/os-release` and `uname -m`, and the full error message if there is one.

## Official sources

Opened on December 25 and 26, 2026.

- **Learn:** [PyGObject](https://pygobject.gnome.org/), [GTK 4](https://docs.gtk.org/gtk4/), [libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/), [GNOME developer docs](https://developer.gnome.org/documentation/), [GNOME design rules](https://developer.gnome.org/hig/), [Python](https://docs.python.org/3/)
- **Systems:** [Ubuntu 26.04 release notes](https://documentation.ubuntu.com/release-notes/26.04/), [Debian 13](https://www.debian.org/releases/stable/), [Fedora Workstation](https://fedoraproject.org/workstation/download/), [Arch Linux](https://archlinux.org/download/), [Linux Mint](https://linuxmint.com/download_all.php)
- **Devices:** [WSL](https://learn.microsoft.com/en-us/windows/wsl/install), [Linux windows in WSL](https://learn.microsoft.com/en-us/windows/wsl/tutorials/gui-apps), [UTM](https://docs.getutm.app/installation/macos/), [VirtualBox](https://www.virtualbox.org/manual/topics/Introduction.html), [Asahi Linux](https://asahilinux.org/fedora/), [Raspberry Pi OS](https://www.raspberrypi.com/software/operating-systems/), [Linux on a Chromebook](https://support.google.com/chromebook/answer/9145439), [Codespaces](https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces)
- **Data:** [sqlite3 in Python](https://docs.python.org/3/library/sqlite3.html), [XDG folders](https://specifications.freedesktop.org/basedir-spec/latest/), [libsecret](https://gnome.pages.gitlab.gnome.org/libsecret/libsecret-python-examples.html)
- **Publishing:** [Flatpak](https://docs.flatpak.org/en/latest/), [Flathub](https://docs.flathub.org/docs/for-app-authors/requirements), [desktop entries](https://specifications.freedesktop.org/desktop-entry/latest/), [metainfo files](https://docs.flathub.org/docs/for-app-authors/metainfo-guidelines)
- **Names and logos:** [Linux](https://www.linuxfoundation.org/legal/the-linux-mark), [Tux](https://www.kernel.org/doc/Documentation/COPYING-logo), [GNOME](https://foundation.gnome.org/trademark-guidelines/), [Ubuntu](https://canonical.com/legal/intellectual-property-policy)
- **Icons and type:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons and some banner icons from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. Logos are trademarks of their owners and are used only to name each technology.

Linux® is the registered trademark of Linus Torvalds in the U.S. and other countries. Tux was drawn by Larry Ewing (lewing@isc.tamu.edu) with The GIMP.

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
