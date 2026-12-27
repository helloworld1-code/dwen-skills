Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/10-tested.svg)

What ran on a real machine, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Not tested](#not-tested) · [Official sources](#official-sources)

## What was tested

Tested on December 25, 2026, on GitHub's computers, with Java 21, Gradle 9.9.4, Android Gradle plugin 9.5.3 and Kotlin 2.5.0. You can see [every run](https://github.com/helloworld1-code/dwen-skills/actions/workflows/android-check.yml).

| What | Tip calculator | Task list |
|---|---|---|
| Built, with the quick tests, on Windows | ![](../assets/icons/circle-check.svg) 4 tests passed | ![](../assets/icons/circle-check.svg) 6 tests passed |
| The same on a Mac with Apple silicon, macOS 26 | ![](../assets/icons/circle-check.svg) Passed | ![](../assets/icons/circle-check.svg) Passed |
| The same on a Mac with Intel, macOS 26 | ![](../assets/icons/circle-check.svg) Passed | ![](../assets/icons/circle-check.svg) Passed |
| The same on Linux, Ubuntu 26.04 | ![](../assets/icons/circle-check.svg) Passed | ![](../assets/icons/circle-check.svg) Passed |
| Android's lint | ![](../assets/icons/circle-check.svg) No problems | ![](../assets/icons/circle-check.svg) No problems |
| Used in the emulator: Android 8, 16 and 17 | ![](../assets/icons/circle-check.svg) 3 tests passed on each | ![](../assets/icons/circle-check.svg) 2 tests passed on each |
| Accessibility checks: Android 16 and 17 | ![](../assets/icons/circle-check.svg) Passed | ![](../assets/icons/circle-check.svg) Passed |
| Bundle for Google Play | ![](../assets/icons/circle-check.svg) Built, not signed | ![](../assets/icons/circle-check.svg) Built, not signed |

**What the emulator tests do:** they type a bill, choose a tip, and check the total and the error message. In the task list, they add, tick and delete tasks, make the screen again as if the phone was turned, and close and reopen a real database.

| Code on the pages | Result |
|---|---|
| The practice code on [Kotlin basics](02-kotlin.md) | ![](../assets/icons/circle-check.svg) Ran, and printed exactly what the page shows |
| Everything on [Compose ideas](05-compose.md), and the settings example | ![](../assets/icons/circle-check.svg) Accepted by the compiler |
| The internet example on [Save and load data](06-data.md) | ![](../assets/icons/circle-check.svg) Got a real answer from GitHub |

These checks run again each time the examples or these pages change.

## Not tested

- **Any real phone or tablet**
- **Android Studio.** Menu names and buttons come from Google's pages
- The emulator on Windows or a Mac. It only ran on Linux
- Real use with TalkBack, large text, Dark theme or a foldable phone
- The optimized release build on a phone. It was built, but not opened
- Signing, Play Console and Google Play
- Chromebooks

If a step does not work for you, please open an issue with your system, your Android Studio version and the full error message.

## Official sources

Opened on December 24 and 25, 2026.

- **Learn:** [Kotlin docs](https://kotlinlang.org/docs/home.html), [Android Basics with Compose](https://developer.android.com/courses/android-basics-compose/course), [Jetpack Compose](https://developer.android.com/develop/ui/compose/documentation), [App architecture](https://developer.android.com/topic/architecture), [Room](https://developer.android.com/training/data-storage/room), [Navigation 3](https://developer.android.com/guide/navigation/navigation-3), [Testing Compose](https://developer.android.com/develop/ui/compose/testing)
- **Versions:** [Android Studio](https://developer.android.com/studio/releases), [Android Gradle plugin](https://developer.android.com/build/releases/gradle-plugin), [Kotlin releases](https://kotlinlang.org/docs/releases.html), [Kotlin and Gradle](https://kotlinlang.org/docs/gradle-configure-project.html), [Compose BOM](https://developer.android.com/develop/ui/compose/bom), [Android 17](https://developer.android.com/about/versions/17)
- **Devices:** [Install Android Studio](https://developer.android.com/studio/install), [Emulator](https://developer.android.com/studio/run/emulator), [Emulator acceleration](https://developer.android.com/studio/run/emulator-acceleration), [Real phones](https://developer.android.com/studio/run/device), [Android Studio on ChromeOS](https://chromeos.dev/en/android-environment)
- **Publishing:** [Play Console help](https://support.google.com/googleplay/android-developer/), [Target API level](https://developer.android.com/google/play/requirements/target-sdk), [App signing](https://developer.android.com/studio/publish/app-signing), [Developer verification](https://developer.android.com/developer-verification)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons, and some banner icons, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. The titles use the [Inter](https://rsms.me/inter/) typeface (SIL Open Font License). The Android robot is reproduced or modified from work created and shared by Google and used according to terms described in the Creative Commons 3.0 Attribution License. Logos are trademarks of their owners and are used only to name each technology. This guide is not made or approved by Google.

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
