Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](../assets/banners/ios/10-tested.svg)

What ran on a real machine, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Official sources](#official-sources)

## What was tested

Tested on December 24, 2026, on one Mac: macOS 15, Intel, with Swift 6.1.2 from the Command Line Tools and Node.js 26.

| What | Result |
|---|---|
| The practice file on [Swift basics](02-swift.md), and `load.swift` on [Save and load data](06-data.md) | ![](../assets/icons/circle-check.svg) Ran as shown |
| Tip calculator: build, and 4 automated tests | ![](../assets/icons/circle-check.svg) Passed |
| Tip calculator: opens as a Mac app | ![](../assets/icons/circle-check.svg) Its window opened and came to the front |
| Tip calculator: a bill of 850, and the text `abc` | ![](../assets/icons/circle-check.svg) Correct total, and the error message. A small test program filled in the screen, not a person typing |
| Swift code on [SwiftUI ideas](05-swiftui.md), and the settings example | ![](../assets/icons/circle-check.svg) Accepted by the compiler. The `glassEffect` example was not, because it needs a newer SDK |
| Task list: type check, 11 automated tests, `expo-doctor` | ![](../assets/icons/circle-check.svg) Passed |
| Task list: iPhone code bundle | ![](../assets/icons/circle-check.svg) Built. This is not an app you can install |
| Task list: adding, ticking and reloading | ![](../assets/icons/circle-check.svg) Worked in a browser copy at phone size. The copy had extra web settings that are not in the example |

The Mac was an older Intel model that Apple does not officially support on macOS 15. It used an unofficial patcher, so an official setup could behave differently.

**Not tested:**

- **Any iPhone or iPad, the iPhone simulator, Xcode and Expo Go**
- Macs with Apple silicon, Windows and Linux
- The SwiftData example, which needs Xcode
- VoiceOver
- Expo Build, TestFlight and the App Store

If a step does not work for you, please open an issue with your system, your Xcode or Node.js version, and the full error message.

## Official sources

Opened on December 24, 2026.

- **Learn:** [Swift](https://www.swift.org/getting-started/), [The Swift Programming Language](https://docs.swift.org/latest/documentation/the-swift-programming-language/), [Develop in Swift](https://developer.apple.com/tutorials/develop-in-swift/), [SwiftUI](https://developer.apple.com/documentation/swiftui), [SwiftData](https://developer.apple.com/documentation/swiftdata), [Swift Testing](https://developer.apple.com/documentation/testing)
- **Versions:** [Xcode requirements](https://developer.apple.com/xcode/system-requirements), [Xcode 27 release notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27-release-notes), [Expo SDK versions](https://docs.expo.dev/versions/latest/), [Expo SDK 58](https://expo.dev/changelog/sdk-58)
- **Devices:** [Macs for macOS 15](https://support.apple.com/en-us/120282), [Macs for macOS 26](https://support.apple.com/en-us/122867), [macOS 27](https://www.apple.com/os/macos/), [iPhones for iOS 27](https://www.apple.com/os/ios/)
- **Design:** [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- **Publishing:** [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/), [Submitting](https://developer.apple.com/app-store/submitting/), [App Store Connect help](https://developer.apple.com/help/app-store-connect/), [Expo Build](https://docs.expo.dev/build/setup/)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons, and the icons in the banners of pages 6, 7, 9 and 10, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. Logos are trademarks of their owners and are used only to name each technology. The titles use the [Fraunces](https://fonts.google.com/specimen/Fraunces) typeface (SIL Open Font License).

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
