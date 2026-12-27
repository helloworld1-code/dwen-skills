[All pages](README.md) · Next: [Python basics](02-python.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/01-setup.svg)

Check what your computer can do, get Linux if you do not have it, then install only what you need.

**On this page:** [Pick your device](#pick-your-device) · [Try Linux from a USB stick](#try-linux-from-a-usb-stick) · [What to install](#what-to-install) · [Install the tools](#install-the-tools) · [Your first window](#your-first-window) · [Which versions?](#which-versions)

![](../assets/icons/book-open.svg) This page comes from official pages. Its commands were not run here.

## Pick your device

**Not sure what you have?** On Linux, open **Settings**, **System**, **About**. Or type this in a terminal. `x86_64` means Intel or AMD, and `aarch64` means Arm:

```bash
uname -m
```

Open yours:

<details>
<summary><strong>PC with Linux already on it</strong></summary>

**You can do everything in this guide.** A **distribution** is one version of Linux, such as Ubuntu or Fedora. See which one you have:

```bash
cat /etc/os-release
```

| Distribution | Good for this guide? |
|---|---|
| Ubuntu 26.04 LTS | Yes. This guide is written for it |
| Ubuntu 26.10, Linux Mint 27, Fedora 44 or 45, Arch | Yes |
| Debian 13 | Yes, but its parts are older. Some ideas on [page 5](05-gtk.md#which-version-has-what) need newer ones |
| Older versions | You need **GTK 4.14** and **libadwaita 1.4** or newer. [Check yours](#check-it) |

</details>

<details>
<summary><strong>Windows 10 or 11 PC</strong></summary>

**Use WSL.** It is Microsoft's way to run Linux inside Windows. It also shows Linux app windows, on Windows 11 or on Windows 10 build 19044 and newer ([Microsoft](https://learn.microsoft.com/en-us/windows/wsl/tutorials/gui-apps)).

1. Right-click **Start**, open **Terminal (Admin)** or **PowerShell (Admin)**, and run:

```powershell
wsl --install -d Ubuntu-26.04
```

2. Restart if Windows asks. Open **Ubuntu** from the Start menu, then choose a user name and password for Linux. The password does not show while you type.
3. Follow [Install the tools](#install-the-tools) in that Ubuntu window.

**Limits:** you get app windows, not a full Linux desktop. The app menu, notifications and Flatpak can behave differently, so try your finished app on a real Linux desktop too. Support for Windows 10 Home and Pro ended on October 14, 2025.

**If a window does not open:** run `wsl --update`, then `wsl --shutdown`, and open Ubuntu again.

</details>

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**Use a virtual machine.** That is a computer inside a window, and macOS stays as it is. [UTM](https://getutm.app/) is free from its website and needs macOS 12 or newer. The App Store version costs money and has the same features.

1. Download the **ARM 64-bit** version of [Ubuntu Desktop](https://ubuntu.com/download/desktop). It runs at nearly full speed. The Intel version is much slower here.
2. In UTM, make a new machine. Choose **Virtualize**, then **Linux**, and pick the file you downloaded.
3. Give it at least 6 GB of memory and 25 GB of storage. That is what Ubuntu asks for.
4. Start it, choose **Install Ubuntu**, and follow the screens. **Erase disk** here means the disk of the virtual machine, not your Mac.

**With 8 GB of memory in the Mac**, this will be tight. Try a lighter system, such as [Debian](https://www.debian.org/distrib/) for arm64.

**Linux directly on the Mac:** [Fedora Asahi Remix](https://asahilinux.org/fedora/) supports M1 and M2 Macs, and M3 only in part. It does not support M4 yet. This changes how your disk is divided, so make a backup and read its pages first.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**Use a virtual machine.** Two free choices are [UTM](https://getutm.app/), which needs macOS 12 or newer, and [VirtualBox](https://www.virtualbox.org/wiki/Downloads), which lists macOS 13 and newer. Its [manual](https://www.virtualbox.org/manual/topics/Introduction.html) names Ubuntu only up to 24.10, so 26.04 may work but is not promised.

1. Download the **Intel or AMD 64-bit** version of [Ubuntu Desktop](https://ubuntu.com/download/desktop).
2. Make a new machine with at least 6 GB of memory and 25 GB of storage.
3. Start it and install Ubuntu. **Erase disk** here means the disk of the virtual machine, not your Mac.

**An older Mac with 8 GB of memory will be slow this way.** [Xubuntu](https://xubuntu.org/download/) is lighter: it recommends 2 GB.

**Linux directly on an Intel Mac** depends on the model:

- **MacBook Pro 2016 and 2017:** Wi-Fi or sound may not work. The best list I found is from [the community](https://github.com/Dunedan/mbp-2016-linux), and it is from 2021. Try a [USB stick](#try-linux-from-a-usb-stick) before you change anything.
- **Models with a T2 chip**, which are the iMac Pro and many Macs from 2018 to 2020 ([list](https://support.apple.com/en-us/103265)): use the special versions and steps of the [t2linux project](https://wiki.t2linux.org/).

</details>

<details>
<summary><strong>PC with an Arm chip (Snapdragon)</strong></summary>

**WSL is the easy way.** Follow the Windows part above.

Ubuntu also has a desktop version for [Arm](https://ubuntu.com/download/desktop), but support differs per laptop. For Ubuntu 26.10, Canonical warns that the built-in keyboard does not work on Snapdragon X1 laptops while you install it, so you need a USB keyboard ([release notes](https://documentation.ubuntu.com/release-notes/26.10/)).

</details>

<details>
<summary><strong>Raspberry Pi</strong></summary>

**It should work, but it was not tried.** Use a Raspberry Pi 4 or 5 with 4 GB of memory or more.

- [Raspberry Pi OS (64-bit)](https://www.raspberrypi.com/software/operating-systems/) is based on Debian 13. Use the Debian commands on this page.
- [Ubuntu Desktop for Raspberry Pi](https://ubuntu.com/download/raspberry-pi) needs at least 4 GB of memory and 16 GB of storage.

</details>

<details>
<summary><strong>Chromebook</strong></summary>

**It may work.** A Chromebook can run Linux apps, but it is off by default, and a school or company can block it ([Google](https://support.google.com/chromebook/answer/9145439)).

1. Open **Settings**, search for **Linux**, and turn on the Linux development environment.
2. In its terminal, run `cat /etc/os-release`. You need **Debian 13** or newer for the windows in this guide.
3. Use the Debian commands on this page.

**Limits:** no camera, and drawing is slower, because the graphics chip is not used.

</details>

<details>
<summary><strong>iPad, phone, or only a browser</strong></summary>

**Good for learning Python and running tests.** [GitHub Codespaces](https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces) gives you a Linux computer in the browser. A free personal account has 120 core-hours a month, which is about 60 hours on the smallest machine ([GitHub](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)). Stop it when you are done.

**App windows need more work.** The [desktop-lite](https://github.com/devcontainers/features/tree/main/src/desktop-lite) feature shows a small desktop in the browser. Its default password is public, so keep its port private.

</details>

## Try Linux from a USB stick

This lets you test a PC without changing it. You need an empty USB stick of 8 GB or more. **Everything on the stick is erased.**

1. Download [Ubuntu Desktop](https://ubuntu.com/download/desktop).
2. Write it to the stick with [Rufus](https://rufus.ie/) on Windows, or [balenaEtcher](https://etcher.balena.io/) on a Mac or Linux. Copying the file onto the stick is not enough.
3. Start the computer from the stick. The key for that menu differs per brand, often F12, F10 or Esc. On an Intel Mac, hold **Option** and choose **EFI Boot**.
4. Choose **Try Ubuntu**. Check Wi-Fi, sound, the trackpad and sleep.

**Before you install it for real:**

- **Make a backup** on another disk.
- **Erase disk and install Ubuntu** removes Windows and every file on that disk. To keep Windows, choose to install beside it.
- **BitLocker** must be off to install beside Windows on the same drive. Some versions of Windows cannot turn it on again ([Ubuntu](https://ubuntu.com/desktop/docs/en/latest/reference/bitlocker-during-ubuntu-installation/)).

Source: [Install Ubuntu Desktop](https://ubuntu.com/desktop/docs/en/latest/tutorial/install-ubuntu-desktop/).

## What to install

All of it is free.

| Tool | What it is for | Who needs it |
|---|---|---|
| Python 3 | The language. Already part of most distributions | Everyone |
| GTK 4 | Windows, buttons and text boxes | Everyone |
| libadwaita | The GNOME look, and ready-made parts such as rows and dialogs | Everyone |
| PyGObject | Lets Python use GTK. Its package is called `python3-gi` or `python3-gobject` | Everyone |
| Git | Downloads this guide and saves versions of your code | Everyone |
| SQLite | The database. Python includes it | Project 2 |
| A code editor | See below | Everyone |
| Flatpak and its Builder | Make an app that others can install | Only when you [share](08-publish.md) |

**Choose one editor:**

- **Text Editor** is already on Ubuntu Desktop. It is enough for this guide. In WSL, install it with `sudo apt install gnome-text-editor`, then open a file with `gnome-text-editor hello.py`.
- ![](../assets/icons/logos/vscode.svg) **[Visual Studio Code](https://code.visualstudio.com/docs/setup/linux)** is a good choice if you use it already. On a Linux desktop, use the `.deb` or `.rpm` file. With WSL, install it on Windows instead, and add its [WSL extension](https://code.visualstudio.com/docs/remote/wsl). The Flatpak version is not from Microsoft, and it cannot see your system's GTK without extra steps.
- **[GNOME Builder](https://apps.gnome.org/Builder/)** is made for GNOME apps and can build a Flatpak with one button. It has more to learn at first.

## Install the tools

Open the **Terminal** app and use the line for your distribution. `sudo` runs a command as administrator and asks for your password. Read such a command before you press **Enter**.

**On Debian**, `sudo` works at once only if you left the root password empty when you installed it. If you set one, follow [Debian's steps](https://wiki.debian.org/sudo) first.

**Ubuntu, Linux Mint, Debian, Raspberry Pi OS, or a Chromebook:**

```bash
sudo apt update
```

```bash
sudo apt install git python3 python3-gi gir1.2-gtk-4.0 gir1.2-adw-1
```

**Fedora:**

```bash
sudo dnf install git python3-gobject gtk4 libadwaita
```

**Arch:**

```bash
sudo pacman -Syu git python-gobject gtk4 libadwaita
```

These combine [PyGObject's own commands](https://pygobject.gnome.org/getting_started.html) with the libadwaita package of each distribution.

**Do not install PyGObject with `pip`.** The version there must be compiled first. The package from your distribution is ready and fits your system.

### Check it

```bash
python3 --version
```

```bash
python3 -c 'import gi; gi.require_version("Adw", "1"); from gi.repository import Adw, Gtk; print("GTK", Gtk.get_major_version(), Gtk.get_minor_version(), "libadwaita", Adw.get_major_version(), Adw.get_minor_version())'
```

On Ubuntu 26.04, expect Python 3.14, GTK 4 22 and libadwaita 1 9. You need at least GTK 4 14 and libadwaita 1 4.

## Your first window

1. Make a folder and go into it:

```bash
mkdir hello
```

```bash
cd hello
```

2. Make a file in that folder named `hello.py`:

```python
import sys

import gi

gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, Gtk


def activate(app):
    button = Gtk.Button(label="Say hello", halign=Gtk.Align.CENTER, valign=Gtk.Align.CENTER)
    button.connect("clicked", lambda button: button.set_label("Hello, Linux!"))

    view = Adw.ToolbarView(content=button)
    view.add_top_bar(Adw.HeaderBar())

    window = Adw.ApplicationWindow(application=app, title="Hello", content=view)
    window.set_default_size(360, 240)
    window.present()


app = Adw.Application(application_id="com.example.Hello")
app.connect("activate", activate)
sys.exit(app.run(sys.argv))
```

3. Start it:

```bash
python3 hello.py
```

A window should open. Press the button, and its text changes. Close the window to get your terminal back.

- **`require_version`** picks GTK 4. Without it, Python may load an older GTK.
- **`application_id`** is the app's unique name. Use a web address that you own, written backwards.
- **`activate`** runs when the app starts, and again when someone opens it a second time.

## Which versions?

| | Ubuntu 26.04 LTS | Debian 13 | Fedora 45 | Arch |
|---|---|---|---|---|
| Python | 3.14 | 3.13 | 3.15 | 3.14 |
| GTK | 4.22 | 4.18 | 4.24 | 4.24 |
| libadwaita | 1.9 | 1.7 | 1.10 | 1.10 |
| PyGObject | 3.56 | 3.50 | 3.58 | 3.58 |
| Supported until | April or May 2031 | August 2028, then long-term support to June 2030 | December 2027 | Always the newest |

Read on December 25, 2026, from [Ubuntu](https://launchpad.net/ubuntu/resolute), [Debian](https://packages.debian.org/trixie/gir1.2-adw-1), [Fedora](https://packages.fedoraproject.org/pkgs/gtk4/gtk4/) and [Arch](https://archlinux.org/packages/extra/x86_64/libadwaita/). Ubuntu's own pages differ by a month on the end date.

**Use the Python that comes with your system.** PyGObject is installed for that one, not for a newer Python that you add yourself.

---

[All pages](README.md) · Next: [Python basics](02-python.md)
