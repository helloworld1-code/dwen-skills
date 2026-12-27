# ![Windows development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/windows-title.svg)

Build two Windows apps with C# and WinUI 3, then learn how to share them and put them in the Microsoft Store.

**Last checked:** December 25, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free · **Cost to publish in the Microsoft Store:** free

**This guide is independent.** It is not affiliated with, authorized, sponsored or approved by Microsoft Corporation.

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real Windows system. [What was tested](10-tested.md#what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

**Please know this first:** both apps were built and used on GitHub's Windows computers, by automatic tests. The steps inside Visual Studio were **not clicked through**, and nothing was sent to the Microsoft Store.

## Which path is yours?

You need Windows to run a Windows app. Find your computer here, then open [Set up your computer](01-setup.md).

| Your computer | Learn C# | Build and run Windows apps |
|---|---|---|
| Windows 11 PC, Intel or AMD | Yes | Yes |
| Windows 11 PC with an Arm chip, such as Snapdragon | Yes | Yes |
| Windows 10 PC | Yes | With the command line tools. Visual Studio 2026 lists only Windows 11 |
| Mac with Apple silicon | Yes | Inside a virtual machine with Windows 11 for Arm |
| Mac with Intel | Yes | Not a good base. Apple's Boot Camp only installs Windows 10 |
| Linux PC or Chromebook | Yes | No. Let [GitHub build it](07-quality.md#let-github-test-it), or use a Windows PC |

## Pages

New to Windows apps? Read them in order.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your device and its limits, what to download, and your first empty app |
| 2 | [C# basics](02-csharp.md) | The parts of the C# language you need first |
| 3 | [Project 1: your first app](03-first-app.md) | Build a tip calculator with C# and WinUI |
| 4 | [Project 2: a task list that remembers](04-task-list.md) | Save tasks in a database on the computer |
| 5 | [WinUI ideas you need](05-winui.md) | Layout, showing data, lists, pages, colours and slow work |
| 6 | [Save and load data](06-data.md) | Settings, files, databases, secrets and loading from the internet |
| 7 | [Test and protect your app](07-quality.md) | Tests, finding bugs, accessibility, privacy and security |
| 8 | [Share and publish your app](08-publish.md) | Folders, installers, signing, the Store, costs and coming deadlines |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## WinUI or something else?

| | Made with | Choose it when |
|---|---|---|
| **WinUI 3**, used here | C# and XAML | You want a new app that looks and feels like Windows 11. Microsoft [recommends it](https://learn.microsoft.com/en-us/windows/apps/get-started/plan-your-app) for new Windows apps |
| WPF | C# and XAML | You work on an existing WPF app. It is mature and still supported |
| WinForms | C# | You work on an existing WinForms app, or want to drag buttons onto a form |
| .NET MAUI | C# and XAML | One app for Windows, macOS, iPhone and Android |
| Electron, or [Tauri](https://tauri.app/) | HTML, CSS and JavaScript. Tauri adds Rust | You know web development. Start with the [web guide](../web/README.md) |
| UWP | C# and XAML | You already have a UWP app, or make apps for Xbox. For new Windows apps, Microsoft prefers WinUI |

If you already have a WPF or WinForms app, Microsoft's advice is to keep it and add new parts, not to rewrite it.

## What you will make

| Tip calculator | Task list |
|---|---|
| <img src="../assets/screens/windows-tip-calculator.png" alt="Tip calculator window with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="380"> | <img src="../assets/screens/windows-task-list.png" alt="Task list window with one finished task, one open task and the text 1 left to do" width="380"> |
| [Build it](03-first-app.md) | [Build it](04-task-list.md) |

Both pictures come from the real apps on Windows Server 2025, which looks like Windows 11. The finished code is in [`examples/`](examples/).

---

Microsoft, Microsoft Store, Visual Studio and Windows are trademarks of the Microsoft group of companies.
