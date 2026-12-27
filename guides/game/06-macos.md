Previous: [Windows](05-windows.md) · [All pages](README.md) · Next: [Linux and Arch Linux](07-linux.md)

# ![macOS](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/06-macos.svg)

Turn your Godot game into a Mac app, for Intel Macs, Apple silicon Macs, or both.

![](../assets/icons/circle-check.svg) **Run:** Star Catcher was exported for Intel with the ad-hoc signature, and the app opened on an Intel Mac. ![](../assets/icons/book-open.svg) **Not run:** Apple silicon, Developer ID, notarization and the App Store.

**On this page:** [What you need](#what-you-need) · [Export the game](#export-the-game) · [Which Macs?](#which-macs) · [Signing](#signing) · [Feel at home on a Mac](#feel-at-home-on-a-mac) · [Test before you share](#test-before-you-share)

## What you need

| | What | Price |
|---|---|---|
| Needed | Godot and its macOS export template | Free |
| To share without a scary warning | Apple Developer Program and Xcode | US$99 a year |

You can export a Mac game from Windows or Linux too. Choose a `.zip` then, because an `.app` made on Windows [cannot be started](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_macos.html). A `.dmg` can be made only on a Mac.

## Export the game

1. In **Editor > Manage Export Templates**, tick macOS and choose **Install Selected Templates**.
2. Open **Project > Export**, click **Add**, and choose **macOS**.
3. Write a **Bundle Identifier**, such as `com.yourname.fivetaps`.
4. Choose the **Architecture**. `universal` runs on both kinds of Mac.
5. Click **Export Project** and turn off **Export With Debug**.

## Which Macs?

| Mac | Lowest macOS for a [Godot 4.8 game](https://docs.godotengine.org/en/stable/about/system_requirements.html) | Good to know |
|---|---|---|
| Intel | macOS 11 with Compatibility, macOS 12 with Forward+ or Mobile | Older graphics chips. Test on one if you can |
| Apple silicon | macOS 13 | |
| Both | Choose `universal` | A larger download, but nobody can pick the wrong one |

Say only that you support what you tried. A game that runs on an M3 can still be too slow on a 2017 MacBook.

## Signing

**Notarization** means that Apple scans your app for harmful code. It is not a review of the game.

| You want | What to set | What players see |
|---|---|---|
| To test on your own Mac | Codesign: **Built-in (ad-hoc only)**. Notarization: **Disabled** | Nothing on your Mac |
| To give it to friends for free | The same | A warning. They must open **System Settings > Privacy & Security** and choose **Open Anyway** |
| To share it widely | A **Developer ID** certificate and notarization | A normal question the first time |
| The Mac App Store | Apple's sandbox and review | A normal install |

Many old lessons say "right-click and choose Open". [That stopped working in macOS 15](https://developer.apple.com/news/?id=saqachfa).

For Developer ID, do this on a Mac: set Codesign to **Xcode codesign** with your identity, set Notarization to **Xcode notarytool**, turn off the **Debugging** entitlement, and add your Apple details. Then [staple the result](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_macos.html), so it also works without internet. The [macOS guide](../macos/README.md) explains signing in more detail.

## Feel at home on a Mac

- **Cmd+Q** must close the game and save first.
- **Ctrl+Cmd+F** switches full screen. Godot 4.8 has this built in.
- Text must stay sharp on a Retina screen, and the window must be fine at any size.
- Switch to another app with **Cmd+Tab**. The game should pause.
- Test with a trackpad. Not everyone has a mouse, and a two-finger click is hard in a fast game.

## Test before you share

1. Upload the finished file, and download it again. Only a downloaded file shows the real warnings.
2. Move it to **Applications** and open it. An app that runs from Downloads [can fail to find its files](https://docs.godotengine.org/en/stable/tutorials/export/running_on_macos.html).
3. Play, close, and open it again. Check the saved score.
4. Try it on another Mac, if possible one with the other kind of processor.

---

Previous: [Windows](05-windows.md) · [All pages](README.md) · Next: [Linux and Arch Linux](07-linux.md)
