Previous: [Swift basics](02-swift.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)

# ![Project 1: your first app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/03-first-app.svg)

Build a tip calculator with SwiftUI, and run it on your Mac.

**On this page:** [What you will make](#what-you-will-make) · [Run the finished app](#run-the-finished-app) · [Make it yourself](#make-it-yourself) · [Check it](#check-it) · [How the code works](#how-the-code-works) · [What makes it a Mac app](#what-makes-it-a-mac-app) · [Practice](#practice)

## What you will make

<img src="../assets/screens/macos-tip-calculator.png" alt="Tip calculator window with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="400">

You type a bill, choose a tip, and see the total. A button copies the total, so you can paste it somewhere else.

The finished code is in [`examples/01-tip-calculator`](examples/01-tip-calculator):

| File | Job |
|---|---|
| [`Package.swift`](examples/01-tip-calculator/Package.swift) | Says what to build, and the oldest macOS it supports |
| [`Tip.swift`](examples/01-tip-calculator/Sources/TipCalculator/Tip.swift) | The maths and the input check. No window code |
| [`ContentView.swift`](examples/01-tip-calculator/Sources/TipCalculator/ContentView.swift) | What is in the window |
| [`TipCalculatorApp.swift`](examples/01-tip-calculator/Sources/TipCalculator/TipCalculatorApp.swift) | Starts the app and opens the window |
| [`TipTests.swift`](examples/01-tip-calculator/Tests/TipCalculatorTests/TipTests.swift) | Checks the maths and the input |

## Run the finished app

1. Download this repository, if you have not already. Without Git, use the green **Code** button on GitHub and choose **Download ZIP**. Then use `dwen-skills-main` in place of `dwen-skills` in the paths of this guide. With Git, run this in Terminal:

```bash
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. Start it in one of three ways.

**In Terminal** ![](../assets/icons/circle-check.svg)

Terminal starts in your home folder. If you downloaded the ZIP, open it in Finder, then type `cd ~/Downloads` first.

```bash
cd dwen-skills/guides/macos/examples/01-tip-calculator
```

```bash
swift run
```

The first build took about three minutes on an old Intel Mac. Later ones are much faster.

**As an app that you can double-click** ![](../assets/icons/circle-check.svg)

Go one folder up, to `examples`, and run the script. It makes `TipCalculator.app` in the folder `01-tip-calculator/build`:

```bash
cd ..
```

```bash
./make-app.sh 01-tip-calculator
```

```bash
open 01-tip-calculator/build/TipCalculator.app
```

**In Xcode** ![](../assets/icons/book-open.svg)

Choose **File**, **Open**, and pick the folder `01-tip-calculator`. At the top, choose **My Mac**, then press **Command + R**.

**Try these:**

- Type `850` with a 10% tip. The total should be `935.00`. Your region may write it with a comma.
- Type `1.2.3`. You should see a message, and the window grows to fit it.
- Press **Shift + Command + C**, then paste into another app.
- Turn on dark mode in **System Settings**, **Appearance**.

## Make it yourself

![](../assets/icons/book-open.svg) Starting from an empty project teaches you more than opening a finished one.

1. Make a new app named `TipCalculator`, as in [Your first window](01-setup.md#your-first-window), and run it once. If this works, your setup is fine.
2. Add a file `Tip.swift` next to the app file, and copy the example's code into it.
3. Add `ContentView.swift`, or replace the one that Xcode made. Type it yourself, one section at a time, and run the app after each one.
4. In the app file, show `ContentView()` in the window, as the example does.

## Check it

![](../assets/icons/circle-check.svg) In the folder `01-tip-calculator`:

```bash
swift test
```

It runs 4 tests of the maths and the input. One of them tries 8 kinds of wrong text. In Xcode, press **Command + U**.

## How the code works

**The maths is separate from the window.** `Tip` does not know about buttons or text boxes, so a test can check it without opening the app.

```swift
let tip = Tip(bill: 850, percent: 10)
#expect(tip.amount == 85)
#expect(tip.total == 935)
```

**You describe the window, and SwiftUI draws it.** `body` says what the window looks like for the current values. When a value marked `@State` changes, SwiftUI works out the window again.

```swift
@State private var billText = ""
@State private var percent = 10

private var tip: Tip? {
    Tip.parseBill(billText).map { Tip(bill: $0, percent: percent) }
}
```

**Nothing is stored twice.** Only the typed text and the chosen percent are kept. The tip and the total are worked out from them, so they can never be out of date.

**The `$` is a two-way link.** `TextField("Bill", text: $billText)` shows the text, and also writes back what you type.

**Typed text is checked first.** `parseBill` returns `nil` for text such as `abc`, and the window shows a message in place of a wrong total. It accepts a comma when your region uses one, and digits of other scripts, such as Arabic.

**The message has an icon and words.** Nobody has to depend on a colour to understand it.

## What makes it a Mac app

The same maths runs in the [iOS guide](../ios/03-first-app.md). The window is different, because people use a Mac differently:

| In the code | Why |
|---|---|
| `Window(...)` | One window. The app quits when you close it. An app with many windows uses `WindowGroup` and stays open ([Apple](https://developer.apple.com/documentation/swiftui/window)) |
| `.formStyle(.grouped)` | The look of System Settings, with labels on the left |
| `.windowResizability(.contentSize)` | A calculator has nothing to show in a bigger window, so the window fits its content |
| `.toolbar { ... }` | Puts the button in the title bar, where Mac users look for it |
| `.keyboardShortcut("c", modifiers: [.command, .shift])` | Mac users expect to work from the keyboard. `Command + C` alone is already used for copying selected text |
| `.help("...")` | A tip that appears when the pointer rests on the button |
| `.textSelection(.enabled)` | Lets people select the result with the mouse |
| `setActivationPolicy(.regular)` | Only for `swift run`. Without an app bundle, macOS does not know that this program has a window |

## Practice

1. Add a 25% choice. How many places must you change?
2. Split the total between people. Before you change the window, write a test for it, including a total that does not divide evenly.
3. Remember the last tip after the app closes. See [Settings](06-data.md#settings).
4. Add a menu command that does the same as the copy button. See [Menus](05-swiftui.md#menus).

---

Previous: [Swift basics](02-swift.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)
