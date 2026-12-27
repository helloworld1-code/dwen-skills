Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/09-help.svg)

Fixes for common errors, and what to learn next.

**On this page:** [Setting up](#setting-up) · [Starting the app](#starting-the-app) · [While the app runs](#while-the-app-runs) · [WSL and virtual machines](#wsl-and-virtual-machines) · [Flatpak](#flatpak) · [Ask for help](#ask-for-help) · [What to learn next](#what-to-learn-next)

![](../assets/icons/book-open.svg) These errors were not caused on purpose here. The exact words can differ on your system.

**In Python, read the last line first.** It names the error. The lines above it show where it happened.

## Setting up

| Problem | Try this |
|---|---|
| `Unable to locate package` | Run `sudo apt update` first. Then check the spelling, and [your version](01-setup.md#pick-your-device) |
| `error: externally-managed-environment` | You used `pip` for the whole system. Use the package from your distribution, or a [virtual environment](02-python.md#extra-packages) |
| `sudo` does not show your password | That is normal. Type it and press **Enter** |
| `Could not get lock /var/lib/dpkg/lock` | Another program is installing updates. Wait for it. Do not delete the file |
| `No such file or directory` after `cd` | Type `ls` to see what is here, and `pwd` to see where you are. Large and small letters are different on Linux |

## Starting the app

| Problem | Try this |
|---|---|
| `No module named 'gi'` | PyGObject is missing, or you use another Python. [Install it](01-setup.md#install-the-tools), then start the app with `/usr/bin/python3` |
| The same, inside a virtual environment | Make it again with `--system-site-packages` |
| `Namespace Gtk not available for version 4.0` | GTK 4's Python files are missing. On Ubuntu and Debian: `gir1.2-gtk-4.0` |
| `Namespace Adw not available` | The same for libadwaita: `gir1.2-adw-1` |
| `has no attribute 'ToolbarView'`, or another widget | Your libadwaita is older than that part. See [Which version has what](05-gtk.md#which-version-has-what) |
| `No module named 'tip'` or `'tasks'` | Keep the files of the project in one folder, and do not start `main.py` from a copy |
| `Failed to open display`, or no window | There is no desktop, for example over SSH or in a browser. See [your device](01-setup.md#pick-your-device) |
| Nothing happens, and no error | The app may be open already. A second start shows the first window. Close it, then try again |

## While the app runs

| Problem | Try this |
|---|---|
| The window freezes | Slow work blocks the main loop. See [Slow work](05-gtk.md#slow-work) |
| A button does nothing | Look at the terminal. The method probably failed |
| `takes 1 positional argument but 2 were given` | GTK also gives your method the widget. Add a place for it, such as `*_` |
| `Gtk-CRITICAL` or `Gtk-WARNING` in the terminal | GTK got something it did not expect. [Stop at the first one](07-quality.md#find-the-bug) |
| A widget does not appear | Did you add it to a box? A widget can be in only one place |
| `database is locked` | Two connections write at the same time. Close each one when you are done |
| `The list could not be opened.` | The file is damaged, or you may not read it. Make a copy of `tasks.db` before you try anything |
| `0 left to do`, but the list is not empty | All tasks are ticked. That is correct |

## WSL and virtual machines

| Problem | Try this |
|---|---|
| WSL shows no window | In PowerShell, run `wsl --update`, then `wsl --shutdown`. Open Ubuntu again |
| WSL says version 1 | Look with `wsl -l -v`. Windows need version 2: `wsl --set-version Ubuntu-26.04 2` |
| Files are slow in WSL | Keep the project in the Linux home folder, not under `/mnt/c` |
| The virtual machine is very slow | Give it more memory, and use the version for your chip. An Intel system on Apple silicon is slow |
| Drawing is wrong or slow | Try `GSK_RENDERER=cairo python3 main.py`. It draws without the graphics chip |

## Flatpak

| Problem | Try this |
|---|---|
| The runtime is not found | Add Flathub with [step 2](08-publish.md#make-a-flatpak) |
| The app is not in the menu | Log out and in again after you install Flatpak for the first time |
| The icon is missing | The app ID is not the same everywhere. See [What a Linux app needs](08-publish.md#what-a-linux-app-needs) |
| The tasks are gone | The Flatpak has [its own data folder](06-data.md#the-sandbox) |
| The app cannot open a file | The sandbox blocks it. Let the person choose the file with `Gtk.FileDialog` |
| The app cannot load data from the internet | Add `--share=network` to `finish-args`, and build again. To only open a web page in the browser, use `Gtk.UriLauncher`, which needs no permission |
| You want to look inside | `flatpak run --command=sh com.example.TaskList` opens a terminal in the sandbox |

## Ask for help

Before you ask, collect these:

- What you did, what you expected, and what happened
- The full error, copied as text
- The answers of `cat /etc/os-release`, `uname -m` and `python3 --version`
- Your GTK and libadwaita versions, from [Check it](01-setup.md#check-it)

Remove passwords, keys, your user name and private file names before you post.

Good places: [GNOME Discourse](https://discourse.gnome.org/), [Ask Ubuntu](https://askubuntu.com/), [Fedora Discussion](https://discussion.fedoraproject.org/) and [Stack Overflow](https://stackoverflow.com/questions/tagged/pygobject).

**Do not paste a command from a forum if you do not understand it,** above all with `sudo` in front.

## What to learn next

1. Finish the practice tasks in [Project 1](03-first-app.md#practice) and [Project 2](04-task-list.md#practice).
2. Add a [menu](05-gtk.md#menus-and-shortcuts) and a [toast](05-gtk.md#a-short-message) to the task list.
3. Do [GNOME's own beginner tutorials](https://developer.gnome.org/documentation/tutorials/beginners.html). They use Builder, and have a Python version.
4. Build one small app that you would use yourself. One window is enough.
5. Give it to one friend as a [Flatpak](08-publish.md#send-it-to-a-friend), and watch without helping.
6. Read the [GNOME design rules](https://developer.gnome.org/hig/).

**Using an AI tool to write code?** Ask it for small changes, read each one, and run the tests. AI tools often mix up GTK 3 and GTK 4, so check against [Old code you will find](05-gtk.md#old-code-you-will-find). If you want to publish on Flathub, read [its AI rules](08-publish.md#ai-tools-and-flathub) before you start.

---

Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
