# ![iOS development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/ios-title.svg)

Build an iPhone app with Swift, build another one from any computer, then learn how to put an app on the App Store.

**Last checked:** December 26, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free · **Cost to publish:** 99 USD a year

**"iOS development" is an independent guide and has not been authorized, sponsored, or otherwise approved by Apple Inc.**

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real machine. [What was tested](10-tested.md#what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

**Please know this first:** both example apps were built with Xcode on GitHub's Macs and used by automated tests in Apple's **iPhone simulator**. They were **not yet run on a real iPhone**, and nobody clicked through the steps inside Xcode. Those steps are marked as not run.

## Which path is yours?

What you can do depends on your computer. Find yours, then open [Set up your computer](01-setup.md) for the details.

| Your computer | Project 1: Swift app | Project 2: Expo app | Upload to the App Store |
|---|---|---|---|
| ![](../assets/icons/logos/apple.svg) Mac with Apple silicon | Yes, on an iPhone or the simulator | Yes | Yes |
| ![](../assets/icons/logos/apple.svg) Mac with Intel | As a Mac app with macOS 14 or newer. On an iPhone only if your Mac runs an older Xcode | Yes | With macOS 15.6 or newer, from your Mac until April 2027. Otherwise, and after that, build in the cloud |
| ![](../assets/icons/logos/windows.svg) Windows or ![](../assets/icons/logos/linux.svg) Linux | The Swift language only, not the screen | Yes | Yes, by building in the cloud |

## Pages

New to iOS? Read them in order. No Mac? Read page 1, then go to page 4.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your device and its limits, what to download, and installing it |
| 2 | [Swift basics](02-swift.md) | The parts of the Swift language you need first |
| 3 | [Project 1: your first app](03-first-app.md) | Build a tip calculator with Swift and SwiftUI |
| 4 | [Project 2: an app from any computer](04-expo.md) | Run a task list with a database on your iPhone, using Expo and React Native |
| 5 | [SwiftUI ideas you need](05-swiftui.md) | State, bindings, shared data, lists and moving between screens |
| 6 | [Save and load data](06-data.md) | Settings, databases, secrets and loading from the internet |
| 7 | [Test and protect your app](07-quality.md) | Tests, finding bugs, accessibility, privacy and security |
| 8 | [Put it on the App Store](08-publish.md) | Accounts, costs, TestFlight, review and coming deadlines |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## Swift or Expo?

There are two good ways to make an iPhone app. This guide teaches both, because your computer may decide for you.

| | ![](../assets/icons/logos/swift.svg) Swift and SwiftUI | ![](../assets/icons/logos/expo.svg) Expo and React Native |
|---|---|---|
| Made by | Apple | Expo, and the React Foundation with its community |
| Language | Swift | TypeScript or JavaScript |
| Computer | A Mac | Mac, Windows or Linux |
| Works on Android too | No, you write that app separately | Yes, mostly the same code |
| New Apple features | First, on release day | Later, or through extra native code |
| Choose it when | You want the most Apple-like app, widgets or a watch app | You know React, have no recent Mac, or want Android too |

[Flutter](https://docs.flutter.dev/) and [Capacitor](https://capacitorjs.com/) are other cross-platform choices. This guide does not cover them.

## What you will make

| Tip calculator (Swift) | Task list (Expo) |
|---|---|
| <img src="../assets/screens/ios-tip-calculator.png" alt="Tip calculator on an iPhone with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="260"> | <img src="../assets/screens/ios-task-app.png" alt="Task list on an iPhone with one finished task, one open task and the text 1 left to do" width="260"> |
| [Build it](03-first-app.md) | [Run it](04-expo.md) |

Both pictures come from Apple's iPhone simulator.

The finished code for both is in [`examples/`](examples/).

---

Apple, iPhone, iPad, Mac, macOS, Xcode, Swift and SwiftUI are trademarks of Apple Inc., registered in the U.S. and other countries and regions. IOS is a trademark or registered trademark of Cisco in the U.S. and other countries.
