Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)

# ![Test and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/07-quality.svg)

Find mistakes early, and make the app work for everyone.

**On this page:** [Automated tests](#automated-tests) · [Tests on GitHub](#tests-on-github) · [Test the window](#test-the-window) · [Try it by hand](#try-it-by-hand) · [Find the bug](#find-the-bug) · [Accessibility](#accessibility) · [Speed](#speed) · [Privacy](#privacy) · [Security](#security)

![](../assets/icons/book-open.svg) Only the tests of the two example apps [were run](10-tested.md#what-was-tested). The rest of this page comes from official pages.

## Automated tests

![](../assets/icons/circle-check.svg) `unittest` comes with Python. In the folder of an example app:

```bash
python3 -m unittest
```

A test does one thing and checks the result:

```python
class TipTests(unittest.TestCase):
    def test_adds_ten_percent(self):
        tip = Tip(Decimal("850"), 10)
        self.assertEqual(tip.total, Decimal("935.00"))
```

- **Keep rules out of the window code.** `tip.py` and `tasks.py` do not import GTK, so their tests need no screen.
- **Test the edges:** nothing typed, very long text, a wrong amount, a full disk.
- **When you find a bug, write a test that fails first.** Then fix it.

**[Ruff](https://docs.astral.sh/ruff/)** is a separate tool that finds common mistakes without running the code. It is worth adding when your project grows.

## Tests on GitHub

GitHub can run your tests after each push. Save this as `.github/workflows/tests.yml` in your own project:

```yaml
name: Tests
on: [push, pull_request]
permissions:
  contents: read
jobs:
  tests:
    runs-on: ubuntu-26.04
    steps:
      - uses: actions/checkout@v7
      - run: python3 -m unittest
```

`ubuntu-26.04` keeps the system the same until you change it.

## Test the window

A program can also press the buttons, but this takes more work:

- **[dogtail](https://gitlab.com/dogtail/dogtail)** finds buttons by the names that screen readers use. A button that it cannot find has probably no name, so you test accessibility too.
- **Without a screen,** GTK apps can run inside `mutter --headless`, GNOME's own window manager. PyGObject shows [the full command](https://pygobject.gnome.org/guide/testing.html).

Start with tests of the rules. Add window tests for the two or three things that must never break.

## Try it by hand

- [ ] Use every button and field, also with wrong input
- [ ] Close the app and open it again
- [ ] Open it twice
- [ ] Make the window very small and very large
- [ ] Light and dark style
- [ ] **Large Text** in **Settings**, **Accessibility**
- [ ] A region that writes `99,50` in place of `99.50`
- [ ] No internet, if the app uses it
- [ ] A second distribution, and KDE Plasma as well as GNOME

A [Flatpak](08-publish.md#make-a-flatpak) helps with the last one, because it brings the same GTK everywhere.

## Find the bug

**Read the terminal.** Start the app with `python3 main.py`. A Python mistake prints a **traceback**. Read its last line first: it says what went wrong. The lines above it say where.

**The window can stay open after an error.** Only the method that failed stops. If a button does nothing, look at the terminal.

**The Inspector** shows every widget in your running app, and lets you change it. Press **Control + Shift + I** in the app, or start it like this ([GTK](https://docs.gtk.org/gtk4/running.html)):

```bash
GTK_DEBUG=interactive python3 main.py
```

**Stop at a line.** Write `breakpoint()` in your code. The app stops there, and the terminal lets you look at values. Type `c` to go on. Remove the line when you are done.

**Stop at the first serious GTK warning:**

```bash
G_DEBUG=fatal-criticals python3 main.py
```

## Accessibility

Try your app in these ways:

| Try | How | Check |
|---|---|---|
| Keyboard only | **Tab**, arrows, **Space**, **Enter** | You can reach and use everything, and you see where you are |
| Screen reader | **Super + Alt + S** turns Orca on and off. Super is often the Windows key | Each control says its name and state |
| Larger letters | **Settings**, **Accessibility**, **Seeing**, **Large Text** | Nothing is cut off |
| High contrast | The same page | Everything is still visible |

- **Give every icon button a name.** A tooltip is used when there is no other name. To set one directly:

```python
button.update_property([Gtk.AccessibleProperty.LABEL], ["Delete task"])
```

- **Say changes out loud.** `announce`, used in both projects, tells a screen reader about a new message. It needs GTK 4.14.
- **Do not use only colour.** Red text also needs words.
- **Use ready-made widgets.** They already tell screen readers what they are.

More: [GTK](https://docs.gtk.org/gtk4/section-accessibility.html) and [GNOME's design rules](https://developer.gnome.org/hig/guidelines/accessibility.html).

## Speed

- Show the window first, then load data.
- Keep [slow work](05-gtk.md#slow-work) out of the main loop.
- For long lists, use `Gtk.ListView`, not one widget for every item.
- See where the time goes with Python's own profiler. Use the app, close it, and read the list:

```bash
python3 -m cProfile -s cumulative main.py
```

## Privacy

- **Ask for as little as possible.** The best way to protect data is not to collect it.
- **Say what you do.** Tell people what you save, where, and what leaves their computer.
- **Ask before you send usage data or crash reports.**
- **Let people delete their data,** and tell them where the folder is.

## Security

- [ ] There are no passwords or private keys in the code or in Git
- [ ] SQL uses `?` for values
- [ ] The app uses `https` only
- [ ] The app never asks for the administrator password, and never needs `sudo`
- [ ] Other programs are started with a list, such as `subprocess.run(["ls", folder])`, and not with `shell=True`
- [ ] Files from other people are checked before use. **Never open them with `pickle`:** it can run code
- [ ] Links are checked before the app opens them. Allow `https`, not everything
- [ ] The Flatpak has only the permissions that it needs
- [ ] Packages come from authors you trust. [pip-audit](https://pypi.org/project/pip-audit/) checks packages from PyPI for known problems

---

Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)
