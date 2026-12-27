Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Put it on the App Store](08-publish.md)

# ![Test and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/07-quality.svg)

Find problems before other people do.

**On this page:** [Automated tests](#automated-tests) · [Let GitHub test it](#let-github-test-it) · [Test on a real iPhone](#test-on-a-real-iphone) · [Find a bug](#find-a-bug) · [Accessibility](#accessibility) · [Speed](#speed) · [Privacy](#privacy) · [Security](#security)

## Automated tests

A test runs a piece of your code and checks the answer. Test the rules first: maths, input checks and saving.

![](../assets/icons/circle-check.svg) This one is from Project 1:

```swift
@Test func addsTenPercent() {
    let tip = Tip(bill: 850, percent: 10)
    #expect(tip.amount == 85)
    #expect(tip.total == 935)
}
```

| Kind | Swift | Expo |
|---|---|---|
| Rules and data | Swift Testing: `@Test` and `#expect` | Jest |
| A screen | A UI test, with XCUIAutomation | React Native Testing Library |
| How to run | `swift test`, or **Command + U** in Xcode | `npm test` |

In Project 1 these are two different sets. `swift test` runs the maths tests, and **Command + U** in `TipCalculator.xcodeproj` runs the screen tests. Run both.

**XCTest** is Apple's older test tool. It still works, and Apple still recommends it for speed tests. From Xcode 27.3, UI tests can use Swift Testing too. In older versions, use XCTest for those ([release notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27_3-release-notes)).

## Let GitHub test it

![](../assets/icons/circle-check.svg) GitHub can build your app on its Macs and use it in the iPhone simulator each time you push. That is free for public repositories ([GitHub](https://docs.github.com/en/billing/concepts/product-billing/github-actions)). It also works if you have no Mac.

This guide does that with both example apps. As a start, look at [`ios-check.yml`](../../.github/workflows/ios-check.yml), the folder [`ios-checks`](../../.github/ios-checks) and [`TipScreenTests.swift`](examples/01-tip-calculator/UITests/TipScreenTests.swift). The tests look for the words of these two apps, so write your own.

**What these tests taught us:** a machine can also check accessibility, with `performAccessibilityAudit()`. It found headings that were too faint in the tip calculator, and they were fixed. It also gave warnings that came and went on the same screen. Look at each one before you change your code or ignore it.

## Test on a real iPhone

The simulator is quick, but it uses your Mac's power and connection. Before you publish, try this on a real phone:

- [ ] Open the app with no internet, then turn it on again
- [ ] Close the app halfway through a task, then open it
- [ ] Type nothing, very long text, and emoji
- [ ] Say no to every permission
- [ ] Use Dark Mode, very large text, and the phone sideways
- [ ] Use the smallest and the largest iPhone you support
- [ ] Update from the old version with data already saved

## Find a bug

1. Make it happen again, and write down the exact steps.
2. Read the first error message, not the last.
3. Check your guess. In Xcode, click a line number to add a **breakpoint**. The app stops there, and you can look at each value ([Apple](https://developer.apple.com/documentation/xcode/setting-breakpoints-to-pause-your-running-app)). In Expo, use `console.log`, or press **j** in the terminal to open the debugger.
4. Fix one thing, then repeat the steps.
5. Write a test, so the bug cannot come back unnoticed.

## Accessibility

Many people use iPhones with a screen reader, large text or strong contrast. Apple's controls already do much of this work, so use them where you can.

- [ ] **VoiceOver:** turn it on in **Settings**, **Accessibility**, and use your app without looking. Each button should say what it does
- [ ] **Labels:** give a label to any button that is only an icon: `.accessibilityLabel("Delete")` in SwiftUI, `accessibilityLabel="Delete"` in React Native
- [ ] **Large text:** use system text styles such as `.font(.body)`, and check the largest size
- [ ] **Touch size:** make every button at least 44 by 44 points ([Apple](https://developer.apple.com/design/human-interface-guidelines/buttons))
- [ ] **Contrast:** at least 4.5 to 1 for normal text ([Apple](https://developer.apple.com/design/human-interface-guidelines/accessibility))
- [ ] **Colour:** never show a meaning with colour alone. Add a word or a shape

## Speed

- Do slow work, such as loading a file, with `async` code so the screen keeps moving.
- Use a `List` or `FlatList` for long lists. Do not put hundreds of rows in a plain stack.
- Shrink large photos before you show them.
- Measure before you change anything. **Instruments** comes with Xcode and shows what is slow ([tutorials](https://developer.apple.com/tutorials/instruments)).

## Privacy

![](../assets/icons/book-open.svg)

- **Ask for as little as possible.** The best way to protect data is not to collect it.
- **Explain every permission.** The camera, photos, location and Face ID each need a short reason in the app's settings file. Without it, the app can crash or be rejected ([Apple](https://developer.apple.com/documentation/uikit/requesting-access-to-protected-resources)).
- **Ask at the right moment.** Ask for the camera when someone taps the camera button, not when the app opens.
- **Fill in a privacy manifest if you need one.** Some Apple features, including the storage behind `@AppStorage`, need a declared reason in a file named `PrivacyInfo.xcprivacy` ([Apple](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api)). Packages you add can need their own.

## Security

- [ ] Passwords and tokens are in the Keychain, not in settings or logs
- [ ] There are no private keys in the app or in Git
- [ ] The app uses `https` only
- [ ] The server checks every request again. Anyone can send it a request without your app
- [ ] SQL uses question marks for values
- [ ] Packages come from authors you trust, and you keep them up to date

For more, read the [OWASP Mobile Top 10](https://owasp.org/www-project-mobile-top-10/), a well-known list of common app risks.

---

Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Put it on the App Store](08-publish.md)
