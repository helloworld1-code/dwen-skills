Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/09-help.svg)

Fixes for common errors, and what to learn next.

**On this page:** [Setting up](#setting-up) · [Building](#building) · [Starting the app](#starting-the-app) · [While the app runs](#while-the-app-runs) · [Sharing](#sharing) · [Ask for help](#ask-for-help) · [What to learn next](#what-to-learn-next)

**Read the first error, not the last.** One problem often causes ten others.

## Setting up

| Problem | Try this |
|---|---|
| `xcrun: error: invalid active developer path` | The tools are missing, often after a macOS update. Run `xcode-select --install` |
| `xcodebuild` requires Xcode | See the Xcode steps in [Install the tools](01-setup.md#install-the-tools) |
| The App Store does not let you install Xcode | Your macOS or chip is too old for the current one. Use [your row in the table](01-setup.md#pick-your-device) |
| `no such file or directory` after `cd` | Terminal is in another folder. Type `cd`, a space, then drag the folder from Finder into the window and press **Return** |
| `make-app.sh`: permission denied | Run `chmod +x make-app.sh` once. This can happen after a ZIP download |

## Building

| Problem | Try this |
|---|---|
| `package is using Swift tools version 6.0.0 but the installed version is ...` | Your tools are older than Swift 6. Update them |
| `plugin for module 'SwiftUIMacros' not found` | You have the Command Line Tools 27 without Xcode. Install Xcode, or use the [older SDK](#swiftui-without-xcode-on-version-27) ![](../assets/icons/circle-check.svg) |
| A similar message about `SwiftDataMacros` | SwiftData needs Xcode |
| `no such module 'Testing'` | This happened with version 26 of the Command Line Tools. [Tell Swift where the test library is](#tests-without-xcode-on-version-26) ![](../assets/icons/circle-check.svg) |
| `no such module 'XCTest'` | The Command Line Tools may not have it. Use Swift Testing, or install Xcode |
| `'main' attribute cannot be used in a module that contains top-level code` | Two starting points. Delete `main.swift`, or keep only one `@main` |
| `is only available in macOS 15 or newer` | Raise `platforms` in `Package.swift`, or check with [`if #available`](05-swiftui.md#newer-macos) |
| "The compiler is unable to type-check this expression in reasonable time" | Break the view into smaller ones. A small mistake inside a long `body` can also cause it |
| Errors about `Sendable` or the main actor | Something is used from two places at once. Add `@MainActor` to the class that the window uses |
| It still fails after you fixed it | Delete the folder `.build` and build again. In Xcode, choose **Product**, **Clean Build Folder** |

### SwiftUI without Xcode, on version 27

![](../assets/icons/circle-check.svg) The Command Line Tools 27 also bring the older macOS 26 SDK. Tell Swift to use it, then build as usual in the same Terminal window:

```bash
export SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk
```

You cannot use anything new in macOS 27 this way. If the folder does not exist, look for another version that starts with 26:

```bash
ls /Library/Developer/CommandLineTools/SDKs
```

### Tests without Xcode, on version 26

![](../assets/icons/circle-check.svg) The test library is there, but Swift did not find it. This command says where it is:

```bash
F=/Library/Developer/CommandLineTools/Library/Developer
swift test -Xswiftc -F$F/Frameworks -Xlinker -F$F/Frameworks -Xlinker -rpath -Xlinker $F/Frameworks -Xlinker -rpath -Xlinker $F/usr/lib
```

## Starting the app

| Problem | Try this |
|---|---|
| `swift run` starts, but the window stays behind or does not accept typing | Keep the two `NSApplication` lines from the [first window](01-setup.md#way-1-without-xcode) |
| `Another instance of SwiftPM is already running` | Another build or test still works in this folder, perhaps in your editor. Wait, or stop it with **Control + C** in its Terminal window |
| Apple cannot check the app, or the developer cannot be verified | The app is not notarized. See [Share it with a friend](08-publish.md#share-it-with-a-friend) |
| The app "is damaged and can't be opened" | It changed after it was signed, or the download is broken. Make it again, and zip it with `ditto` |
| "You can't open the application because it is not supported on this type of Mac" | It was built only for the other chip. Make it [universal](08-publish.md#intel-and-apple-silicon) |

## While the app runs

| Problem | Try this |
|---|---|
| A value changes, but the window does not | Mark it `@State`, or put it in a class with `@Observable` |
| The spinning colour wheel | The main actor is busy. See [Slow work](05-swiftui.md#slow-work) |
| A keyboard shortcut does nothing | Another menu item already uses it, or the button is turned off |
| "Operation not permitted" | The sandbox blocks it. See [The sandbox](06-data.md#the-sandbox) |
| Saved data is gone after you turned on the sandbox | The app now looks in its own container. The old file is still in `~/Library/Application Support` |
| The app closes when its window closes | That is how a single `Window` works. Use `WindowGroup` to keep it open |
| "0 left to do", but the list is not empty | All tasks are ticked. That is correct |

## Sharing

| Problem | Try this |
|---|---|
| Notarization answers `Invalid` | Read the reasons with `xcrun notarytool log`. Often the Hardened Runtime or the time stamp is missing |
| `errSecInternalComponent` while signing | The keychain with your certificate is locked. Open **Keychain Access** and unlock it |
| `host has no guest with the requested attributes` | The path starts with a digit, such as `01-tip-calculator`. Put `./` in front of it |
| `no identity found` | See what you have with `security find-identity -p codesigning -v` |
| `stapler` cannot staple a zip | That is normal. Staple the app, then zip it again |

## Ask for help

Before you ask, collect these:

- What you did, what you expected, and what happened
- The **first** error message, copied as text
- The answer of `sw_vers`, `uname -m` and `swift --version`

Remove passwords, keys, your user name and private file names before you post.

Good places: [Apple Developer Forums](https://developer.apple.com/forums/), [Swift Forums](https://forums.swift.org/) and [Stack Overflow](https://stackoverflow.com/questions/tagged/swiftui).

## What to learn next

1. Finish the practice tasks in [Project 1](03-first-app.md#practice) and [Project 2](04-task-list.md#practice).
2. Add a [sidebar](05-swiftui.md#a-sidebar) and a [settings window](05-swiftui.md#a-settings-window) to the task list.
3. Build one small app that you would use yourself. One window is enough.
4. Give it to one friend, and watch without helping.
5. Read [Designing for macOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-macos), Apple's design rules.
6. Then bring it to the iPhone with the [iOS guide](../ios/README.md). Your code without windows can stay the same.

**Using an AI tool to write code?** Ask it for small changes, read each one, and run the tests. AI tools often mix up iPhone and Mac code, or use old names, so check it against [Old code you will find](05-swiftui.md#old-code-you-will-find).

---

Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
