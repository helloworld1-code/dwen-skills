[All pages](README.md) · Next: [Swift basics](02-swift.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/01-setup.svg)

Check what your Mac can do, download only what you need, and open your first window.

**On this page:** [Pick your device](#pick-your-device) · [What to download](#what-to-download) · [Install the tools](#install-the-tools) · [Your first window](#your-first-window) · [Which versions?](#which-versions)

## Pick your device

**Not sure which Mac you have?** Open the Apple menu, then **About This Mac**. It says **Chip** on Apple silicon, or **Processor** on Intel. It also shows your macOS version.

Open yours:

<details>
<summary><strong>Mac with Apple silicon (M1 or newer, or A18 Pro)</strong></summary>

**You can do everything in this guide.** GitHub's Macs with Apple silicon built both apps and passed their quick tests. The rest of this part comes from official pages.

- **macOS:** every Mac with Apple silicon can run macOS 27, the current version ([Apple](https://support.apple.com/en-us/127255)).
- **Xcode:** use 27.3. It needs macOS 26.6 or newer ([Apple](https://developer.apple.com/xcode/system-requirements)).
- **Storage:** the App Store lists 3.2 GB for the download. Apple gives no total for the installed size. I suggest at least 40 GB free, which is my own estimate.
- **You can make apps for Intel Macs too**, and try them here with **Rosetta**, Apple's translator for Intel apps. macOS 27 is the last version with full Rosetta ([Apple](https://support.apple.com/en-us/102527)).

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**You can learn, build and share Mac apps.** Apple has ended new macOS versions for Intel: macOS 26 is the last one ([Apple](https://developer.apple.com/videos/play/wwdc2026/102/)).

| Your Intel Mac | Newest official macOS | Newest Xcode for it |
|---|---|---|
| MacBook Pro 16-inch (2019), MacBook Pro 13-inch with four ports (2020), iMac 27-inch (2020), Mac Pro (2019) | 26 | 26.6 |
| Other MacBook Pro 2018 to 2020, MacBook Air 2020, iMac 2019, iMac Pro 2017, Mac mini 2018 | 15 | 26.3 |
| MacBook Air 2018 and 2019 | 14 | 16.2 |
| MacBook Pro 2017, MacBook 2017, iMac 2017 | 13 | 15.2. Too old for these examples |

Sources: Apple's lists for macOS [26](https://support.apple.com/en-us/122867), [15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113) and [13](https://support.apple.com/en-us/102861), joined with the [Xcode requirements](https://developer.apple.com/xcode/system-requirements).

- **Xcode 27 does not run on Intel.** Use the version in the table, or work without Xcode as this guide does.
- **You can build for both kinds of Mac**, but you cannot run the Apple silicon part on an Intel Mac. Ask a friend, or let [GitHub test it](07-quality.md#let-github-test-it).
- **By today's rules, you can still publish from Intel.** From April 2027, Apple asks for its newest SDKs for iPhone, iPad, watch, TV and Vision Pro apps. That list does **not** name Mac apps ([Apple](https://developer.apple.com/app-store/submitting/)). Apple can change this, so check before you pay. A Store app must also run on the **current** macOS, now 27, which your Mac cannot run ([guideline 2.4.5](https://developer.apple.com/app-store/review/guidelines/)). Test it on a friend's Mac or on GitHub first.

**About unofficial upgrades.** [OpenCore Legacy Patcher](https://github.com/dortania/OpenCore-Legacy-Patcher) can put a newer macOS on an older Intel Mac. Apple does not support it, and an update can break it. Its stable version covers macOS 11 to 15. Support for macOS 26 is only a test version, which warns of crashes and possible data loss, and there are no plans for macOS 27. This guide was tested on such a Mac, with macOS 15. Back up first if you choose this.

</details>

<details>
<summary><strong>Windows or Linux PC</strong></summary>

**You can learn Swift, but not run a Mac app.** This part was not tried on Windows or Linux.

- **Swift itself** has official versions for [Windows](https://www.swift.org/install/windows/) and [Linux](https://www.swift.org/install/linux/). SwiftUI is part of Apple's systems and is not included.
- **Do not install macOS on a normal PC.** Apple's licence only allows Apple-branded computers ([macOS 27 licence](https://www.apple.com/legal/sla/docs/macOS27.pdf)).
- **GitHub can build and test your app** on its Macs. That is free for public repositories ([GitHub](https://docs.github.com/en/billing/concepts/product-billing/github-actions)).
- **You can rent a real Mac.** Amazon's have a minimum of 24 hours, because of Apple's licence ([AWS](https://aws.amazon.com/ec2/instance-types/mac/)).
- **To make an app for Windows**, use the [Windows guide](../windows/README.md).

</details>

<details>
<summary><strong>iPad</strong></summary>

[Swift Playground](https://apps.apple.com/us/app/swift-playground/id908519492) is free and good for learning Swift and SwiftUI. Its page describes apps for iPhone and iPad, and moving a project to Xcode on a Mac later. It says nothing about making Mac apps. This was not tried on an iPad.

</details>

<details>
<summary><strong>macOS in a virtual machine</strong></summary>

Useful for testing your app on a clean or older macOS. This was not tried here.

- It works on Macs with **Apple silicon** ([Apple](https://developer.apple.com/documentation/virtualization/running-macos-in-a-virtual-machine-on-apple-silicon)). [UTM](https://docs.getutm.app/guest-support/macos/) is a free app for it.
- Apple's licence allows **two extra copies** on a Mac you own, for uses such as development and testing ([licence](https://www.apple.com/legal/sla/docs/macOS27.pdf)).
- According to [Parallels](https://docs.parallels.com/landing/pdfm-ug/parallels-desktop-for-mac-26-users-guide/advanced-topics/using-other-operating-systems-on-your-mac/running-macos-virtual-machines/signing-into-apple-account-on-macos-virtual-machines), you cannot sign in to the App Store there. Get Xcode from Apple's developer site instead.

</details>

## What to download

You need **one** of the first two.

| Tool | What it is for | Who needs it | Cost |
|---|---|---|---|
| ![](../assets/icons/logos/swift.svg) Command Line Tools | Swift, Git, SwiftUI for the Mac, and signing | The small start. Everything in the two projects works with it on macOS 15 | Free |
| ![](../assets/icons/logos/xcode.svg) [Xcode](https://apps.apple.com/us/app/xcode/id497799835) | The full tool: editor, previews, debugger, tests of real windows, uploads | Most people who want to publish, and anyone whose Command Line Tools are version 27 | Free |
| ![](../assets/icons/logos/vscode.svg) [Visual Studio Code](https://code.visualstudio.com/) with the [Swift extension](https://marketplace.visualstudio.com/items?itemName=swiftlang.swift-vscode) | An editor for when you work without Xcode | Optional. New versions need macOS 15 or newer | Free |
| [Apple Developer Program](https://developer.apple.com/programs/) | Apps that open without a warning, and the Mac App Store | Only when you publish | 99 USD a year |

**Languages you will use:** Swift for the app, and a little SQL for the database. You do not need Objective-C, Apple's older language, to start.

**Dependencies:** none. Both projects use only what macOS already has, so there is no package to install or update.

**What you miss without Xcode:** previews beside your code, tests that click through a window, the Instruments speed tool, SwiftData, and Apple's newer icon format.

## Install the tools

### ![](../assets/icons/logos/swift.svg) Command Line Tools

Open the Terminal app and run this. A window opens. Choose **Install** and wait. ![](../assets/icons/book-open.svg)

```bash
xcode-select --install
```

Then check it: ![](../assets/icons/circle-check.svg)

```bash
swift --version
```

You need Swift 6.0 or newer.

**On macOS 26 or 27, check which version of the tools you have:**

```bash
pkgutil --pkg-info=com.apple.pkg.CLTools_Executables
```

If the version starts with **27**, the tools alone cannot build a SwiftUI window. The error says `plugin for module 'SwiftUIMacros' not found`. The cause is a change in how SwiftUI's `@State` works ([Apple](https://developer.apple.com/documentation/swiftui/state)). Install Xcode, or use the [older SDK that comes with the tools](09-help.md#swiftui-without-xcode-on-version-27). On an Intel Mac, get version 26.6 of the tools from [Apple's downloads page](https://developer.apple.com/download/all/).

If it starts with **26**, both apps build, but `swift test` can say `no such module 'Testing'`. There is a [longer command](09-help.md#tests-without-xcode-on-version-26) for that.

### ![](../assets/icons/logos/xcode.svg) Xcode ![](../assets/icons/book-open.svg)

1. **Current Xcode:** open the Mac App Store, search for **Xcode** and choose **Get**.
   **Older Xcode:** sign in to [Apple's downloads page](https://developer.apple.com/download/all/) with a free Apple Account, and choose the version from the table above.
2. Open Xcode once, accept the licence, and let it finish. You do not need the iPhone parts for a Mac app.
3. Check it in Terminal:

```bash
xcodebuild -version
```

If it says that `xcodebuild` requires Xcode, your Mac still uses the Command Line Tools. This changes a system setting and asks for your Mac password:

```bash
sudo xcode-select --switch /Applications/Xcode.app
```

## Your first window

### Way 1: without Xcode

**Use a code editor**, such as Visual Studio Code, to write the files. In TextEdit, choose **Format**, **Make Plain Text** first, and check that the name ends in `.swift`, not `.rtf` or `.txt`.

![](../assets/icons/circle-check.svg) Make the folders:

```bash
mkdir -p HelloMac/Sources/HelloMac
```

Save this as `HelloMac/Package.swift`. It says what to build:

```swift
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "HelloMac",
    platforms: [.macOS(.v14)],
    targets: [.executableTarget(name: "HelloMac")]
)
```

Save this as `HelloMac/Sources/HelloMac/HelloMacApp.swift`:

```swift
import SwiftUI

@main
struct HelloMacApp: App {
    init() {
        // Only needed for `swift run`: lets the window come to the front and accept typing.
        NSApplication.shared.setActivationPolicy(.regular)
        NSApplication.shared.activate()
    }

    var body: some Scene {
        Window("Hello", id: "main") {
            Text("Hello, Mac!")
                .font(.largeTitle)
                .padding(60)
        }
    }
}
```

Then run it:

```bash
cd HelloMac
```

```bash
swift run
```

The first build can take a few minutes on an older Mac. Close the window to stop the app.

### Way 2: with Xcode ![](../assets/icons/book-open.svg)

1. Choose **File**, **New**, **Project**, then **Choose Template**.
2. Choose **macOS**, then **App**.
3. Type `HelloMac` as the name. For the organization identifier, use your website backwards, or `com.example` while you learn. Choose **SwiftUI** and **Swift**.
4. Choose a folder and click **Create**.
5. At the top, choose **My Mac**, then press **Command + R**.

You do not need a paid account to run your app on your own Mac ([Apple](https://developer.apple.com/documentation/xcode/running-your-app-on-simulated-or-physical-devices)). Xcode can also open a folder with a `Package.swift`, such as the examples of this guide.

## Which versions?

| | Version | Note |
|---|---|---|
| macOS 27 | 27.3.1 | Apple silicon only |
| macOS 26 | 26.7.5 | Last version for Intel |
| macOS 15 | 15.8.5 | Got a security update on December 21, 2026 |
| macOS 14 | 14.8.10 | The oldest system that these examples support |

| Xcode | Needs | Has | Makes apps for |
|---|---|---|---|
| 27.3 (current) | macOS 26.6 or newer, Apple silicon | macOS 27.3 SDK, Swift 6.4 | macOS 12 to 27 |
| 26.6 | macOS 26.2 or newer 26 | macOS 26.5 SDK, Swift 6.3 | macOS 11 to 26.5 |
| 26.3 | macOS 15.6 to the last 26 | macOS 26.2 SDK, Swift 6.2 | macOS 11 to 26.2 |

Sources: [latest macOS versions](https://support.apple.com/en-us/109033), [security updates](https://support.apple.com/en-us/100100) and [Xcode requirements](https://developer.apple.com/xcode/system-requirements).

The **SDK** is the set of Apple parts your app is built with. It can be newer than the oldest macOS that your app supports, the **deployment target**. This guide uses macOS 14 as the target, because `@Observable` starts there.

---

[All pages](README.md) · Next: [Swift basics](02-swift.md)
