# ![Android development guide](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/android-title.svg)

Build two Android apps with Kotlin and Jetpack Compose, then learn how to put an app on Google Play.

**Last checked:** December 25, 2026 · **Level:** beginner to intermediate · **Cost to learn:** free · **Cost to publish:** 25 USD, once

How to read the labels in this guide:

- ![](../assets/icons/circle-check.svg) **Run:** I ran this on a real machine or in an Android emulator. [What was tested](10-tested.md#what-was-tested) says which one.
- ![](../assets/icons/book-open.svg) **From official docs, not run:** taken from the linked official page, but not tried here.

**Please know this first:** both apps were built and used in Google's Android emulator on GitHub's computers, by automatic tests. They were **not tried on a real phone**, and the steps inside Android Studio were not clicked through.

## Which path is yours?

You can make Android apps on Windows, Mac or Linux. The **emulator**, a pretend phone on your screen, needs a much stronger computer than the editor does. A real Android phone works just as well. Find your computer here, then open [Set up your computer](01-setup.md).

| Your computer | Write and build apps | Use the emulator |
|---|---|---|
| ![](../assets/icons/logos/windows.svg) Windows PC, Intel or AMD | Yes, with 8 GB of memory | With 16 GB of memory and a graphics card with 4 GB of its own |
| ![](../assets/icons/logos/apple.svg) Mac with Apple silicon | Yes, with 8 GB | With 16 GB |
| ![](../assets/icons/logos/apple.svg) Mac with Intel | Yes for now. Google is ending support, with no date given | With 16 GB |
| ![](../assets/icons/logos/linux.svg) Linux PC, Intel or AMD | Yes, with 8 GB | With 16 GB and a graphics card with 4 GB of its own |
| Chromebook | On some models | Use a real phone |
| Windows or Linux on ARM | Not supported | Not supported |

## Pages

New to Android? Read them in order.

| | Page | What is in it |
|---|---|---|
| 1 | [Set up your computer](01-setup.md) | Your device and its limits, what to download, and connecting a phone |
| 2 | [Kotlin basics](02-kotlin.md) | The parts of the Kotlin language you need first |
| 3 | [Project 1: your first app](03-first-app.md) | Build a tip calculator with Kotlin and Compose |
| 4 | [Project 2: a task list that remembers](04-task-list.md) | Save tasks in a database on the phone |
| 5 | [Compose ideas you need](05-compose.md) | State, shared data, lists, colours and moving between screens |
| 6 | [Save and load data](06-data.md) | Settings, databases, secrets and loading from the internet |
| 7 | [Test and protect your app](07-quality.md) | Tests, finding bugs, accessibility, privacy and security |
| 8 | [Put it on Google Play](08-publish.md) | Accounts, costs, the 12-tester rule and coming deadlines |
| 9 | [Errors and next steps](09-help.md) | Fixes for common errors, and what to learn after this |
| 10 | [What was tested, and sources](10-tested.md) | What was run, what was not, and the official pages used |

## Kotlin or something else?

| | ![](../assets/icons/logos/kotlin.svg) Kotlin and Compose | ![](../assets/icons/logos/expo.svg) Expo and React Native |
|---|---|---|
| Made by | Google and JetBrains | Expo, and the React Foundation with its community |
| Language | Kotlin | TypeScript or JavaScript |
| Works on iPhone too | Not with this guide's setup | Yes, mostly the same code |
| New Android features | First | Later, or through extra native code |
| Choose it when | You want the most Android-like app, widgets or a watch app | You know React, or want iPhone too |

This guide teaches Kotlin and Compose. For Expo, see [Project 2 in the iOS guide](../ios/04-expo.md). That project also has Android settings, but it was not tested on Android. [Flutter](https://docs.flutter.dev/) is another choice that covers both phones.

## What you will make

| Tip calculator | Task list |
|---|---|
| <img src="../assets/screens/android-tip-calculator.png" alt="Tip calculator on an Android phone with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="260"> | <img src="../assets/screens/android-task-list.png" alt="Task list on an Android phone with one finished task, one open task and the text 1 left to do" width="260"> |
| [Build it](03-first-app.md) | [Build it](04-task-list.md) |

Both pictures come from the Android 17 emulator. The finished code is in [`examples/`](examples/).

---

The Android robot is reproduced or modified from work created and shared by Google and used according to terms described in the Creative Commons 3.0 Attribution License. Android and Google Play are trademarks of Google LLC. This guide is not made or approved by Google.
