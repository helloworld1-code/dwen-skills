Previous: [Kotlin basics](02-kotlin.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)

# ![Project 1: your first app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/03-first-app.svg)

Build a tip calculator with Kotlin and Jetpack Compose, and run it on a phone.

**On this page:** [What you will make](#what-you-will-make) · [Run the finished app](#run-the-finished-app) · [Make it yourself](#make-it-yourself) · [Check it](#check-it) · [How the code works](#how-the-code-works) · [What the other files do](#what-the-other-files-do) · [Practice](#practice)

## What you will make

<img src="../assets/screens/android-tip-calculator.png" alt="Tip calculator on an Android phone with a bill of 850, a 10 percent tip of 85.00 and a total of 935.00" width="300">

You type a bill, choose a tip, and see the total. The picture comes from the Android 17 emulator.

The finished code is in [`examples/01-tip-calculator`](examples/01-tip-calculator). These are the files with your own code:

| File | Job |
|---|---|
| [`Tip.kt`](examples/01-tip-calculator/app/src/main/java/com/example/tipcalculator/Tip.kt) | The maths and the input check. No screen code |
| [`TipScreen.kt`](examples/01-tip-calculator/app/src/main/java/com/example/tipcalculator/TipScreen.kt) | The screen |
| [`MainActivity.kt`](examples/01-tip-calculator/app/src/main/java/com/example/tipcalculator/MainActivity.kt) | Starts the app and shows the screen |
| [`strings.xml`](examples/01-tip-calculator/app/src/main/res/values/strings.xml) | The words on the screen, ready to be translated |
| [`TipTest.kt`](examples/01-tip-calculator/app/src/test/java/com/example/tipcalculator/TipTest.kt) | Checks the maths and the input |
| [`TipScreenTest.kt`](examples/01-tip-calculator/app/src/androidTest/java/com/example/tipcalculator/TipScreenTest.kt) | Uses the app on a phone, the way a person would |

## Run the finished app

The app was built and used in the emulator with commands ![](../assets/icons/circle-check.svg). The Android Studio steps below come from its documentation ![](../assets/icons/book-open.svg).

1. Download this repository, if you have not already. Without Git, use the green **Code** button on GitHub, choose **Download ZIP** and unpack it. That folder is named `dwen-skills-main`, so use that name in the paths below. On a Mac, move it out of Downloads, for example into your home folder, because macOS protects Documents, Desktop and Downloads. With [Git](../web/01-setup.md#install-the-tools), run this in your home folder:

```bash
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. In Android Studio, choose **Open** and pick the folder `dwen-skills/guides/android/examples/01-tip-calculator`. Open that folder, not the whole repository.
3. Wait for the **sync** to finish. The first time, it downloads Gradle and the libraries, which can take several minutes.
4. Choose your phone or emulator at the top, and press **Run**, the green triangle.

**Try these:**

- Type `850` with a 10% tip. The total should be `935.00`.
- Turn the phone sideways. The bill should still be there.
- Set the phone's text to the largest size. Everything should still be readable.
- Turn on Dark theme.

## Make it yourself

![](../assets/icons/book-open.svg) Starting from an empty project teaches you more than opening a finished one.

1. Choose **New Project**, then **Empty Activity**. Pick the one with the Compose logo, not **Empty Views Activity**.
2. Name it `Tip calculator`, set the package name to `com.example.tipcalculator`, and choose API 26 as the minimum SDK. That is Android 8. On a Mac, do not save it in Documents, Desktop or Downloads, because macOS protects those folders.
3. Press **Finish**, wait for the sync, and run the empty app once. If this works, your setup is fine.
4. Create `Tip.kt` next to `MainActivity.kt`: right-click the package, then **New**, **Kotlin Class/File**. Copy the example's code into it.
5. Do the same with `TipScreen.kt`.
6. Open `res/values/strings.xml` in your project and replace everything in it with the example's `strings.xml`. Do not keep both, because a name such as `app_name` may only appear once.
7. In `MainActivity.kt`, replace what is inside the theme with `TipScreen()`. Android Studio gave your theme its own name, so keep that one.
8. Run it.

If the build says that a library needs a newer `compileSdk`, copy the `compileSdk` lines from the example's [`app/build.gradle.kts`](examples/01-tip-calculator/app/build.gradle.kts).

## Check it

![](../assets/icons/circle-check.svg) Run these in the project folder. The first three need no phone. See [Build in the terminal](01-setup.md#build-in-the-terminal) first.

| Command | What it does |
|---|---|
| `./gradlew assembleDebug` | Builds the app |
| `./gradlew testDebugUnitTest` | Runs 4 quick tests of the maths and the input |
| `./gradlew lintDebug` | Looks for common Android mistakes |
| `./gradlew connectedDebugAndroidTest` | Runs 3 tests on a connected phone or a running emulator |

In Android Studio, press the green arrow next to a test instead.

**Lint is worth running.** While this example was being made, lint found a theme that only exists on Android 10 and newer, although the app promises to work on Android 8.

## How the code works

**The maths is separate from the screen.** `Tip` does not know about buttons or text fields, so a test can check it without a phone.

```kotlin
val tip = Tip(BigDecimal(850), 10)
assertEquals(BigDecimal("85.00"), tip.amount)
assertEquals(BigDecimal("935.00"), tip.total)
```

**Money uses `BigDecimal`, not `Double`.** A `Double` stores most decimals as a near value, so small errors can build up. `BigDecimal` keeps them exact.

**The screen has two pieces of state.**

```kotlin
val billField = rememberTextFieldState()
var percent by rememberSaveable { mutableIntStateOf(10) }
```

- `rememberTextFieldState` holds what is typed.
- `rememberSaveable` keeps the value when Android makes the screen again. That happens when you turn the phone. A plain `remember` would lose it.
- The tip and total are not stored. They are worked out from the state each time, so they can never be out of date.

**Typed text is checked first.** `parseBill` returns `null` for text such as `abc`. The screen then shows a message in place of a wrong total. It also accepts a comma, or other digits such as Arabic ones, when the phone's language uses them.

**`Scaffold` keeps the app clear of the system bars.** Android draws your app behind the clock and the bottom bar. `Scaffold` measures them and gives you `innerPadding`. You must use it, or your title can end up under the clock.

**The words live in `strings.xml`.** `stringResource(R.string.bill)` fetches one. To translate the app, you add a second file, and the code stays the same.

## What the other files do

| File | Job |
|---|---|
| [`app/build.gradle.kts`](examples/01-tip-calculator/app/build.gradle.kts) | Your app's ID, version, Android versions and libraries |
| [`gradle/libs.versions.toml`](examples/01-tip-calculator/gradle/libs.versions.toml) | The version of every tool and library, in one place |
| [`AndroidManifest.xml`](examples/01-tip-calculator/app/src/main/AndroidManifest.xml) | Tells Android the app's name, icon, first screen and permissions |
| `gradlew`, `gradlew.bat` and `gradle/wrapper/` | Download and start the right Gradle. Keep them in Git |

**Three Android versions in one project** confuse everyone at first:

| Setting | Here | Meaning |
|---|---|---|
| `minSdk` | 26 | The oldest Android that can install the app (Android 8) |
| `targetSdk` | 37 | The newest Android whose rules you have followed (Android 17). Google Play sets a minimum for this |
| `compileSdk` | 37.1 | The Android parts available while building. The newest Compose needs 37.1. It does not change which phones can install the app |

## Practice

1. Add a 25% choice.
2. Split the total between people. Before you change the screen, write a test for it, including a total that does not divide evenly.
3. Add a second language: right-click `res`, then **New**, **Android Resource Directory**, and choose **Locale** and a language. Copy `strings.xml` into the new folder and translate the words in it. Then change the phone's language and look.
4. Remember the last tip after the app closes. See [Settings](06-data.md#settings).

---

Previous: [Kotlin basics](02-kotlin.md) · [All pages](README.md) · Next: [Project 2: a task list that remembers](04-task-list.md)
