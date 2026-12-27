Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/10-tested.svg)

What ran on a real machine, what did not, and the official pages used.

**On this page:** [On GitHub's Macs](#on-githubs-macs) · [On an Intel Mac](#on-an-intel-mac) · [Not tested](#not-tested) · [Official sources](#official-sources)

## What was tested

### On GitHub's Macs

Tested on December 26, 2026. GitHub built both apps with Xcode, opened them in a simulated **iPhone 17**, and used them with automated tests. The [check](../../.github/workflows/ios-check.yml) runs again when the apps change.

| | Mac chip | macOS | Xcode | Result |
|---|---|---|---|---|
| Tip calculator | Apple silicon | GitHub's Xcode 27 computer | 27.3 | ![](../assets/icons/circle-check.svg) Passed |
| Tip calculator | Apple silicon | 26 | 26.6 | ![](../assets/icons/circle-check.svg) Passed |
| Tip calculator | Intel | 15 | 26.3 | ![](../assets/icons/circle-check.svg) Passed |
| Task list | Apple silicon | GitHub's Xcode 27 computer | 27.1 | ![](../assets/icons/circle-check.svg) Passed |
| Task list | Apple silicon | 26 | 26.6 | ![](../assets/icons/circle-check.svg) Passed |
| Task list | Intel | 26 | 26.6 | ![](../assets/icons/circle-check.svg) Passed |

| What the tests did | |
|---|---|
| Tip calculator, 5 tests | Typed 850 and got 935.00, chose 20% and got 1,020.00, typed a wrong bill and got the message, turned the phone sideways with very large text, measured that every text grows, and ran Apple's accessibility check |
| Task list, 2 tests | Pressed the button with an empty box and got the message, added two tasks, ticked one, closed and opened the app, found both again, deleted them, and ran Apple's accessibility check on the empty list |

GitHub also ran the 4 maths tests of the tip calculator, and the type check and 12 quick tests of the task list. All passed.

**What the accessibility check leaves out.** For the tip calculator, three kinds of warnings are not counted, because they came and went on the same screen: text size, cut-off text, and text that points at no part of the screen. Our own test measures that the texts grow, except Apple's percent buttons, which keep their size. It does not check that no text is cut off.

**Trying again:** if the simulator does not answer in time, the check starts again, up to three times. It never does that for a wrong answer.

### On an Intel Mac

Tested on December 24, 2026, on one Mac: macOS 15, Intel, with Swift 6.1.2 from the Command Line Tools and Node.js 26. The screens of both apps were improved a little after that, and the improved versions are the ones that GitHub tested.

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

## Not tested

- **A real iPhone or iPad**, and Expo Go
- Clicking through the steps inside Xcode
- Windows and Linux
- The SwiftData and `glassEffect` examples
- Real use with VoiceOver
- Expo Build, TestFlight and the App Store

If a step does not work for you, please open an issue with your system, your Xcode or Node.js version, and the full error message.

## Official sources

Opened on December 24 to 26, 2026.

- **Learn:** [Swift](https://www.swift.org/getting-started/), [The Swift Programming Language](https://docs.swift.org/latest/documentation/the-swift-programming-language/), [Develop in Swift](https://developer.apple.com/tutorials/develop-in-swift/), [SwiftUI](https://developer.apple.com/documentation/swiftui), [SwiftData](https://developer.apple.com/documentation/swiftdata), [Swift Testing](https://developer.apple.com/documentation/testing)
- **Versions:** [Xcode requirements](https://developer.apple.com/xcode/system-requirements), [Xcode 27 release notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27-release-notes), [Expo SDK versions](https://docs.expo.dev/versions/latest/), [Expo SDK 58](https://expo.dev/changelog/sdk-58)
- **Devices:** [Macs for macOS 15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113), [13](https://support.apple.com/en-us/102861), [Macs for macOS 26](https://support.apple.com/en-us/122867), [macOS 27](https://www.apple.com/os/macos/), [iPhones for iOS 27](https://www.apple.com/os/ios/)
- **Design:** [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- **Publishing:** [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/), [Submitting](https://developer.apple.com/app-store/submitting/), [App Store Connect help](https://developer.apple.com/help/app-store-connect/), [Expo Build](https://docs.expo.dev/build/setup/)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons, and the icons in the banners of pages 6, 7, 9 and 10, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. Logos are trademarks of their owners and are used only to name each technology. The titles use the [Inter](https://rsms.me/inter/) typeface (SIL Open Font License).

"iOS development" is an independent guide and has not been authorized, sponsored, or otherwise approved by Apple Inc.

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
