Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)

# ![Test and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/07-quality.svg)

Find problems before other people do.

**On this page:** [Automated tests](#automated-tests) · [Let GitHub test it](#let-github-test-it) · [Test it yourself](#test-it-yourself) · [Find a bug](#find-a-bug) · [Accessibility](#accessibility) · [Speed and size](#speed-and-size) · [Privacy](#privacy) · [Security](#security)

## Automated tests

A test runs a piece of your code and checks the answer. This guide uses two kinds:

| | Quick test | Window test |
|---|---|---|
| Where | The `.Tests` project of each example | [`.github/windows-checks/UITests`](../../.github/windows-checks/UITests) |
| Runs | In seconds, without a window | The real app, in about a minute |
| Good for | Maths, input checks, view models, the database | The paths that matter most |
| Made with | MSTest | MSTest and [FlaUI](https://github.com/FlaUI/FlaUI) |

Write mostly quick tests. That is why the examples keep their rules in a separate `.Core` project.

![](../assets/icons/circle-check.svg) One quick test from [Project 1](examples/01-tip-calculator/TipCalculator.Tests/TipTests.cs) looks like this:

```csharp
[TestMethod]
public void AddsTenPercent()
{
    var tip = new Tip(850m, 10);
    Assert.AreEqual(85m, tip.Amount);
    Assert.AreEqual(935m, tip.Total);
}
```

**The window tests found what the quick tests could not.** While these examples were being made, both apps passed every quick test and then crashed in real use. One crash only happened in the release build. So test the version that you give to people, not only the one on your screen.

**Avoid WinAppDriver.** Many tutorials use it, but Microsoft no longer works on it ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/testing/)).

## Let GitHub test it

![](../assets/icons/circle-check.svg) GitHub can build your app on Windows and use it each time you push. That is free for public repositories. It has Intel and AMD machines, and Arm ones.

Copy [`windows-check.yml`](../../.github/workflows/windows-check.yml) and the folder [`windows-checks`](../../.github/windows-checks) as a start. Delete the jobs `pages` and `first-steps`, which only check this guide, and change the `guides/windows/...` paths and the app names to your own. Then replace the two tests in `UITests/AppTests.cs` with tests for your own app, because they look for the buttons and words of the two examples. You can keep `RunningApp.cs`, and you can delete the folder `PageCode`.

This also helps if you have a Mac or Linux computer. You write the code, and GitHub's Windows computer builds it and sends you pictures.

## Test it yourself

- [ ] Use the app with the **keyboard only**
- [ ] Make the window tiny, then full screen, then snap it to one half
- [ ] Type nothing, very long text, and emoji
- [ ] Change the Windows region to one that writes `1,5`, such as Germany
- [ ] Turn off the internet while the app loads something
- [ ] Use dark mode, a contrast theme, and the largest text
- [ ] Move the window to a second screen with another scale
- [ ] Let the PC sleep, wake it, and continue
- [ ] Install the new version over the old one, with data already saved
- [ ] Try it on a **clean** Windows that has none of your tools. [Windows Sandbox](https://learn.microsoft.com/en-us/windows/security/application-security/application-isolation/windows-sandbox/) is good for this, and it is part of Windows Pro
- [ ] Test the **Release** build

## Find a bug

1. Make it happen again, and write down the exact steps.
2. Start the app with **F5** in Visual Studio. When it crashes, the program stops at the line.
3. Read the exception from the top, then find the first line with **your** code in the **Call Stack** window.
4. Check your guess. Click beside a line number to add a **breakpoint**. The app stops there, and you can look at each value.
5. Fix one thing, then repeat the steps.
6. Write a test, so the bug cannot come back unnoticed.

**It closes at once, without a message?** Open **Event Viewer** from the Start menu, then **Windows Logs**, **Application**. Look for **.NET Runtime** at the time of the crash. That is how the crashes in these examples were found.

Without Visual Studio, `winapp run --debug-output` shows debug messages in the terminal ![](../assets/icons/book-open.svg).

Do not log passwords, tokens or personal data.

## Accessibility

Many people use Windows with a screen reader, large text or strong contrast. The built-in controls already do much of this work, so use them where you can.

- [ ] **Keyboard:** **Tab** reaches everything, in an order that makes sense, and you can see where you are
- [ ] **Narrator:** press **Windows + Ctrl + Enter** and use your app without looking
- [ ] **Names:** give each text box a `Header`, and each icon button an `AutomationProperties.Name`. In a list, say which line: "Delete Buy rice", not "Delete"
- [ ] **Large text:** 225% in **Settings**, **Accessibility**, **Text size**
- [ ] **Contrast:** at least 4.5 to 1 for normal text. Try a contrast theme too
- [ ] **Colour:** never show a meaning with colour alone. Add a word or a shape

**Let a tool check the basics.** [Accessibility Insights for Windows](https://accessibilityinsights.io/docs/windows/overview/) is free, and its **FastPass** takes a few minutes. The window tests of this guide run the same automatic rules with the package `Axe.Windows` ![](../assets/icons/circle-check.svg). Automatic rules only find part of the problems, so also try it yourself.

## Speed and size

- Show the window first, then load data.
- Do heavy work [away from the UI thread](05-winui.md#slow-work).
- Judge speed on the **Release** build, started without the debugger.
- **Trimming** makes the app smaller by removing code that looks unused. It can remove too much. In [Project 2](examples/02-task-list/TaskList/TaskList.csproj) it broke the list, and the app closed at once, so it is turned off there. Project 1 works with it. **A new WinUI project has trimming turned on for the release version**, so test that version. If it closes at once, set `PublishTrimmed` to `false` in the `.csproj` file, as Project 2 does.

## Privacy

- **Ask for as little as possible.** The best way to protect data is not to collect it.
- **Say what you do.** Tell people what you save, where, and what leaves their computer.
- **Ask before you send usage data or crash reports.**
- **Let people delete their data.** An app in a plain folder leaves its data behind when someone deletes that folder.
- **Know what your packages collect.** You answer for them too.

## Security

- [ ] There are no passwords or private keys in the app or in Git. That includes your signing file, `.pfx`
- [ ] The app does not ask for **administrator rights**. If one task needs them, move it to a small separate program ([Microsoft](https://learn.microsoft.com/en-us/windows/win32/secauthz/developing-applications-that-require-administrator-privilege))
- [ ] SQL uses `$name` slots for values
- [ ] The app uses `https` only
- [ ] It does not use `BinaryFormatter`, which can run code hidden in a file. Use JSON
- [ ] Links are checked before the app opens them. Allow `https`, not everything
- [ ] Packages come from authors you trust, and you keep them up to date

![](../assets/icons/circle-check.svg) Run this in the folder of your project, the one with the `.csproj` file. It looks for packages with known security problems. It found none in the examples:

```powershell
dotnet package list --vulnerable --include-transitive
```

.NET also warns you while it restores packages. Do not ignore `NU1903` and `NU1904`. They mean high and critical ([Microsoft](https://learn.microsoft.com/en-us/nuget/concepts/auditing-packages)).

---

Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)
