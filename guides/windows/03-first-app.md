Previous: [C# basics](02-csharp.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)

# ![Project 1: your first app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/03-first-app.svg)

Build a tip calculator with C# and WinUI, and run it on Windows.

**On this page:** [What you will make](#what-you-will-make) · [Run the finished app](#run-the-finished-app) · [Make it yourself](#make-it-yourself) · [Check it](#check-it) · [How the code works](#how-the-code-works) · [What the other files do](#what-the-other-files-do) · [Practice](#practice)

## What you will make

<img src="../assets/screens/windows-tip-calculator.png" alt="Tip calculator window with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="420">

You type a bill, choose a tip, and see the total.

The finished code is in [`examples/01-tip-calculator`](examples/01-tip-calculator). It has three small projects, tied together by the file `TipCalculator.slnx`, a **solution**:

| File | Job |
|---|---|
| [`TipCalculator.Core/Tip.cs`](examples/01-tip-calculator/TipCalculator.Core/Tip.cs) | The maths and the input check. No window code |
| [`TipCalculator/MainPage.xaml`](examples/01-tip-calculator/TipCalculator/MainPage.xaml) | What is in the window |
| [`TipCalculator/MainPage.xaml.cs`](examples/01-tip-calculator/TipCalculator/MainPage.xaml.cs) | What happens when you type or choose |
| [`TipCalculator.Tests/TipTests.cs`](examples/01-tip-calculator/TipCalculator.Tests/TipTests.cs) | Checks the maths and the input |

## Run the finished app

1. Download this repository, if you have not already. Without Git, use the green **Code** button on GitHub, choose **Download ZIP** and unpack it. Open the folder `dwen-skills-main` until you see the folder `guides` in it. Right-click an empty place there and choose **Open in Terminal**. Then leave out `dwen-skills/` at the start of the paths in this guide. With [Git](../web/01-setup.md#install-the-tools), run this in your home folder:

```powershell
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. Start it in one of two ways. [Developer Mode](01-setup.md#turn-on-developer-mode) must be on for both.

**In the terminal** ![](../assets/icons/circle-check.svg)

```powershell
cd dwen-skills/guides/windows/examples/01-tip-calculator/TipCalculator
```

```powershell
winapp run
```

The first time, it downloads the Windows App SDK, which can take a few minutes.

**In Visual Studio** ![](../assets/icons/book-open.svg)

Open `TipCalculator.slnx`. At the top, choose **x64** for Intel and AMD, or **ARM64** for Arm. Check that the start button says **TipCalculator (Package)**, then press **F5**.

**Try these:**

- Type `850` with a 10% tip. The total should be `935.00`. Your Windows region may write it with a comma.
- Type `1.2.3`. You should see a message.
- Use only the keyboard: **Tab** to move, the arrow keys to choose.
- Turn on dark mode in **Settings**, **Personalization**, **Colors**.

## Make it yourself

![](../assets/icons/book-open.svg) Starting from an empty project teaches you more than opening a finished one.

1. Make a new app named `TipCalculator`, as in [Way 1](01-setup.md#way-1-command-line) or [Way 2](01-setup.md#way-2-visual-studio), and run it once. If this works, your setup is fine.
2. Add a file `Tip.cs` next to `MainPage.xaml`, and copy the example's code into it. One project is enough while you learn. The example uses a second one so that the tests stay simple.
3. Replace everything in `MainPage.xaml` with the example's file, then do the same with `MainPage.xaml.cs`. Both say `TipCalculator` at the top, so they only fit if your project has that name.
4. Run it.

## Check it

![](../assets/icons/circle-check.svg) Run these in the folder `01-tip-calculator`:

| Command | What it does |
|---|---|
| `dotnet build TipCalculator.slnx -p:Platform=x64` | Builds everything. On an Arm PC, use `ARM64` |
| `dotnet test --project TipCalculator.Tests` | Runs 11 quick tests of the maths and the input |

In Visual Studio, open **Test**, **Test Explorer**, and press **Run All**.

## How the code works

**The maths is separate from the window.** `Tip` does not know about buttons or text boxes, so a test can check it without opening the app.

```csharp
var tip = new Tip(850m, 10);
Assert.AreEqual(85m, tip.Amount);
Assert.AreEqual(935m, tip.Total);
```

**A page has two files.** `MainPage.xaml` says what is there. `MainPage.xaml.cs`, the **code-behind**, says what it does. A name joins them:

```xml
<TextBox x:Name="BillBox" Header="Bill" />
```

```csharp
BillBox.TextChanged += (_, _) => ShowResult();
```

Read the second one as: each time the text changes, show the result again.

**Nothing is stored twice.** `ShowResult` reads the box and the choice, and works out the tip and the total. They can never be out of date.

**Typed text is checked first.** `ParseBill` returns `null` for text such as `abc`. The app then shows a message in place of a wrong total. It also accepts a comma, when your Windows region uses one, and digits of other scripts, such as Arabic.

**The message is an `InfoBar`.** It has a colour, an icon and words, so nobody has to depend on the colour. It also tells screen readers when it opens. My first version used plain red text with my own code for screen readers, and the app crashed when the message went away. The automatic test found it. Use the built-in control when there is one.

## What the other files do

| File | Job |
|---|---|
| [`TipCalculator.csproj`](examples/01-tip-calculator/TipCalculator/TipCalculator.csproj) | The project: .NET version, Windows versions and packages |
| [`App.xaml`](examples/01-tip-calculator/TipCalculator/App.xaml) and `App.xaml.cs` | Start the app and open the window |
| [`MainWindow.xaml`](examples/01-tip-calculator/TipCalculator/MainWindow.xaml) and `MainWindow.xaml.cs` | The window, its title bar and its background. The page sits inside it |
| [`Package.appxmanifest`](examples/01-tip-calculator/TipCalculator/Package.appxmanifest) | Tells Windows the app's name, icons, version and permissions |
| [`app.manifest`](examples/01-tip-calculator/TipCalculator/app.manifest) | Keeps the app sharp on screens with a different scale |
| `Assets/` | The icons |
| `bin/` and `obj/` | Made by the build. Do not put them in Git |

**Two Windows versions in one project** confuse everyone at first:

| Setting | Here | Meaning |
|---|---|---|
| `TargetFramework` | `net10.0-windows10.0.26100.0` | .NET 10, and the Windows parts available while building |
| `TargetPlatformMinVersion` | `10.0.17763.0` | The oldest Windows that can install the app: Windows 10, version 1809 |

Windows 11 also calls itself 10.0 inside. That is normal.

## Practice

1. Add a 25% choice. You must change it in two files. Which ones?
2. Split the total between people. Before you change the window, write a test for it, including a total that does not divide evenly.
3. Remember the last tip after the app closes. See [Settings](06-data.md#settings).

---

Previous: [C# basics](02-csharp.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)
