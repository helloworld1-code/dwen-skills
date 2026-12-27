Previous: [iOS and iPadOS](03-ios.md) · [All pages](README.md) · Next: [Windows](05-windows.md)

# ![Android](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/04-android.svg)

Put your Godot game on an Android phone, then prepare it for Google Play.

![](../assets/icons/book-open.svg) **Not run.** This page comes from the linked official pages. For tested Android basics see the [Android guide](../android/README.md).

**On this page:** [What you need](#what-you-need) · [Set up Android in Godot](#set-up-android-in-godot) · [Put it on your phone](#put-it-on-your-phone) · [Phones, tablets and foldables](#phones-tablets-and-foldables) · [Make the Google Play file](#make-the-google-play-file) · [Google Play](#google-play) · [Rules with dates](#rules-with-dates)

## What you need

| | What | Price |
|---|---|---|
| Needed | Godot 4.8 on Windows, Mac or Linux | Free |
| Needed | Java 17 and the Android SDK. Godot can install both | Free |
| Recommended | An Android phone and a USB cable that carries data | |
| Not needed | [Android Studio](https://developer.android.com/studio/install). Good for its emulator and measuring tools. It wants 8 GB of memory, or 16 GB with the emulator | Free |
| For Google Play | A [Play Console account](https://support.google.com/googleplay/android-developer/answer/6112435?hl=en) | US$25, once |

You do not need Kotlin or Java for a game. They help only when you add special Android features.

## Set up Android in Godot

1. Install the Android files in **Editor > Manage Export Templates**.
2. Choose **[Project > Setup Android Build](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html)** and follow the steps. New in 4.8, it downloads Java and the Android SDK for you.
3. Open **Project > Export**, click **Add** and choose **Android**.
4. Under **Package**, set a **Unique Name**, such as `com.yourname.fivetaps`. You can never change it after you publish.

<details>
<summary><strong>If you want to install the tools yourself</strong></summary>

Install OpenJDK 17 and the Android command-line tools. Godot 4.8 asks for `platform-tools`, `build-tools;36.1.0`, `platforms;android-36`, `ndk;29.0.14206865` and `cmake;3.22.1`. Then write both folders in **Editor Settings > Export > Android**.

</details>

## Put it on your phone

1. On the phone, open **Settings > About phone** and tap **Build number** seven times.
2. In **Developer options**, turn on **USB debugging**.
3. Connect the phone and accept the question on its screen.
4. In Godot, click the Android button at the top right. The game is copied to the phone and starts.

If the phone does not appear, this command shows why. `unauthorized` means you did not accept the question on the phone yet. If the terminal cannot find `adb`, use the full path: it is in the `platform-tools` folder of the **Android SDK Path** shown in **Editor Settings > Export > Android**.

```bash
adb devices
```

Then turn on airplane mode and play a full round. A game that needs no internet should work without it.

## Phones, tablets and foldables

| Device | Think about |
|---|---|
| Cheap or old phone | Use **Compatibility**. It runs on [Android 7 or newer](https://docs.godotengine.org/en/stable/about/system_requirements.html). Forward+ and Mobile need Android 9 |
| New phone, 120 Hz screen | Multiply movement by `delta`, or the game runs too fast |
| Tablet | More space, but fingers sit at the sides |
| Foldable | The window changes size during a round. Keep the score, and keep touches in the right place |
| Chromebook | Keyboard and mouse must work, not only touch |

## Make the Google Play file

Google Play wants an **AAB** file. An **APK** is for copying to a phone yourself.

1. Make a key. It proves that updates come from you. Run this once. If the terminal cannot find `keytool` or Java, use the full path: it is in the `bin` folder of the **Java SDK Path** shown in **Editor Settings > Export > Android**.

```bash
keytool -v -genkey -keystore mygame.keystore -alias mygame -keyalg RSA -validity 10000
```

2. In the export window, turn on **Use Gradle Build**, and set **Export Format** to **Export AAB**.
3. Under **Keystore**, fill in **Release**, **Release User** (`mygame`) and **Release Password**.
4. Click **Export Project** and turn **off** **Export With Debug**.

**Look after that key.** Keep a copy in a safe place, and never put it or its password on GitHub. Godot saves the password in `.godot/export_credentials.cfg`, so the `.godot` folder must stay out of Git. Both examples have a `.gitignore` file that does this.

## Google Play

1. Pay the fee and prove who you are.
2. Create the app, turn on [Play App Signing](https://developer.android.com/studio/publish/app-signing), and upload the AAB to **Internal testing** first.
3. Fill in the store page, the age rating and [Data safety](https://support.google.com/googleplay/android-developer/answer/10787469?hl=en). Adverts and statistics tools in your game count too.
4. **New personal account?** If you made it after November 13, 2023, you need a **closed test** with [12 testers for 14 days without a break](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en). Internal testing does not count. Then you apply for production access before you can publish.

**Without Google Play** you can share an APK, for example on [itch.io](15-itch-io.md). Google is adding [developer verification](https://developer.android.com/developer-verification), also for apps from outside the Play Store. It started on September 30, 2026 in Brazil, Indonesia, Singapore and Thailand, but only for apps from the stores that take part. An APK that people install themselves is not affected yet. In 2027 it covers all apps, in every country. Students and hobbyists can get a free account for up to 50 devices.

## Rules with dates

| Rule | Date |
|---|---|
| New games and updates [must target Android 16 (API 36)](https://developer.android.com/google/play/requirements/target-sdk). Godot 4.8 does this already | Since August 31, 2026 |
| 64-bit games [must support 16 KB memory pages](https://developer.android.com/guide/practices/page-sizes). Check every plugin you add | Updates blocked from February 1, 2027 |
| [Limits for memory use](https://support.google.com/googleplay/android-developer/answer/18852573), by the size of the phone's memory | From February 15, 2027 |
| New games and updates need [3 foldable pictures](https://developer.android.com/blog/posts/elevating-game-quality-foldables-large-screens-google-play) and a phone picture in the store | From April 2027 |
| Games must work well on large screens and foldables (Tier 3) | From August 2027 |

---

Previous: [iOS and iPadOS](03-ios.md) · [All pages](README.md) · Next: [Windows](05-windows.md)
