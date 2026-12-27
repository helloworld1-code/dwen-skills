Previous: [Python basics](02-python.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)

# ![Project 1: your first app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/03-first-app.svg)

Build a tip calculator with Python, GTK 4 and libadwaita.

**On this page:** [What you will make](#what-you-will-make) · [Run the finished app](#run-the-finished-app) · [Run the tests](#run-the-tests) · [How the code works](#how-the-code-works) · [Make it yourself](#make-it-yourself) · [Practice](#practice)

## What you will make

You type a bill, choose a tip of 10, 15 or 20 percent, and see the tip and the total. A wrong amount shows a message.

The code is in [`examples/01-tip-calculator`](examples/01-tip-calculator):

| File | Job |
|---|---|
| [`tip.py`](examples/01-tip-calculator/tip.py) | The maths and the input check. No window code |
| [`main.py`](examples/01-tip-calculator/main.py) | The window |
| [`test_tip.py`](examples/01-tip-calculator/test_tip.py) | Checks the maths and the input |

## Run the finished app

![](../assets/icons/book-open.svg) The window was **not run on Linux yet**. [Install the tools](01-setup.md#install-the-tools) first.

1. Download this repository, if you have not already:

```bash
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. Go to the project:

```bash
cd dwen-skills/guides/linux/examples/01-tip-calculator
```

3. Start it:

```bash
python3 main.py
```

There is nothing to build. Close the window to get your terminal back.

**Try these:**

- Type `850` with 10%. The total should be `935.00`, or `935,00` if your region writes a comma.
- Choose 20%. The total should be `1020.00`.
- Type `1.2.3`. You should see a message.
- Use only the keyboard: **Tab** moves on, the arrow keys change the tip.
- Turn on dark style in **Settings**, **Appearance**.
- Make the window very small, then very large.

## Run the tests

![](../assets/icons/circle-check.svg) The tests do not need GTK or a window. In the same folder:

```bash
python3 -m unittest
```

You should see `Ran 4 tests` and `OK`.

## How the code works

**The maths is separate from the window.** `Tip` knows nothing about buttons, so a test can check it in a moment:

```python
tip = Tip(Decimal("850"), 10)
self.assertEqual(tip.amount, Decimal("85.00"))
self.assertEqual(tip.total, Decimal("935.00"))
```

**Typed text is checked first.** `parse_bill` gives back `None` for text such as `abc`, and the window then shows a message. It also accepts a comma when your region writes `99,50`, and digits from other scripts, such as Arabic.

**A window is boxes inside boxes:**

```text
Adw.ApplicationWindow
  Adw.ToolbarView
    Adw.HeaderBar            the bar at the top, with the close button
    Gtk.ScrolledWindow       scrolls when the window is small
      Adw.Clamp              keeps the content from getting too wide
        Gtk.Box              puts the parts below each other
          EntryRow, Label, CheckButtons, ActionRows
```

Each part is a **widget**. libadwaita's widgets start with `Adw`, and GTK's with `Gtk`.

**A signal says that something happened.** You connect your own method to it:

```python
self.bill.connect("changed", self.show_result)
```

GTK calls `show_result` each time the text changes. That one method reads the box and the chosen button, and works everything out again. Nothing is stored twice, so the total cannot be out of date.

**Buttons in one group work together.** `Gtk.CheckButton` with a `group` becomes a round radio button, and only one of them can be on. GTK switches the old button off before the new one is on, so for a moment none is chosen. `show_result` skips that moment.

**The message is also spoken.** Screen readers do not notice that a new line of text appeared. `announce` tells them:

```python
self.announce(self.message.get_label(), Gtk.AccessibleAnnouncementPriority.MEDIUM)
```

The window says it, not the label, because GTK can drop a message from a widget that was hidden until now. This was not tried with a screen reader yet.

**The last lines start the app.** `if __name__ == "__main__":` means: only when this file is started, not when another file imports it.

## Make it yourself

Starting from an empty file teaches you more than running a finished one.

1. Make a new folder. Write `tip.py` first, without looking, then compare it with the example.
2. Copy the tests and run them until they pass.
3. Start the window from [your first window](01-setup.md#your-first-window), and replace the button with an `Adw.EntryRow`.
4. Add one part at a time, and run the app after each one.

## Practice

1. Add a 25% choice.
2. Split the total between people. Use an [`Adw.SpinRow`](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/class.SpinRow.html) for the number of people.
3. Before you change the window, write a test for the split, including a total that does not divide evenly.
4. Add a button that copies the total: `self.get_clipboard().set("935.00")`.
5. Remember the last tip after the app closes. See [Settings](06-data.md#settings).

---

Previous: [Python basics](02-python.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)
