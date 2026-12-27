Previous: [Swift basics](02-swift.md) · [All pages](README.md) · Next: [Project 2: an app from any computer](04-expo.md)

# ![Project 1: your first app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/03-first-app.svg)

Build a tip calculator with Swift and SwiftUI. Run it on a Mac without Xcode, or on an iPhone with Xcode.

**On this page:** [What you will make](#what-you-will-make) · [Run it on any Mac](#run-it-on-any-mac) · [Run it on an iPhone](#run-it-on-an-iphone) · [How the code works](#how-the-code-works) · [Practice](#practice)

## What you will make

<img src="../assets/screens/ios-tip-calculator.png" alt="Tip calculator on an iPhone with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="280">

You type a bill, choose a tip, and see the total. The picture comes from the iPhone simulator. A Mac uses its own style for the same code.

The finished code is in [`examples/01-tip-calculator`](examples/01-tip-calculator). These are the important files:

| File | Job |
|---|---|
| [`Tip.swift`](examples/01-tip-calculator/Sources/TipCalculator/Tip.swift) | The maths and the input check. No screen code |
| [`ContentView.swift`](examples/01-tip-calculator/Sources/TipCalculator/ContentView.swift) | The screen |
| [`TipCalculatorApp.swift`](examples/01-tip-calculator/Sources/TipCalculator/TipCalculatorApp.swift) | Starts the app and shows the screen |
| [`TipTests.swift`](examples/01-tip-calculator/Tests/TipCalculatorTests/TipTests.swift) | Checks the maths and the input |
| [`TipScreenTests.swift`](examples/01-tip-calculator/UITests/TipScreenTests.swift) | Uses the app in the iPhone simulator |
| `TipCalculator.xcodeproj` | Opens the project in Xcode, for an iPhone |

## Run it on any Mac

![](../assets/icons/circle-check.svg) You need macOS 14 or newer, and the [Command Line Tools](01-setup.md#install-the-tools) up to version 26.6. You do not need Xcode. Version 27 of the tools cannot build this app by itself, so with that version, install Xcode too.

1. Download this repository, if you have not already:

```bash
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. Go to the project:

```bash
cd dwen-skills/guides/ios/examples/01-tip-calculator
```

3. Start the app:

```bash
swift run
```

The first build can take several minutes on an older Mac. Later builds take seconds. A window opens when it is ready. Quit the app to get your terminal back.

4. Run the tests:

```bash
swift test
```

You should see `Test run with 4 tests passed`. If it says `no such module 'Testing'`, see [Errors](09-help.md#tests-without-xcode-on-version-26).

## Run it on an iPhone

You need a Mac with Xcode, and a copy of this repository (step 1 of [Run it on any Mac](#run-it-on-any-mac)). This was tested with Xcode 26.3, 26.6 and 27.3. The project file needs Xcode 16 or newer.

### The finished app

1. In Finder, open the folder `01-tip-calculator` and double-click `TipCalculator.xcodeproj`. ![](../assets/icons/book-open.svg)
2. At the top of the window, choose a simulated iPhone, then press **Command + R** to run. ![](../assets/icons/book-open.svg)

To test it without clicking, go to the same folder in Terminal and run this. It opens the app in a simulated iPhone 17, types, taps and checks the answers: ![](../assets/icons/book-open.svg)

```bash
xcodebuild test -project TipCalculator.xcodeproj -scheme TipCalculator -destination "platform=iOS Simulator,name=iPhone 17" CODE_SIGNING_ALLOWED=NO
```

If it cannot find the device, open **Xcode**, **Settings**, **Components** and install the iOS platform. Or change `iPhone 17` to a simulator that you have. GitHub ran the same tests, but it chose the simulated iPhone by its ID, not its name. ![](../assets/icons/circle-check.svg)

### Make it yourself

![](../assets/icons/book-open.svg) These steps follow Apple's documentation, and names can differ a little between Xcode versions.

1. In Xcode, choose **File**, **New**, **Project**. Under **iOS**, choose **App**.
2. Name it `TipCalculator`. Choose **SwiftUI** for the interface, **Swift** for the language, and **Swift Testing** if it asks for a testing system.
3. Open `ContentView.swift` and replace everything in it with the example's [`ContentView.swift`](examples/01-tip-calculator/Sources/TipCalculator/ContentView.swift).
4. Drag the example's [`Tip.swift`](examples/01-tip-calculator/Sources/TipCalculator/Tip.swift) into the same folder in Xcode, and choose to copy it.
5. Keep the `TipCalculatorApp.swift` that Xcode made. The example's version has extra lines that only a Mac needs.
6. Select the project in the left sidebar, then the app target, then **General**. Set **Minimum Deployments** to iOS 17, so an iPhone older than your Xcode's iOS can still run it.
7. At the top of the window, choose a simulated iPhone, or your own.
8. Press **Command + R** to run.

### On your own iPhone

![](../assets/icons/book-open.svg) Do this once:

1. Finish [Set up your iPhone](01-setup.md#set-up-your-iphone).
2. Select the project in the left sidebar, then the app target, then **Signing & Capabilities**.
3. Turn on **Automatically manage signing** and choose your team. A free account shows as a **Personal Team**.
4. Change the **bundle identifier** to something only you would use, such as `com.yourname.tipcalculator`. It is the app's unique ID.
5. Connect the iPhone and choose it at the top of the window. Then press **Command + R**.
6. If the iPhone says **Untrusted Developer**, open **Settings**, **General**, **VPN & Device Management**, choose your account and tap **Trust**. Then open the app again. This step comes from [Apple's developer forum](https://developer.apple.com/forums/thread/685271), not its documentation.

Source: [Running your app on simulated or physical devices](https://developer.apple.com/documentation/xcode/running-your-app-on-simulated-or-physical-devices).

**Try these on the phone:**

- Type `850` with a 10% tip. The total should be `935.00`.
- Make the text very large in the iPhone's settings. Everything should still be readable.
- Turn the phone sideways.
- Turn on Dark Mode.

## How the code works

**The maths is separate from the screen.** `Tip` does not know about buttons or text fields, so a test can check it in a moment.

```swift
let tip = Tip(bill: 850, percent: 10)
#expect(tip.amount == 85)
#expect(tip.total == 935)
```

**Money uses `Decimal`, not `Double`.** A `Double` stores most decimals as a near value, so small errors can build up. `Decimal` is made for numbers like prices.

**The screen has two pieces of state.**

```swift
@State private var billText = ""
@State private var percent = 10
```

`@State` means that the screen owns this value and redraws when it changes. The tip and total are not stored. They are worked out from the state each time, so they can never be out of date.

**The dollar sign makes a two-way link.** `TextField(..., text: $billText)` shows the text and also changes it when you type.

**Typed text is checked first.** `parseBill` returns `nil` for text such as `abc`. The screen then shows a message in place of a wrong total. It also accepts a comma, or other digits such as Arabic ones, when the phone's region uses them.

**`#if os(iOS)` marks code for one system.** The number keyboard only exists on iPhone and iPad, so the Mac version leaves it out.

## Practice

1. Add a 25% choice.
2. Split the total between people. Add a `Stepper` for the number of people.
3. Before you change the screen, write a test for the split, including a total that does not divide evenly.
4. Remember the last tip after the app closes. See [Settings](06-data.md#settings).

---

Previous: [Swift basics](02-swift.md) · [All pages](README.md) · Next: [Project 2: an app from any computer](04-expo.md)
