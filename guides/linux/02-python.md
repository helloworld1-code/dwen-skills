Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

# ![Python basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/02-python.svg)

The parts of Python you need before your first app. This page works on Linux, Windows and Mac.

**On this page:** [Try it](#try-it) · [What each part means](#what-each-part-means) · [The words you will meet](#the-words-you-will-meet) · [Extra packages](#extra-packages) · [Where to learn more](#where-to-learn-more)

## Try it

![](../assets/icons/book-open.svg) Make a new file named `basics.py` with this in it. You need Python 3.10 or newer:

```python
from dataclasses import dataclass


# 1. A class groups values that belong together. @dataclass writes the boring parts.
@dataclass
class Task:
    title: str
    done: bool = False


# 2. A function takes values in and gives one back.
def read_number(text):
    try:
        return int(text)
    except ValueError:
        return None  # None means "no value".


# 3. A variable holds a value.
shop = "Corner Cafe"
visits = 0
visits += 1
print(f"{shop}: visit {visits}")

# 4. A list holds many values. This picks some of them.
tasks = [Task("Buy rice"), Task("Call home")]
tasks[0].done = True
still_open = [task.title for task in tasks if not task.done]
print("Open:", ", ".join(still_open))

# 5. Check for None before you use a value that may be missing.
number = read_number("12")
print("Not a number" if number is None else f"Number: {number}")

# 6. match picks one case. The _ line catches everything else.
match len(tasks):
    case 0:
        print("Nothing to show")
    case 1:
        print("Showing 1 task")
    case count:
        print(f"Showing {count} tasks")
```

Open a terminal in that folder and run it:

```bash
python3 basics.py
```

You should see:

```text
Corner Cafe: visit 1
Open: Call home
Number: 12
Showing 2 tasks
```

**Practice:** change `"12"` to `"twelve"` and run it again. Then add a third task that is already done. Guess the output before you look.

## What each part means

| Idea | In the example | Remember |
|---|---|---|
| Indentation | The four spaces under `def` | They are part of the language. They say which lines belong together |
| Text with values inside | `f"{shop}"` | The `f` before the quotes makes it work |
| Class | `Task` | A plan for objects. `Task("Buy rice")` makes one |
| Function | `read_number(text)` | Without `return`, it gives back `None` |
| Error handling | `try` and `except` | Name the error you expect. A bare `except:` hides real mistakes |
| List comprehension | `[... for ... if ...]` | A short way to make a new list from an old one |
| Match | `match len(tasks)` | The first case that fits is used |

In `match`, a plain name such as `count` fits everything and takes the value. `_` also fits everything, but keeps nothing.

**Python does not check types before it runs.** `title: str` is a note for people and tools. Your app finds a wrong type only when it reaches that line, so [tests](07-quality.md#automated-tests) matter more than in Swift or C#.

**Use `Decimal` for money.** A normal number with a dot stores most decimals as a near value, so small errors can build up. Write `Decimal("99.50")`, with the quotes.

## The words you will meet

- **Method:** a function that belongs to an object, such as `button.set_label("OK")`.
- **`self`:** the object that a method works on. Python puts it in for you.
- **`__init__`:** the method that runs when an object is made.
- **Property:** a value of an object. In GTK you can set many at once: `Gtk.Button(label="OK")`.
- **`lambda`:** a small function without a name.
- **Decorator:** a line with `@` above a function or class that adds something to it.
- **Module:** one Python file. `import` brings it in.
- **`with`:** uses something and closes it afterwards, also when an error happens.

You do not need to master these today.

## Extra packages

Python's own library already has a lot: SQLite, JSON, dates, tests and web requests. This guide's apps add only GTK.

If you do need a package from [PyPI](https://pypi.org/), use a **virtual environment**. That is a folder with packages for one project. On Ubuntu and Debian, install the tool for it first:

```bash
sudo apt install python3-venv
```

```bash
python3 -m venv --system-site-packages .venv
```

```bash
source .venv/bin/activate
```

- **`--system-site-packages`** lets the project still see GTK from your system.
- **`error: externally-managed-environment`** means that `pip` was used outside such a folder. Do not use `--break-system-packages`. It can damage tools that your system needs ([Python packaging guide](https://packaging.python.org/en/latest/specifications/externally-managed-environments/)).

## Where to learn more

- [The Python tutorial](https://docs.python.org/3/tutorial/): the official one, for people who have programmed a little.
- [Python for beginners](https://www.python.org/about/gettingstarted/): the official list of starting points.
- [The standard library](https://docs.python.org/3/library/): the full reference.

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)
