# ![macOS development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/macos-title.svg)

Build two Mac apps with Swift and SwiftUI, then learn how to share them and put them in the Mac App Store.

**Last checked:** December 26, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free · **Cost to publish:** 99 USD a year for the Apple Developer Program

**"macOS development" is an independent guide and has not been authorized, sponsored, or otherwise approved by Apple Inc.**

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real Mac. [What was tested](10-tested.md#what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

**Please know this first:** both apps were built and used on an Intel Mac with macOS 15, without Xcode. GitHub's Macs also built them on macOS 26 and 27 and ran their quick tests, but **nobody has used the windows on macOS 26 or 27 yet**. The steps inside Xcode were **not clicked through**, and nothing was sent to Apple for notarization or to the Mac App Store.

## Which path is yours?

You need a Mac to build a Mac app. Find your computer here, then open [Set up your computer](01-setup.md).

| Your computer | Learn Swift | Build and run Mac apps |
|---|---|---|
| Mac with Apple silicon (M1 or newer, or A18 Pro) | Yes | Yes, with the newest Xcode |
| Mac with Intel, on macOS 15 or 26 | Yes | Yes, with an older Xcode or without Xcode |
| Mac with Intel, on macOS 14 | Yes | Yes, with Xcode 16.2 or without Xcode |
| Mac that stops at macOS 13, such as MacBook Pro 2017 | Yes | Not these examples. They need macOS 14 |
| iPad | Yes, with Swift Playground | No. Its official page only describes iPhone and iPad apps |
| Windows or Linux PC | Yes | No. Let [GitHub build it](07-quality.md#let-github-test-it), or rent a Mac |

## Pages

New to Mac apps? Read them in order.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your Mac and its limits, what to download, and your first window |
| 2 | [Swift basics](02-swift.md) | The parts of the Swift language you need first |
| 3 | [Project 1: your first app](03-first-app.md) | Build a tip calculator with SwiftUI |
| 4 | [Project 2: a task list that remembers](04-task-list.md) | Save tasks in a database on the Mac |
| 5 | [SwiftUI ideas you need](05-swiftui.md) | State, windows, menus, settings, sidebars, tables and files |
| 6 | [Save and load data](06-data.md) | Settings, files, databases, secrets, the sandbox and the internet |
| 7 | [Test and protect your app](07-quality.md) | Tests, finding bugs, accessibility, privacy and security |
| 8 | [Share and publish your app](08-publish.md) | App bundles, icons, signing, notarization, the Store and deadlines |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## SwiftUI or something else?

| | Made with | Choose it when |
|---|---|---|
| **SwiftUI**, used here | Swift | You want a new app that looks and feels like a Mac app, and maybe an iPhone version later |
| [AppKit](https://developer.apple.com/documentation/appkit) | Swift or Objective-C | You need something SwiftUI does not offer, or work on an existing app. Apple still updates it, and both can be used in one app |
| [Mac Catalyst](https://developer.apple.com/documentation/uikit/mac-catalyst) | Swift | You already have an iPad app |
| iPhone or iPad app, unchanged | Swift | It can run on Macs with Apple silicon, but not on Intel |
| [Electron](https://www.electronjs.org/) or [Tauri](https://tauri.app/) | HTML, CSS and JavaScript. Tauri adds Rust | You know web development and also want Windows and Linux. Start with the [web guide](../web/README.md) |
| [Flutter](https://docs.flutter.dev/reference/supported-platforms) | Dart | One app for many systems. It is phasing out Intel Macs |
| [.NET MAUI](https://dotnet.microsoft.com/en-us/platform/support/policy/maui) | C# and XAML | You know C#. It uses Mac Catalyst |
| [Qt](https://doc.qt.io/qt-6/macos.html) | C++ | Large cross-platform programs |

## What you will make

| Tip calculator | Task list |
|---|---|
| <img src="../assets/screens/macos-tip-calculator.png" alt="Tip calculator window with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="380"> | <img src="../assets/screens/macos-task-list.png" alt="Task list window with one finished task, one open task and the text 1 left to do" width="380"> |
| [Build it](03-first-app.md) | [Build it](04-task-list.md) |

Both pictures come from the real apps on macOS 15. On macOS 26 and 27, windows and controls have a newer look. The finished code is in [`examples/`](examples/).

---

Mac, macOS, Finder, Xcode, Swift and SwiftUI are trademarks of Apple Inc., registered in the U.S. and other countries and regions.
