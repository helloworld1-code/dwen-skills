Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)

# ![Test and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/07-quality.svg)

Find problems before other people do.

**On this page:** [Automated tests](#automated-tests) · [Let GitHub test it](#let-github-test-it) · [Test it yourself](#test-it-yourself) · [Find a bug](#find-a-bug) · [Accessibility](#accessibility) · [Speed](#speed) · [Privacy](#privacy) · [Security](#security)

## Automated tests

A test runs a piece of your code and checks the answer. There are two kinds:

| | Quick test | Window test |
|---|---|---|
| Runs | In seconds, without a window | The real app, in a minute or more |
| Good for | Maths, input checks, rules, the database | The paths that matter most |
| Made with | [Swift Testing](https://developer.apple.com/documentation/testing) | XCTest, which can click and type. From Xcode 27.3, Swift Testing can do this too |
| Needs Xcode | No | Yes |

Write mostly quick tests. ![](../assets/icons/circle-check.svg) This one is from [Project 1](examples/01-tip-calculator/Tests/TipCalculatorTests/TipTests.swift):

```swift
@Test func addsTenPercent() {
    let tip = Tip(bill: 850, percent: 10)
    #expect(tip.amount == 85)
    #expect(tip.total == 935)
}
```

Run all of them with `swift test`. Older code uses XCTest for quick tests too, with names such as `XCTAssertEqual`. It still works, but Apple recommends Swift Testing for new ones ([Apple](https://developer.apple.com/documentation/xcode/testing)). The Command Line Tools here had only Swift Testing.

**Test the failures too.** In [Project 2](examples/02-task-list/Tests/TaskListTests/TaskListTests.swift), a pretend store breaks on purpose, and another test opens a damaged database file.

## Let GitHub test it

![](../assets/icons/circle-check.svg) GitHub can build your code and run its tests on its Macs each time you push. That is free for public repositories ([GitHub](https://docs.github.com/en/billing/concepts/product-billing/github-actions)).

| Label in `runs-on` | Mac |
|---|---|
| `xcode-27` | Apple silicon, macOS 27 |
| `macos-26` | Apple silicon, macOS 26 |
| `macos-26-intel` | Intel, macOS 26 |
| `macos-15` | Apple silicon, macOS 15. Ends on November 29, 2027 |
| `macos-15-intel` | Intel, macOS 15. Ends on November 29, 2027 |

Sources: [labels](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and [end date](https://github.com/actions/runner-images/issues/15456).

Save this as `.github/workflows/test.yml` in your own repository, for a package at the top of it:

```yaml
name: Test
on: [push]
permissions:
  contents: read
jobs:
  test:
    runs-on: macos-26
    steps:
      - uses: actions/checkout@v7
      - run: swift test
```

This also helps if you have a Windows or Linux computer: GitHub's Mac builds your code and tells you if a test fails. You do not see the window. For that you need a Mac, your own or a rented one.

This guide's own check tries to go further. It also opens both apps, clicks and types in them, and takes pictures. That part does not pass on every Mac yet ([details](10-tested.md#on-githubs-macs)): [`macos-check.yml`](../../.github/workflows/macos-check.yml).

## Test it yourself

- [ ] Use the app with the **keyboard only**
- [ ] Make the window tiny, then full screen, then put it beside another window
- [ ] Type nothing, very long text, and emoji
- [ ] Change the region to one that writes `1,5`, such as Germany, in **System Settings**, **General**, **Language & Region**
- [ ] Turn off Wi-Fi while the app loads something
- [ ] Use light mode and dark mode
- [ ] Close the window, then open the app again from the Dock
- [ ] Let the Mac sleep, wake it, and continue
- [ ] Install the new version over the old one, with data already saved
- [ ] Try it on the **oldest macOS** you support, and on the newest
- [ ] Try it on a **different Mac**, downloaded from the internet, not copied. Only then do you see what others see

## Find a bug

1. Make it happen again, and write down the exact steps.
2. In Xcode, click beside a line number to add a **breakpoint**. The app stops there, and you can look at each value. ![](../assets/icons/book-open.svg)
3. Without Xcode, start the app with `swift run`. Messages from `print` and most errors appear in Terminal.
4. Check your guess. Fix one thing, then repeat the steps.
5. Write a test, so the bug cannot come back unnoticed.

**It closes by itself?** Open the **Console** app and choose **Crash Reports** on the left. Look for the first line with the name of your app. ![](../assets/icons/book-open.svg)

**Two helpers in Xcode** find problems that are hard to see: **Address Sanitizer** for memory and **Thread Sanitizer** for data that two threads change at once. Open **Product**, **Scheme**, **Edit Scheme**, **Run**, **Diagnostics** ([Apple](https://developer.apple.com/documentation/xcode/diagnosing-memory-thread-and-crash-issues-early)). ![](../assets/icons/book-open.svg)

Do not log passwords, tokens or personal data.

## Accessibility

Many people use a Mac with a screen reader, only a keyboard, or strong contrast. The built-in controls already do much of this work, so use them where you can.

- [ ] **Keyboard:** turn on **Full Keyboard Access** in **System Settings**, **Accessibility**, **Keyboard**. **Tab** should reach every control or group, in an order that makes sense. Inside a group, such as a list, use the arrow keys. **Space** presses the chosen item
- [ ] **VoiceOver:** press **Command + F5** and use your app without looking. Press it again to stop
- [ ] **Names:** each control needs words, also when it only shows an icon. In a list, say which line: "Delete Buy rice", not "Delete"
- [ ] **Contrast:** at least 4.5 to 1 for normal text, in light and dark mode
- [ ] **Colour:** never show a meaning with colour alone. Add a word or a shape
- [ ] **Size:** Apple's smallest text for a Mac is 10 points, and the usual size is 13. Controls should be at least 20 by 20 points
- [ ] **Motion:** if you add your own animation, turn it off when `accessibilityReduceMotion` is on

Numbers: [Apple's accessibility guidelines](https://developer.apple.com/design/human-interface-guidelines/accessibility).

**Text size works differently from an iPhone.** macOS does not have Dynamic Type, so your text does not grow with a system setting ([Apple](https://developer.apple.com/design/human-interface-guidelines/typography)). If people read a lot in your app, offer your own text size.

**Let a tool check the basics.** Xcode has the **Accessibility Inspector**. Choose your app, open **Audits** and click **Run Audit**. A clean result does not prove that the app is accessible, so also try VoiceOver ([Apple](https://developer.apple.com/documentation/accessibility/performing-accessibility-audits-for-your-app)). ![](../assets/icons/book-open.svg)

## Speed

- Show the window first, then load data.
- Do slow work [away from the main actor](05-swiftui.md#slow-work).
- Judge speed on the **release** build: `swift build -c release`, or **Product**, **Archive** in Xcode.
- In Xcode, **Product**, **Profile** opens **Instruments**, which shows where the time goes. ![](../assets/icons/book-open.svg)

The finished example apps are small, because SwiftUI is part of macOS and not copied into the app. With their icons, for one kind of Mac, the tip calculator took 324 KB and the task list 380 KB. ![](../assets/icons/circle-check.svg)

## Privacy

- **Ask for as little as possible.** The best way to protect data is not to collect it.
- **Say what you do.** Tell people what you save, where, and what leaves their Mac.
- **Ask before you send usage data or crash reports.**
- **Let people delete their data.** Moving an app to the Trash leaves its data in the Library folder.
- **Explain each request.** When macOS asks to use a folder, the camera or the microphone, it shows your reason from `Info.plist`.
- **Know what your packages collect.** You answer for them too. In the App Store you must also declare it.

## Security

- [ ] There are no passwords or private keys in the app or in Git. That includes your signing certificate, `.p12`
- [ ] SQL uses `?` slots for values
- [ ] The app uses `https` only
- [ ] The app does not ask for the administrator password
- [ ] The **App Sandbox** is on, with only the permissions you need. See [The sandbox](06-data.md#the-sandbox)
- [ ] The **Hardened Runtime** is on when you share the app. Notarization needs it
- [ ] Files from other people are checked before use, also when they come from your own app
- [ ] Links are checked before the app opens them. Allow `https`, not everything
- [ ] Packages come from authors you trust, and you keep them up to date

---

Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Share and publish your app](08-publish.md)
