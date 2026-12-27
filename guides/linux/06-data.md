Previous: [GTK ideas you need](05-gtk.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

# ![Save and load data](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/06-data.svg)

Keep settings, files, records and secrets on the computer, and load data from the internet.

**On this page:** [Where to save it](#where-to-save-it) · [Settings](#settings) · [Records](#records) · [Change a database later](#change-a-database-later) · [Secrets](#secrets) · [The sandbox](#the-sandbox) · [Load from the internet](#load-from-the-internet) · [Do you need a server?](#do-you-need-a-server)

![](../assets/icons/book-open.svg) The examples on this page were written from the official pages and **not run**, except the database code of Project 2.

## Where to save it

| What | Folder | Ask for it with |
|---|---|---|
| Data, such as tasks or notes | `~/.local/share` | `GLib.get_user_data_dir()` |
| Settings | `~/.config` | `GLib.get_user_config_dir()` |
| Things you can make again, such as downloaded pictures | `~/.cache` | `GLib.get_user_cache_dir()` |
| Files that people make and keep | They choose, with a [file dialog](05-gtk.md#open-a-file) | `Gtk.FileDialog` |
| Passwords and login tokens | The system's keyring | [libsecret](#secrets) |

`~` is your home folder. Make a folder named after your app ID inside these, such as `com.example.TaskList`.

**Always ask for the folder.** People can move it, and in a Flatpak it is somewhere else. The rules are in the [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).

## Settings

For a few settings, a small JSON file is enough:

```python
import json
import os
from pathlib import Path

from gi.repository import GLib

FILE = Path(GLib.get_user_config_dir()) / "com.example.TipCalculator" / "settings.json"


def load_settings():
    settings = {"tip": 10}  # Used when there is no file yet.
    try:
        saved = json.loads(FILE.read_text())
    except (OSError, ValueError):
        return settings
    if isinstance(saved, dict) and saved.get("tip") in (10, 15, 20):
        settings["tip"] = saved["tip"]
    return settings


def save_settings(settings):
    FILE.parent.mkdir(parents=True, exist_ok=True)
    new = FILE.with_suffix(".new")
    new.write_text(json.dumps(settings))
    os.replace(new, FILE)
```

- **Write a new file, then swap it in.** If the app stops halfway, the old file is still whole.
- **Check what you read.** People can change the file, and an older version of your app may have written it.
- **Nothing private goes in here.** The file is not encrypted.

**GSettings** is what most GNOME apps use. It can connect a setting to a switch, and it tells you when a setting changes. You must first describe your settings in a schema file and install it, so it is easier once your app has a real installer or a Flatpak ([Gio.Settings](https://docs.gtk.org/gio/class.Settings.html)).

## Records

[Project 2](04-task-list.md#the-database) uses SQLite, which comes with Python. It fits anything that you search, sort or change one by one.

Keep these rules:

- Values go in with `?`, never inside the SQL text.
- Close the connection. `with connection:` saves the change, but does not close it.
- Use one connection per thread.
- Show a message when saving fails. A full disk is a normal event.

## Change a database later

Your users already have a file with the old columns. `CREATE TABLE IF NOT EXISTS` does not change it.

SQLite keeps a number for you, `user_version`, which starts at 0 ([SQLite](https://www.sqlite.org/pragma.html#pragma_user_version)). Use it to remember which changes are done:

```python
version = db.execute("PRAGMA user_version").fetchone()[0]
if version < 1:
    db.executescript("""
        BEGIN;
        ALTER TABLE tasks ADD COLUMN due TEXT;
        PRAGMA user_version = 1;
        COMMIT;
    """)
```

- Put this right after `CREATE TABLE`, and leave `CREATE TABLE` as it was. A new file gets the old table first, and then every step. If you add the column in both places, the step fails on a new file.
- Never change an old step. Add a new one: `if version < 2:`.
- `BEGIN` and `COMMIT` keep the change and its number together. If the step fails, close the connection, and nothing has changed.
- Copy a database file from the old version into a test, and check that the tasks are still there.

## Secrets

Passwords and tokens belong in the **keyring**. It is encrypted, and it normally opens when you log in. On Ubuntu and Debian, install its library first:

```bash
sudo apt install gir1.2-secret-1
```

```python
import gi

gi.require_version("Secret", "1")
from gi.repository import GLib, Secret

SCHEMA = Secret.Schema.new(
    "com.example.TaskList", Secret.SchemaFlags.NONE, {"account": Secret.SchemaAttributeType.STRING})


def save_token(account, token):
    Secret.password_store(
        SCHEMA, {"account": account}, Secret.COLLECTION_DEFAULT, "Task list login", token, None, token_saved)


def token_saved(_source, result):
    try:
        Secret.password_store_finish(result)
    except GLib.Error as error:
        print("The login could not be saved:", error.message)
```

- `password_lookup` reads it back, and `password_clear` removes it. Both also have a `_finish` half.
- **The attributes are not encrypted.** Put the account name there, never the secret.
- Outside a sandbox, other programs of the same person can also ask the keyring.

More: [libsecret examples for Python](https://gnome.pages.gitlab.gnome.org/libsecret/libsecret-python-examples.html).

## The sandbox

A normal Linux app can read everything that you can read. A **Flatpak** app runs in a **sandbox**: it sees only its own files, plus what you allow in its recipe.

| Your app wants | In a Flatpak |
|---|---|
| Its own data | Works. It is in `~/.var/app/com.example.TaskList/data` |
| One file that a person chooses | Works with `Gtk.FileDialog`, without a permission |
| The internet | Add `--share=network` |
| All files in the home folder | Possible, but people and Flathub will ask why |

**The task list has no internet permission,** because it does not need one.

**Moving to Flatpak starts with an empty list.** The Flatpak does not see the tasks that you saved while running `python3 main.py`. They are still in the old folder.

More: [Sandbox permissions](https://docs.flatpak.org/en/latest/sandbox-permissions.html).

## Load from the internet

Python can do this without extra packages. Run it [in a thread](05-gtk.md#slow-work), or the window freezes:

```python
import json
from urllib.request import urlopen


def load_tasks():
    with urlopen("https://example.com/tasks.json", timeout=10) as answer:
        tasks = json.load(answer)
    return [str(task["title"]) for task in tasks]
```

The address is only an example. Use your own.

- **Catch errors:** `OSError` covers no connection, a time-out and an error from the server. `http.client.HTTPException` means that the answer was broken, and needs `import http.client`. `ValueError`, `KeyError` and `TypeError` mean that the answer looks different from what you expected.
- **Always set `timeout`.** Without it, the app can wait for a very long time.
- **Use only `https`.**
- **Show three states:** loading, the result, and an error with a way to try again.

## Do you need a server?

| Your app | Server? |
|---|---|
| Keeps data on one computer | No |
| Reads public data, such as the weather | Usually not your own |
| Shares data between people or devices | Yes |
| Uses a paid service with a secret key | Yes. A key inside an app can be found, and Python code is plain text |

The [web guide](../web/README.md) shows how to build and host a server.

---

Previous: [GTK ideas you need](05-gtk.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)
