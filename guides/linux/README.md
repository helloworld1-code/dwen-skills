# ![Linux development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/linux-title.svg)

Build two Linux® apps with Python, GTK 4 and libadwaita, then learn how to share them as a Flatpak.

**Last checked:** December 26, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free

**This is an independent guide.** It is not connected to or approved by the Linux Foundation, the GNOME Foundation, Canonical or Flathub.

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this. [What was tested](10-tested.md#what-was-tested) says where.
- ![](../assets/icons/book-open.svg) **Not run:** written from the linked official pages, but not tried here.

**Please know this first:** the windows of the two example apps have **not been run on Linux yet**. Only their rules and the database were tested, on a Mac. Everything else was checked against official pages, not on a real Linux computer. If something fails, look at [Errors](09-help.md) and please open an issue.

## Which path is yours?

You do not have to replace your system. Find your computer here, then open [Set up your computer](01-setup.md).

| Your computer | A good way to get Linux |
|---|---|
| PC with Linux already on it | Use it as it is |
| Windows 10 or 11 PC | WSL, which runs Linux inside Windows |
| Mac with Apple silicon or Intel | A virtual machine |
| PC with an Arm chip | Ubuntu for Arm, or WSL |
| Raspberry Pi 4 or 5 | Raspberry Pi OS or Ubuntu |
| Chromebook | Its built-in Linux environment |
| iPad, or only a browser | GitHub Codespaces. Fine for code, awkward for windows |

## Pages

New to Linux apps? Read them in order.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your computer and its limits, what to install, and your first window |
| 2 | [Python basics](02-python.md) | The parts of the Python language you need first |
| 3 | [Project 1: your first app](03-first-app.md) | Build a tip calculator with GTK |
| 4 | [Project 2: a task list that remembers](04-task-list.md) | Save tasks in a database on the computer |
| 5 | [GTK ideas you need](05-gtk.md) | Signals, layout, menus, dialogs, files, slow work and styles |
| 6 | [Save and load data](06-data.md) | Settings, files, databases, secrets, the sandbox and the internet |
| 7 | [Test and protect your app](07-quality.md) | Tests, finding bugs, accessibility, privacy and security |
| 8 | [Share and publish your app](08-publish.md) | App menu, icon, Flatpak, Flathub and other ways, with their rules |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## GTK or something else?

Linux has no single official toolkit. The **desktop** is the part you see: the panel, the windows and the settings. GNOME and KDE Plasma are the best known, and an app made for one also runs on the other.

| | Made with | Choose it when |
|---|---|---|
| **GTK 4 and libadwaita**, used here | Python, C, Rust, Vala or JavaScript | You want an app that fits GNOME, the desktop of Ubuntu and Fedora Workstation |
| [Qt](https://doc.qt.io/qtforpython-6/) | Python or C++ | You want one app for Linux, Windows and Mac, or one that fits KDE Plasma |
| [KDE Kirigami](https://develop.kde.org/frameworks/kirigami/) | QML with C++, Python or Rust | You write mainly for KDE Plasma |
| [Electron](https://www.electronjs.org/) or [Tauri](https://tauri.app/) | HTML, CSS and JavaScript. Tauri adds Rust | You know web development. Start with the [web guide](../web/README.md) |
| [Flutter](https://docs.flutter.dev/platform-integration/linux/building) | Dart | You want phones and computers from one project |
| [Avalonia](https://avaloniaui.net/) | C# and XAML | You know C#. WinUI, from the [Windows guide](../windows/README.md), does not run on Linux |

**Why Python?** It is easy to read, and you do not build anything before you run it. Large or heavy apps often use C, Rust or C++ instead.

## What you will make

| Tip calculator | Task list |
|---|---|
| Type a bill, choose a tip, and see the total | Add tasks, tick them, delete them, and find them again tomorrow |
| [Build it](03-first-app.md) | [Build it](04-task-list.md) |

There are no pictures yet, because the windows have not been run on Linux. The code is in [`examples/`](examples/).

---

Linux® is the registered trademark of Linus Torvalds in the U.S. and other countries. Tux, the penguin, was drawn by Larry Ewing (lewing@isc.tamu.edu) with The GIMP. The GNOME name is a trademark of the GNOME Foundation, and Ubuntu is a trademark of Canonical Ltd.
