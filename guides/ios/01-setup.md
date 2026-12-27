[All pages](README.md) · Next: [Swift basics](02-swift.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/01-setup.svg)

Check what your computer can do, then download only what you need.

**On this page:** [Pick your device](#pick-your-device) · [What to download](#what-to-download) · [Install the tools](#install-the-tools) · [Set up your iPhone](#set-up-your-iphone)

## Pick your device

**Xcode** is Apple's app for building iPhone apps. It only runs on a Mac, and each version needs a certain macOS and chip. That one fact decides your path.

| Xcode | Needs macOS | Mac chip | Builds with | Test iPhone needs |
|---|---|---|---|---|
| 27.3 (current) | 26.6 or newer | Apple silicon only | iOS 27.3 SDK, Swift 6.4 | iOS 17 or newer |
| 26.6 | 26.2 or newer, up to the last macOS 26 | Intel or Apple silicon | iOS 26.5 SDK, Swift 6.3 | iOS 15 or newer |
| 26.3 | 15.6 or newer, up to the last macOS 26 | Intel or Apple silicon | iOS 26.2 SDK, Swift 6.2 | iOS 15 or newer |

Source: [Apple's Xcode requirements](https://developer.apple.com/xcode/system-requirements) and the [Xcode 27 release notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27-release-notes). The **SDK** is the set of Apple parts your app is built with. It can be newer than the oldest iPhone your app supports.

Open yours:

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**You can do everything in this guide.** Both example apps were built and tested on GitHub's Macs with Apple silicon. The steps inside Xcode come from official pages.

- **Update macOS first.** The current Xcode needs macOS 26.6 or newer. Every Mac with Apple silicon can run macOS 27 ([Apple](https://www.apple.com/os/macos/)).
- **Storage:** Xcode's download is about 3.2 GB, and the iPhone simulator is a separate download. Apple gives no total. I suggest keeping at least 40 GB free, which is my own estimate.
- **Memory:** Apple gives no minimum. If the simulator feels slow, test on a real iPhone instead.
- **Path:** do Project 1 in Xcode, then Project 2 if you want Android too.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**You can learn everything here, but the time left for publishing from this Mac is short.** Xcode 27 does not run on Intel. From **April 2027**, Apple only accepts iPhone uploads built with the iOS 27 SDK, which comes with Xcode 27 ([Apple](https://developer.apple.com/app-store/submitting/)). After that, you need a newer Mac or a cloud build to publish.

Learning and testing on your own iPhone are not affected by that rule.

| Intel Mac | Newest official macOS | Newest official Xcode |
|---|---|---|
| MacBook Pro 16-inch (2019), MacBook Pro 13-inch with four ports (2020), iMac 27-inch (2020), Mac Pro (2019) | 26 | 26.6 |
| MacBook Pro 2018 to 2020 (other models), MacBook Air 2020, iMac 2019, iMac Pro 2017, Mac mini 2018 | 15 | 26.3 |
| MacBook Air 2018 and 2019 | 14 | 16.2. Too old for uploads. It may open Project 1, but this was not tested |
| MacBook Pro 2017, MacBook 2017, iMac 2017 | 13 | 15.2. Too old for uploads and for Project 1 |

Sources: Apple's lists for macOS [26](https://support.apple.com/en-us/122867), [15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113) and [13](https://support.apple.com/en-us/102861). Apple does not name a last Xcode for Intel. This table comes from combining those lists with the Xcode requirements.

**What works on an Intel Mac**

| Task | Works? |
|---|---|
| Write and test Swift, and run Project 1 as a Mac app | Yes, on macOS 14 or newer, without Xcode if your Command Line Tools are version 26.6 or older. A MacBook Pro 2017 officially stops before macOS 14. Tested on macOS 15 ![](../assets/icons/circle-check.svg) |
| Run Project 1 in the iPhone simulator | Yes, with an Xcode from the first two rows. Tested with Xcode 26.3 on macOS 15 ![](../assets/icons/circle-check.svg) |
| Run Project 1 on a real iPhone | Yes, if that Xcode supports your iPhone's iOS version. An iPhone with iOS 27 may be too new for Xcode 26. If so, use the simulator ![](../assets/icons/book-open.svg) |
| Run Project 2 on an iPhone with the Expo Go app | Yes, without Xcode ![](../assets/icons/book-open.svg) |
| Build an Expo app on this Mac | Only with Xcode 26.4 or newer, so macOS 26 is needed ([Expo](https://docs.expo.dev/versions/latest/)). Tested with Xcode 26.6 ![](../assets/icons/circle-check.svg) |
| Build an app in the cloud | Yes, see [Put it on the App Store](08-publish.md#build-without-a-new-mac) ![](../assets/icons/book-open.svg) |

**What to do**

1. Install the free [Command Line Tools](#install-the-tools) and do Projects 1 and 2 without Xcode.
2. If your Mac is in the first two rows, add the matching Xcode when you want to run Swift apps on an iPhone.
3. Before you pay for the Apple Developer Program, decide how you will build after April 2027.

**About unofficial upgrades.** Tools such as OpenCore Legacy Patcher can put a newer macOS on an older Mac. Apple does not support this, and an update can break it. The Swift parts of this guide were run on such a Mac, but Xcode was not. Back up first if you choose to do it.

</details>

<details>
<summary><strong>Windows or Linux PC</strong></summary>

**Go straight to [Project 2](04-expo.md).** You can write the app on your PC, run it on an iPhone, and build it in the cloud. This part comes from official pages and was not run on Windows or Linux.

- **You cannot run Xcode or the iPhone simulator** on Windows or Linux.
- **You can learn the Swift language.** Swift has official versions for [Windows](https://www.swift.org/install/windows/) and [Linux](https://www.swift.org/install/linux/), but they do not build iPhone apps. SwiftUI, Apple's screen toolkit, is part of Apple's own systems.
- **You need a real iPhone** to try your app for free. Expo also has simulators in the cloud, but only on paid plans ([Expo](https://docs.expo.dev/eas/simulators/reference/usage-and-billing/)).
- **Avoid unofficial macOS copies.** Apple's licence only allows macOS on Apple computers ([macOS 26 licence](https://www.apple.com/legal/sla/docs/macOSTahoe.pdf)).

</details>

<details>
<summary><strong>iPad</strong></summary>

**A good way to learn SwiftUI without a Mac.** This was not tried on an iPad.

- [Swift Playground](https://apps.apple.com/us/app/swift-playground/id908519492) is free from Apple and needs iPadOS 18 or newer. Its App Store page says you can build SwiftUI apps and submit them to the App Store.
- **Watch for:** version 4.7 includes the iOS 26 SDK. Unless Apple updates it, that is too old for uploads from April 2027.
- **Expo projects** need a computer. A cloud computer such as [GitHub Codespaces](https://docs.github.com/en/codespaces/overview) can work, but typing on a small screen is hard work.

</details>

**Not sure which Mac you have?** Open the Apple menu, then **About This Mac**. It says **Chip** on Apple silicon, or **Processor** on Intel.

## What to download

Get only the row for your path.

| Tool | What it is for | Who needs it | Cost |
|---|---|---|---|
| ![](../assets/icons/logos/xcode.svg) [Xcode](https://apps.apple.com/us/app/xcode/id497799835) | Building, running and uploading iPhone apps. Includes Swift and SwiftUI | Project 1 on an iPhone or simulator | Free |
| iOS platform, inside Xcode | The iPhone simulator, and the parts needed to build for iOS | Everyone who uses Xcode | Free |
| ![](../assets/icons/logos/swift.svg) Command Line Tools | Swift, Git and the Mac parts of SwiftUI, without Xcode | Macs without Xcode | Free |
| ![](../assets/icons/logos/nodejs.svg) [Node.js 26 LTS](https://nodejs.org/en/download) | Runs the Expo tools | Project 2 | Free |
| ![](../assets/icons/logos/vscode.svg) [Visual Studio Code](https://code.visualstudio.com/) | Code editor | Project 2, or Swift without Xcode. New versions need macOS 15 or newer | Free |
| ![](../assets/icons/logos/expo.svg) [Expo Go](https://apps.apple.com/us/app/expo-go/id982107779) | Opens your Expo project on an iPhone. Needs iOS 16.4 or newer | Project 2 | Free |
| Apple Account | Signing in to Xcode | Running a Swift app on your own iPhone | Free |
| [Apple Developer Program](https://developer.apple.com/programs/) | TestFlight and the App Store | Only when you publish | 99 USD a year |

**Languages you will use:** Swift for Project 1, TypeScript for Project 2. You do not need Objective-C, Apple's older language, to start.

## Install the tools

### ![](../assets/icons/logos/xcode.svg) Xcode ![](../assets/icons/book-open.svg)

1. **Current Xcode:** open the Mac App Store, search for **Xcode** and choose **Get**.
   **Older Xcode:** sign in to [Apple's downloads page](https://developer.apple.com/download/all/) with a free Apple Account and choose the version from the table above. Double-click the downloaded `.xip` file and wait while it unpacks. Then drag Xcode into your **Applications** folder.
2. Open Xcode once. Accept the licence and let it finish installing.
3. Open **Xcode**, **Settings**, **Components** and get the **iOS** platform. You cannot build an iPhone app until it is installed ([Apple](https://developer.apple.com/documentation/xcode/downloading-and-installing-additional-xcode-components)).
4. Check it in the Terminal app:

```bash
xcodebuild -version
```

If it says that `xcodebuild` requires Xcode, your Mac is still using the Command Line Tools. Point it at Xcode. This changes a system setting and asks for your Mac password:

```bash
sudo xcode-select --switch /Applications/Xcode.app
```

**The simulator moved.** In Xcode 27, simulated iPhones live in an app called **Device Hub**. Open it from **Xcode**, **Open Developer Tool**, **Device Hub**. Older tutorials call it Simulator ([Apple](https://developer.apple.com/documentation/xcode/managing-your-simulated-and-physical-devices-in-device-hub)).

### ![](../assets/icons/logos/swift.svg) Swift without Xcode

For a Mac with no Xcode. Open Terminal and run the command below. A window opens. Choose **Install** and wait. ![](../assets/icons/book-open.svg)

```bash
xcode-select --install
```

Then check it: ![](../assets/icons/circle-check.svg)

```bash
swift --version
```

This gives you Swift and the Mac parts of SwiftUI. It does not include the iPhone simulator or anything that builds for an iPhone.

**Version 27 of these tools cannot build SwiftUI by itself.** It stops with `plugin for module 'SwiftUIMacros' not found`. ![](../assets/icons/circle-check.svg) On a Mac with Apple silicon, install Xcode. On an Intel Mac, get version 26.6 or older from [Apple's downloads page](https://developer.apple.com/download/all/).

### ![](../assets/icons/logos/nodejs.svg) Node.js, for Project 2

Follow [Install the tools](../web/01-setup.md#install-the-tools) in the web guide. Expo needs Node.js 22.13 or newer in the 22 line, 24.3 or newer in the 24 line, or any 26 ([Expo](https://expo.dev/changelog/sdk-58)). This project was tested on 26.

## Set up your iPhone

### For Project 2 (Expo Go) ![](../assets/icons/book-open.svg)

1. Install **Expo Go** from the App Store.
2. Create a free account at [expo.dev](https://expo.dev/signup) and sign in inside the app.

You will sign in to the same account on your computer in Project 2.

### For Project 1 (Xcode) ![](../assets/icons/book-open.svg)

1. Connect the iPhone with a cable, unlock it, and choose **Trust** if it asks.
2. In Xcode, open **Settings**, **Apple Accounts**, and sign in with your Apple Account.
3. On the iPhone, open **Settings**, **Privacy & Security**, **Developer Mode** and turn it on. Restart when asked, then confirm. The switch only appears after you have started pairing the phone with Xcode ([Apple](https://developer.apple.com/documentation/xcode/enabling-developer-mode-on-a-device)).

**Limits of a free Apple Account** ([Apple](https://developer.apple.com/help/account/basics/about-your-developer-account)):

- Your app stops opening after **7 days**. Run it from Xcode again to renew it.
- Up to 3 of your apps on each iPhone, 3 devices, and 10 app IDs at a time.
- No TestFlight and no App Store. Features such as push notifications, iCloud and in-app purchase also need the paid program.

---

[All pages](README.md) · Next: [Swift basics](02-swift.md)
