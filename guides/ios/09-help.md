Previous: [Put it on the App Store](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/09-help.svg)

Fixes for common errors, and what to learn next.

**On this page:** [Swift and Xcode](#swift-and-xcode) · [Expo](#expo) · [Ask for help](#ask-for-help) · [What to learn next](#what-to-learn-next)

## Swift and Xcode

| Problem | Try this |
|---|---|
| `xcodebuild` requires Xcode ![](../assets/icons/circle-check.svg) | Your Mac is using the Command Line Tools. Install Xcode, then [point your Mac at it](01-setup.md#install-the-tools) |
| Plugin for `SwiftUIMacros` not found ![](../assets/icons/circle-check.svg) | You have version 27 of the Command Line Tools without Xcode. Install Xcode, or on an Intel Mac version 26.6 or older of the tools |
| `no such module 'Testing'` ![](../assets/icons/circle-check.svg) | This happened with version 26 of the Command Line Tools. Use the [longer command](#tests-without-xcode-on-version-26) |
| Plugin for `SwiftDataMacros` not found ![](../assets/icons/circle-check.svg) | SwiftData needs the full Xcode. The Command Line Tools are not enough |
| The first `swift run` seems stuck ![](../assets/icons/circle-check.svg) | Wait. The first build took over 5 minutes on an old, busy Mac |
| The App Store will not install Xcode | Your macOS is too old, or your Mac has Intel. [Find the right version](01-setup.md#pick-your-device) |
| There is no simulator to choose | Open **Xcode**, **Settings**, **Components** and get the iOS platform |
| Signing needs a development team | Choose your team under **Signing & Capabilities** |
| The bundle identifier is not available | Someone else uses it. Choose a more personal one |
| Developer Mode is not in Settings | Connect the iPhone to your Mac and open Xcode first |
| Your app stopped opening after a week | A free account's app lasts 7 days. Run it from Xcode again |
| Xcode does not support the iPhone's iOS version | The iPhone is newer than your Xcode. Update Xcode, or use a simulator. An Intel Mac cannot go past Xcode 26.6, so use the simulator there |

### Tests without Xcode, on version 26

![](../assets/icons/circle-check.svg) The test library is there, but Swift did not find it. This command says where it is. It worked on GitHub's Mac with macOS 26, in two similar projects:

```bash
F=/Library/Developer/CommandLineTools/Library/Developer
swift test -Xswiftc -F$F/Frameworks -Xlinker -F$F/Frameworks -Xlinker -rpath -Xlinker $F/Frameworks -Xlinker -rpath -Xlinker $F/usr/lib
```

## Expo

| Problem | Try this |
|---|---|
| The iPhone cannot reach the computer | Use the same Wi-Fi, turn off any VPN, or run `npx expo start --tunnel` |
| Expo Go asks you to sign in | Sign in to the same account in the app and with `npx expo login` |
| The project uses a different SDK than Expo Go | Update Expo Go. If the project is older, [upgrade it](https://docs.expo.dev/workflow/upgrading-expo-sdk-walkthrough/) |
| Packages do not fit together | Run `npx expo install --check` |
| Unable to install the CocoaPods CLI | Install [Homebrew](https://brew.sh), run `brew install cocoapods`, then try `npx expo run:ios` again |
| Old code still shows | Stop the project and run `npx expo start --clear` |
| A test says it took too long ![](../assets/icons/circle-check.svg) | React Native is slow to load the first time. This project allows 30 seconds |
| `npm install` reports known problems ![](../assets/icons/circle-check.svg) | On 27 December 2026 this project had none. The `overrides` part of `package.json` asks for repaired versions of three tools that Expo and Jest use. New problems can be found later. Do not run `npm audit fix --force`: during our test it offered to install a much older Expo, which would break this project. Wait for an Expo update |

## Ask for help

Before you ask, collect these:

- What you did, what you expected, and what happened
- The **first** error message, copied as text
- Your computer, its macOS or Windows version, and your iPhone's iOS version
- The output of `swift --version`, or of `node --version` and `npx expo-doctor`

Remove passwords, keys and private file names before you post.

Good places: [Swift Forums](https://forums.swift.org/), [Apple Developer Forums](https://developer.apple.com/forums/), and [Expo discussions](https://github.com/expo/expo/discussions).

## What to learn next

1. Finish the practice tasks in [Project 1](03-first-app.md#practice) and [Project 2](04-expo.md#practice).
2. Build one small app that you would use yourself. One screen is enough.
3. Add saved data, then tests for it.
4. Give it to one friend, and watch without helping.
5. Then try one Apple feature: a [widget](https://developer.apple.com/documentation/widgetkit), a chart with [Swift Charts](https://developer.apple.com/documentation/charts), or [App Intents](https://developer.apple.com/documentation/appintents), which connect your app to Siri and Shortcuts.

**Using an AI tool to write code?** Ask it for small changes, read each one, and run the tests. AI tools often suggest older SwiftUI code, so check it against [Which one do I use?](05-swiftui.md#which-one-do-i-use)

---

Previous: [Put it on the App Store](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
