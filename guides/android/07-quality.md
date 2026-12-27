Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Put it on Google Play](08-publish.md)

# ![Test and protect your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/07-quality.svg)

Find problems before other people do.

**On this page:** [Automated tests](#automated-tests) · [Let GitHub test it](#let-github-test-it) · [Test on a real phone](#test-on-a-real-phone) · [Find a bug](#find-a-bug) · [Accessibility](#accessibility) · [Speed and size](#speed-and-size) · [Privacy](#privacy) · [Security](#security)

## Automated tests

A test runs a piece of your code and checks the answer. Android has two kinds:

| | Local test | Device test |
|---|---|---|
| Folder | `src/test` | `src/androidTest` |
| Runs on | Your computer, in seconds | A phone or emulator, in minutes |
| Good for | Maths, input checks, ViewModels | Screens and the database |
| Command | `./gradlew testDebugUnitTest` | `./gradlew connectedDebugAndroidTest` |

Write mostly local tests. Add a few device tests for the paths that matter most.

![](../assets/icons/circle-check.svg) This is the start of a device test from [Project 1](examples/01-tip-calculator/app/src/androidTest/java/com/example/tipcalculator/TipScreenTest.kt). It finds things by the words on the screen, the way a person does. `see` is a small function in the same file that scrolls to a text and checks that it is visible:

```kotlin
@Test
fun showsTipAndTotal() {
    screen.onNodeWithText("Bill").performTextInput("850")
    see("85.00")
    see("935.00")
}
```

**Copying an older test?** Import the rule from `androidx.compose.ui.test.junit4.v2`. The one without `v2` is retired ([Google](https://developer.android.com/develop/ui/compose/testing/migrate-v2)).

**Android can check accessibility in the same test.** `enableAccessibilityChecks()` fails the test for problems such as missing labels, weak contrast and small buttons. It needs Android 14 or newer. Both examples use it.

## Let GitHub test it

![](../assets/icons/circle-check.svg) GitHub can build your app and use it in an emulator each time you push. Linux machines are free for public repositories. That is how this guide's examples were tested, without Android Studio.

Copy these two files as a start, and keep them in the same folders. In the first one, delete the job named `pages`, which only checks this guide, and change every `guides/android/...` path and app name to your own:

- [`android-check.yml`](../../.github/workflows/android-check.yml), the list of steps
- [`start-emulator.sh`](../../.github/android-checks/start-emulator.sh), which starts a pretend phone

## Test on a real phone

The emulator is quick, but it uses your computer's power and connection. Before you publish, try this on a real phone:

- [ ] Open the app with no internet, then turn it on again
- [ ] Leave the app halfway through a task, open five others, then come back
- [ ] Turn the phone while you type
- [ ] Type nothing, very long text, and emoji
- [ ] Say no to every permission
- [ ] Use Dark theme, the largest text, and split screen
- [ ] Use the oldest Android you support. The emulator is fine for this
- [ ] Try a phone from another brand. Samsung and Xiaomi change parts of Android
- [ ] Update from the old version with data already saved
- [ ] Test the **release** build, not only the debug one. They are built differently. A phone only accepts it once it is signed, so do this after [Make the upload file](08-publish.md#make-the-upload-file). The easiest way is the **Internal testing** track

## Find a bug

1. Make it happen again, and write down the exact steps.
2. Open **Logcat** in Android Studio: **View**, **Tool Windows**, **Logcat**. Look for red lines and `FATAL EXCEPTION`.
3. Find the first line below it with **your** package name. Click the blue link to go to that line of code. Also look for `Caused by`.
4. Check your guess. Click beside a line number to add a **breakpoint**, then press the **Debug** button. The app stops there, and you can look at each value.
5. Fix one thing, then repeat the steps.
6. Write a test, so the bug cannot come back unnoticed.

Do not log passwords, tokens or personal data.

## Accessibility

Many people use Android with a screen reader, large text or strong contrast. Material controls already do much of this work, so use them where you can.

- [ ] **TalkBack:** turn it on in **Settings**, **Accessibility**, and use your app without looking
- [ ] **Labels:** give every icon button a `contentDescription`. In a list, say which row: "Delete Buy rice", not "Delete"
- [ ] **Headings:** mark titles with `Modifier.semantics { heading() }`, so people can jump between them
- [ ] **Large text:** use `sp` or the theme's text styles, and check the largest size
- [ ] **Touch size:** at least 48 by 48 dp ([Google](https://developer.android.com/develop/ui/compose/accessibility/api-defaults))
- [ ] **Contrast:** at least 4.5 to 1 for normal text ([Google](https://developer.android.com/guide/topics/ui/accessibility/apps))
- [ ] **Colour:** never show a meaning with colour alone. Add a word or a shape

## Speed and size

- Do slow work in a coroutine, so the screen keeps moving.
- Use `LazyColumn` for long lists.
- Shrink large photos before you show them.
- **Judge speed on the release build.** Compose is much slower in a debug build.
- **Turn on R8** for the release build. It removes code you do not use. Both examples have it:

```kotlin
release {
    optimization {
        enable = true
    }
}
```

## Privacy

![](../assets/icons/book-open.svg)

- **Ask for as little as possible.** The best way to protect data is not to collect it.
- **Look for a way without a permission.** The [photo picker](https://developer.android.com/training/data-storage/shared/photo-picker) lets someone choose a picture without giving your app all of them.
- **Ask at the right moment.** Ask for the camera when someone taps the camera button, not when the app opens.
- **Keep working after a "no".** Turn off that one feature and explain why.
- **Know what your libraries collect.** On Google Play, you answer for them too.

## Security

- [ ] Login tokens are encrypted, and are not in logs
- [ ] There are no private keys in the app or in Git. That includes your signing file, `.jks` or `.keystore`
- [ ] The app uses `https` only
- [ ] The server checks every request again. Anyone can send it a request without your app
- [ ] SQL uses `:name` slots for values
- [ ] In the manifest, only the screens that other apps must open have `android:exported="true"`
- [ ] Libraries come from authors you trust, and you keep them up to date

For more, read Google's [security checklist](https://developer.android.com/privacy-and-security/security-tips) and the [OWASP Mobile Top 10](https://owasp.org/projects/mobile-top-10), a well-known list of common app risks.

---

Previous: [Save and load data](06-data.md) · [All pages](README.md) · Next: [Put it on Google Play](08-publish.md)
