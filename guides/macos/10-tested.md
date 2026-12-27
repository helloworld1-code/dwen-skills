Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/10-tested.svg)

What ran on a real Mac, what did not, and the official pages used.

**On this page:** [On an Intel Mac](#on-an-intel-mac) · [On GitHub's Macs](#on-githubs-macs) · [Not tested](#not-tested) · [Official sources](#official-sources)

## What was tested

### On an Intel Mac

Tested on December 25 and 26, 2026, on an **Intel Mac with macOS 15.8.3**, with the Command Line Tools only: Swift 6.1.2 and the macOS 15.5 SDK. That Mac runs macOS 15 through OpenCore Legacy Patcher, which Apple does not support.

| What | Tip calculator | Task list |
|---|---|---|
| Quick tests, with `swift test` | ![](../assets/icons/circle-check.svg) 4 tests passed | ![](../assets/icons/circle-check.svg) 7 tests passed |
| Made into an app with `make-app.sh`, and opened | ![](../assets/icons/circle-check.svg) Works | ![](../assets/icons/circle-check.svg) Works |
| Used in a real window | ![](../assets/icons/circle-check.svg) A wrong bill shows the message. 850 with 10% gives 935.00 | ![](../assets/icons/circle-check.svg) Added with Return and with the button, ticked, deleted with the bin |
| Closed and opened again | Nothing to save | ![](../assets/icons/circle-check.svg) The tasks and the tick were still there |
| Light and dark mode | ![](../assets/icons/circle-check.svg) Both | ![](../assets/icons/circle-check.svg) Both |
| Universal app, with the icon | ![](../assets/icons/circle-check.svg) Made on Intel, with both kinds of code. Only the Intel part ran | ![](../assets/icons/circle-check.svg) Made on Intel, with both kinds of code. Only the Intel part ran |
| Zip file and disk image | ![](../assets/icons/circle-check.svg) Made | ![](../assets/icons/circle-check.svg) Made |
| Size for one kind of Mac, with the icon | 324 KB | 380 KB |

| Code on the pages | Result |
|---|---|
| The [first window](01-setup.md#way-1-without-xcode) | ![](../assets/icons/circle-check.svg) Built and started with `swift run` |
| The practice code on [Swift basics](02-swift.md) | ![](../assets/icons/circle-check.svg) Ran, and printed exactly what the page shows |
| [SwiftUI ideas](05-swiftui.md), except the Liquid Glass piece | ![](../assets/icons/circle-check.svg) Accepted by the compiler, for macOS 14 and newer |
| The settings, file and internet examples on [Save and load data](06-data.md) | ![](../assets/icons/circle-check.svg) The setting was accepted by the compiler. The other two ran |

One thing changed after this: a click beside a task now selects its row. The new version was built and passed its 7 quick tests, but nobody has clicked it yet.

### On GitHub's Macs

Tested on December 26, 2026, with the [check](../../.github/workflows/macos-check.yml) in this repository. It starts only by hand for now.

| Mac | Tools | Both apps built | Quick tests |
|---|---|---|---|
| Apple silicon, macOS 27 | Command Line Tools 27, with the [older SDK](09-help.md#swiftui-without-xcode-on-version-27) | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed |
| Apple silicon, macOS 26 | Xcode 26.6 | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed |
| Apple silicon, macOS 26 | Command Line Tools 26 | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed, with the [longer command](09-help.md#tests-without-xcode-on-version-26) |
| Apple silicon, macOS 15 | Command Line Tools | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed |
| Intel, macOS 26 | Xcode 26.6 | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed |
| Intel, macOS 15 | Xcode 26.3 | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/circle-check.svg) Passed |

With Xcode 27.3, GitHub also built the code on pages 1, 2, 5 and 6, including the **SwiftData** and **Liquid Glass** pieces.

**Using the windows by machine is not finished:**

- **Intel, macOS 15:** the tip calculator passed: a wrong bill, the total, 20%, the copy command, and closing the window. The task list added, ticked and kept its tasks. It then failed because a click beside a task ticked it, and did not select the row. That was a real mistake in the app. It is fixed, but the test has not run again.
- **Intel, macOS 26:** the test ran out of time. The cause was not found.
- **Apple silicon:** no complete result yet.
- **Apple's accessibility check** gave two warnings on macOS 15: a container without a name, and a mismatch between a parent and a child. The first names a group around the screen's content, and the second names no part of it. They were not solved.

## Not tested

- **Clicking through Xcode.** Menu names and buttons come from Apple's pages
- Using the windows on macOS 26 and 27, or on Apple silicon
- macOS 14
- Clicking beside a task and pressing **Delete**, after the fix
- The sandbox and the Keychain
- Real use with VoiceOver, Full Keyboard Access or increased contrast
- Signing with a Developer ID, notarization, the Gatekeeper steps, TestFlight, the Mac App Store and Homebrew

If a step does not work for you, please open an issue with the answer of `sw_vers`, `uname -m` and `swift --version`, and the full error message.

## Official sources

Opened on December 25 and 26, 2026.

- **Learn:** [macOS pathway](https://developer.apple.com/macos/get-started/), [SwiftUI](https://developer.apple.com/documentation/swiftui), [AppKit](https://developer.apple.com/documentation/appkit), [The Swift Programming Language](https://docs.swift.org/latest/documentation/the-swift-programming-language/), [Swift Testing](https://developer.apple.com/documentation/testing), [Designing for macOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-macos)
- **Versions:** [macOS versions](https://support.apple.com/en-us/109033), [security updates](https://support.apple.com/en-us/100100), [Xcode requirements](https://developer.apple.com/xcode/system-requirements), [Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools)
- **Devices:** Macs for macOS [27](https://support.apple.com/en-us/127255), [26](https://support.apple.com/en-us/122867), [15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113) and [13](https://support.apple.com/en-us/102861), [Rosetta](https://support.apple.com/en-us/102527), [universal apps](https://developer.apple.com/documentation/apple-silicon/building-a-universal-macos-binary)
- **Data and security:** [App Sandbox](https://developer.apple.com/documentation/security/protecting-user-data-with-app-sandbox), [Mac keychains](https://developer.apple.com/documentation/technotes/tn3137-on-mac-keychains), [SQLite](https://www.sqlite.org/docs.html)
- **Publishing:** [App bundles](https://developer.apple.com/documentation/bundleresources/placing-content-in-a-bundle), [Developer ID](https://developer.apple.com/help/account/certificates/create-developer-id-certificates), [Notarization](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution), [Packaging](https://developer.apple.com/documentation/xcode/packaging-mac-software-for-distribution), [Review guidelines](https://developer.apple.com/app-store/review/guidelines/), [Submitting](https://developer.apple.com/app-store/submitting/)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons, some banner icons, and the drawings in the two app icons, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. The titles use the [Inter](https://rsms.me/inter/) typeface (SIL Open Font License). Logos are trademarks of their owners and are used only to name each technology.

"macOS development" is an independent guide and has not been authorized, sponsored, or otherwise approved by Apple Inc.

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
