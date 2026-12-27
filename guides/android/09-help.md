Previous: [Put it on Google Play](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/09-help.svg)

Fixes for common errors, and what to learn next.

**On this page:** [Building](#building) · [Phone and emulator](#phone-and-emulator) · [While the app runs](#while-the-app-runs) · [Ask for help](#ask-for-help) · [What to learn next](#what-to-learn-next)

**Read the first error, not the last.** In the **Build** window, choose the top line on the left. Gradle often repeats one problem many times.

## Building

| Problem | Try this |
|---|---|
| A library must "compile against version 37.1 or later" ![](../assets/icons/circle-check.svg) | Raise `compileSdk`, not `targetSdk`. Copy the lines from the [example](examples/01-tip-calculator/app/build.gradle.kts) |
| Lint says "requires API level 29 (current min is 26)" ![](../assets/icons/circle-check.svg) | You used something that older phones do not have. Choose an older way, or check `SDK_INT` first |
| The Android SDK cannot be found | Open the project once in Android Studio. It writes the place into `local.properties` |
| The Android plugin requires Java 17, or it works in Android Studio but not in the terminal | They use different Java versions. Set `JAVA_HOME` to the [folder that Android Studio uses](01-setup.md#build-in-the-terminal) |
| Licences have not been accepted | Install the SDK part in **SDK Manager** and accept the licence there |
| "`org.jetbrains.kotlin.android` plugin is no longer required" | Delete that line. The Android plugin includes Kotlin since version 9 |
| Android Studio wants to update the Android plugin | You can say no. If you say yes, commit first and update one thing at a time |
| The first sync seems stuck | Wait. It downloads several hundred files. Check the progress bar at the bottom |
| It still fails after you fixed it | **File**, **Sync Project with Gradle Files**. If that does not help, run `./gradlew clean` |

## Phone and emulator

| Problem | Try this |
|---|---|
| The phone is not in the list | Use a cable that carries data. Turn on USB debugging. On Windows, install the phone maker's driver |
| The phone is listed as unauthorized | Unlock it and allow the computer. If no question appears, choose **Revoke USB debugging authorizations** in Developer options and connect again |
| You are still stuck | **Tools**, **Troubleshoot Device Connections** in Android Studio |
| The emulator is very slow, or does not start | [Turn on acceleration](01-setup.md#use-the-emulator), or use a real phone |
| On Linux: `libpulse.so.0: cannot open shared object file` ![](../assets/icons/circle-check.svg) | `sudo apt-get install libpulse0` |
| The system image does not fit | Use `x86_64` on Intel and AMD, and `arm64` on Apple silicon |
| The app cannot be installed because the signatures differ | An older copy, signed with another key, is on the phone. Remove it first. That also deletes its data |

## While the app runs

| Problem | Try this |
|---|---|
| The app closes at once | Read [Logcat](07-quality.md#find-a-bug), from `FATAL EXCEPTION` down |
| `NetworkOnMainThreadException` | Move the network call into a `suspend` function and start it from a ViewModel |
| Cleartext communication is not permitted | Use `https` |
| The internet works in the browser, but not in the app | Add the `INTERNET` permission to the manifest |
| The title is under the clock | Use the `innerPadding` that `Scaffold` gives you |
| A value goes back to the start when the phone is turned | Use `rememberSaveable`, or keep it in a ViewModel |
| It works in debug but crashes in release | R8 removed something. Read [Google's page on fixing this](https://developer.android.com/topic/performance/app-optimization/troubleshoot-the-optimization) |

## Ask for help

Before you ask, collect these:

- What you did, what you expected, and what happened
- The **first** error message, copied as text
- Your computer, your phone and its Android version
- Your Android Studio version, from **Help**, **About** (on a Mac, **Android Studio**, **About**)

Remove passwords, keys and private file names before you post.

Good places: [Stack Overflow](https://stackoverflow.com/questions/tagged/android), the [Kotlin community](https://kotlinlang.org/community/), and Google's [issue tracker](https://developer.android.com/studio/report-bugs) when you think it is a bug in Android Studio.

## What to learn next

1. Finish the practice tasks in [Project 1](03-first-app.md#practice) and [Project 2](04-task-list.md#practice).
2. Build one small app that you would use yourself. One screen is enough.
3. Add saved data, then tests for it.
4. Give it to one friend, and watch without helping.
5. Then try one Android feature: a home screen [widget](https://developer.android.com/develop/ui/compose/glance), [notifications](https://developer.android.com/develop/ui/views/notifications), or work in the background with [WorkManager](https://developer.android.com/develop/background-work/background-tasks/persistent).

**Using an AI tool to write code?** Ask it for small changes, read each one, and run the tests. AI tools often suggest older Android code, so check it against [Old code you will find](05-compose.md#old-code-you-will-find).

---

Previous: [Put it on Google Play](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
