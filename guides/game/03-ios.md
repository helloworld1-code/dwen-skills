Previous: [Original PSP](02-psp.md) · [All pages](README.md) · Next: [Android](04-android.md)

# ![iOS and iPadOS](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/03-ios.svg)

Put your Godot game on an iPhone or iPad, test it with friends, and send it to the App Store.

![](../assets/icons/book-open.svg) **Not run.** This page comes from the linked official pages. For tested iPhone basics see the [iOS guide](../ios/README.md).

**On this page:** [What you need](#what-you-need) · [Your Mac](#your-mac) · [Export the game](#export-the-game) · [Run it on your iPhone](#run-it-on-your-iphone) · [Touch and screens](#touch-and-screens) · [TestFlight and the App Store](#testflight-and-the-app-store)

## What you need

| | What | Price |
|---|---|---|
| Needed | A Mac that can run a new Xcode | |
| Needed | [Xcode](https://apps.apple.com/us/app/xcode/id497799835) 27.3 | Free |
| Needed | Godot with the iOS export template | Free |
| To test on your own device | An Apple Account | Free, with limits |
| For TestFlight and the App Store | [Apple Developer Program](https://developer.apple.com/help/account/membership/program-enrollment/) | US$99 a year |

You can write the whole game in Godot without any Swift. You need Swift only to add special iPhone features.

## Your Mac

| Your computer | Can you make the iPhone version? |
|---|---|
| Mac with Apple silicon, macOS 26.6 or newer | Yes. [Xcode 27.3 needs this](https://developer.apple.com/xcode/system-requirements) |
| Mac with Intel | Not with Xcode 27.3 from the App Store, which needs an M1 or newer. The [iOS guide](../ios/01-setup.md) explains older versions |
| Windows, Linux, Chromebook | Make the game there, then borrow or rent a Mac for this step. Godot [exports for iOS only on a Mac](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html) |

If you have no such Mac, start with the [browser](08-browser.md) or [Android](04-android.md) version. The game stays the same.

## Export the game

1. In Godot, open **Editor > Manage Export Templates**, tick iOS, and choose **Install Selected Templates**.
2. Open **Project > Export**, click **Add**, and choose **iOS**.
3. Fill in the two fields that are needed:

| Field | What to write |
|---|---|
| **App Store Team ID** | The 10-character code of your team. Paid account: look under **Membership details** in your Apple developer account. Free account: add your Apple Account in Xcode, make an **Apple Development** certificate there, open it in **Keychain Access**, and copy the **Organizational Unit** |
| **Bundle Identifier** | A name that nobody else uses, such as `com.yourname.fivetaps` |

4. Turn on **Export Project Only**. Without it, Godot also tries to build and sign the app, and that fails before signing is set up. Then click **Export Project** and choose an **empty** folder. Use a name without spaces.
5. Open the new `.xcodeproj` file in Xcode.

Godot 4.8 games need [iOS 15 or newer](https://raw.githubusercontent.com/godotengine/godot/4.8-stable/platform/ios/export/export_plugin.h) unless you change it. The iPhone Simulator works only with the **Compatibility** renderer.

## Run it on your iPhone

1. Connect the iPhone to the Mac and tap **Trust**.
2. In Xcode, open **Signing & Capabilities** and choose your team.
3. On the iPhone, open **Settings > Privacy & Security > Developer Mode**, turn it on, and restart. The switch [appears only after](https://developer.apple.com/documentation/xcode/enabling-developer-mode-on-a-device) you connected it to Xcode.
4. Choose your iPhone at the top of Xcode and press **Run**.

With a free account the game [stops opening after 7 days](https://developer.apple.com/help/account/basics/about-your-developer-account), and you can have 3 devices and 3 apps on each. Run it from Xcode again to renew it.

## Touch and screens

Test these on a real device. The Simulator cannot show how fast a game is or how it feels.

- **Fingers cover things.** Keep the action above the thumb, and make buttons at least 44 × 44 points.
- **Rounded corners and the camera.** Keep scores and buttons away from the edges.
- **Turning.** Choose upright or sideways in **Project Settings > Display > Window > Handheld**, or make both work.
- **Phone calls.** Pause when the player leaves the game. [Star Catcher does this](20-production.md#4-pause-when-the-player-leaves).
- **Sound.** It must come back after a call or after the player used another app.
- **Heat and battery.** Play for 15 minutes on your oldest device.

## TestFlight and the App Store

1. In Xcode, choose **Product > Archive**, then **Distribute App**.
2. In [App Store Connect](https://appstoreconnect.apple.com/), add the build to **TestFlight** and invite testers.
3. Fix what they find. Then fill in the store page, the age rating and the privacy answers.
4. Send it to [App Review](https://developer.apple.com/app-store/review/guidelines/).

| Rule | Since or from |
|---|---|
| Build with [Xcode 26 or newer and SDK 26](https://developer.apple.com/support/upcoming-requirements/) | April 28, 2026 |
| Support iOS 13 or newer as the lowest version | September 9, 2026 |
| Build with [SDK 27, lowest version iOS 15](https://developer.apple.com/app-store/submitting/) | April 2027 |

**Before you sell things inside the game,** read the payment rules in section 3 of the guidelines. Random rewards that players pay for ("loot boxes") must show the chances first. If your game is for children, there are extra rules about adverts and data.

For signing, screenshots and review in detail, use [Test and publish](../ios/README.md#pages) in the iOS guide.

---

Previous: [Original PSP](02-psp.md) · [All pages](README.md) · Next: [Android](04-android.md)
