[All pages](README.md) · Next: [Kotlin basics](02-kotlin.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/01-setup.svg)

Check what your computer can do, then download only what you need.

**On this page:** [Pick your device](#pick-your-device) · [What to download](#what-to-download) · [Install the tools](#install-the-tools) · [Use a real phone](#use-a-real-phone) · [Use the emulator](#use-the-emulator) · [Build in the terminal](#build-in-the-terminal)

## Pick your device

**Android Studio** is Google's free app for making Android apps. It needs the same memory and storage on every system:

| | Android Studio, with a real phone | Android Studio and the emulator |
|---|---|---|
| Memory | 8 GB | 16 GB |
| Free storage | 8 GB | 16 GB, and up to 6 GB more for each extra pretend phone |
| Google recommends | 32 GB of memory, and an SSD with 32 GB free or more | The same |

Source: [Install Android Studio](https://developer.android.com/studio/install). These are minimums, so expect to wait more on a computer that only just meets them.

Open yours:

<details>
<summary><strong>Windows PC</strong></summary>

**You can do everything in this guide.** Both example apps were built and tested on Windows with commands ![](../assets/icons/circle-check.svg). Android Studio itself was not opened.

- **Windows:** 64-bit Windows 10 or newer.
- **Processor:** Google asks for a design newer than 2017, such as an 8th generation Intel Core i5 or an AMD Ryzen 1000. It says that Intel N-series and U-series chips, common in thin laptops, are not recommended.
- **Emulator:** also needs a graphics card with 4 GB of its own memory, and **virtualization** turned on. See [Use the emulator](#use-the-emulator). If your laptop has no such card, use a real phone.
- **ARM laptops** (Snapdragon chips) are not supported.

</details>

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**You can do everything in this guide.** Both example apps were built and tested on a Mac with Apple silicon, with commands ![](../assets/icons/circle-check.svg). Android Studio itself was not opened.

- **macOS:** 12 or newer. Google recommends the latest.
- **Download the right file:** the one for **Mac with Apple chip**, not Intel.
- **Emulator:** nothing extra to turn on. Choose a pretend phone with an **arm64** system image. The Intel (x86) ones do not suit your chip.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**You can do everything in this guide today, but plan for change.** Both example apps were built and tested on an Intel Mac with commands ![](../assets/icons/circle-check.svg). Android Studio itself was not opened.

- **macOS:** 12 or newer.
- **Processor:** 6th generation Intel Core or newer. That fits most Macs from 2016 on. A MacBook Pro from 2017 has a 7th generation chip and can run macOS 13, so it qualifies.
- **Google is ending support for Intel Macs.** The [install page](https://developer.android.com/studio/install) says it is "phasing out support" for them. It gives no date and no last version. The current Android Studio still has an Intel download.
- **Emulator:** choose an **x86_64** system image. New ones are still published. On an older two-core Mac, a real phone will feel much faster.
- **Good news for publishing:** unlike the App Store, Google Play does not ask for a new Mac. If Android Studio stops supporting yours, you can still build with a Windows or Linux computer, or on [GitHub](07-quality.md#let-github-test-it).

</details>

<details>
<summary><strong>Linux PC</strong></summary>

**You can do everything in this guide.** The example apps were built, tested and used in the emulator on Ubuntu 26.04 ![](../assets/icons/circle-check.svg). Android Studio itself was not opened.

- **System:** a 64-bit Linux with GNOME, KDE or Unity, and glibc 2.31 or newer.
- **Processor and graphics:** the same as Windows, above.
- **Emulator:** needs **KVM**, the virtual machine support in Linux. See [Use the emulator](#use-the-emulator).
- **Ubuntu** also needs some 32-bit packages. The [install page](https://developer.android.com/studio/install) lists them.
- **ARM computers**, such as a Raspberry Pi, are not supported.

</details>

<details>
<summary><strong>Chromebook, tablet, or a computer that is too weak</strong></summary>

This part comes from official pages and was not run.

- **Chromebook:** Google has an Android Studio download for ChromeOS, and [recommends](https://chromeos.dev/en/android-environment) 8 GB of memory and an Intel i5 or better. The [install page](https://developer.android.com/studio/install) says that you can only run your app on a connected phone, not in the emulator.
- **Learn Kotlin in a browser.** [Kotlin Playground](https://play.kotlinlang.org/) needs no install, so you can do [Kotlin basics](02-kotlin.md) on any device.
- **Borrow a real phone from Google.** Device Streaming runs your app on phones in Google's labs, with 30 free minutes a month ([prices](https://firebase.google.com/docs/test-lab/usage-quotas-pricing)). You still need Android Studio on a computer.
- **Do not start with Firebase Studio or Android Studio Cloud.** Both close on March 22, 2027, and new sign-ups are already off ([Firebase Studio](https://firebase.google.com/docs/studio), [Android Studio Cloud](https://developer.android.com/studio/preview/android-studio-cloud)). Some older guides still suggest them.

</details>

**Not sure what you have?** On Windows, open **Settings**, **System**, **About**. On a Mac, open the Apple menu, then **About This Mac**. It says **Chip** on Apple silicon, or **Processor** on Intel.

## What to download

| Tool | What it is for | How you get it | Cost |
|---|---|---|---|
| ![](../assets/icons/logos/androidstudio.svg) [Android Studio](https://developer.android.com/studio) Rabbit 3 | Writing, building and running apps | One download, about 1.5 GB | Free |
| Android SDK | The Android parts that your app is built with | Android Studio downloads it when you first open it | Free |
| ![](../assets/icons/logos/kotlin.svg) Kotlin 2.5 | The language | Comes with each project | Free |
| ![](../assets/icons/logos/compose.svg) Jetpack Compose | The toolkit for screens | Comes with each project | Free |
| ![](../assets/icons/logos/gradle.svg) Gradle 9 | Collects the parts and builds the app | Comes with each project | Free |
| JDK, also called Java | Gradle runs on it | Comes inside Android Studio | Free |
| A pretend phone | Trying your app without a phone | Device Manager, inside Android Studio. Over 2 GB each | Free |
| An Android phone and a data cable | Trying your app for real | Optional, but you need a phone to publish | Yours |
| [Play Console account](https://play.google.com/console/signup) | Google Play | Only when you publish | 25 USD, once |

**Languages you will use:** only Kotlin. You do not need Java, Android's older language, to start. The build files are written in Kotlin too.

You do not install Kotlin, Gradle or Java yourself. That is the most common beginner detour.

## Install the tools

![](../assets/icons/book-open.svg)

1. Download [Android Studio](https://developer.android.com/studio). The page suggests a file for your computer. On a Mac, check that it says Apple chip or Intel chip to match yours.
2. Install it:
   - **Windows:** run the `.exe` file.
   - **Mac:** open the `.dmg` file and drag Android Studio to **Applications**.
   - **Linux:** unpack the `.tar.gz` file, for example in `/opt/`, and run `studio` in `android-studio/bin/`.
3. Open it and follow the **Setup Wizard**. Read and accept the licences. It then downloads the Android SDK, so use a good connection.

**Add the exact SDK for this guide.** The examples are built with Android **37.1**. Android Studio may offer to install it when you open a project. If not, open **SDK Manager**. From the welcome screen, it is under **More Actions**. With a project open, it is under **Tools**. Then open **SDK Platforms**, tick **Show Package Details**, choose Android 37.1, and press **Apply**.

## Use a real phone

![](../assets/icons/book-open.svg) This is the lightest choice for your computer. The examples need Android 8 or newer.

1. On the phone, open **Settings**, **About phone** and tap **Build number** seven times. On a Samsung, it is under **Software information**. You will see "You are now a developer!"
2. Go back and open **System**, **Developer options**. Names differ between brands, so search Settings if you cannot find it.
3. Turn on **USB debugging**.
4. Connect the phone with a cable that carries data. Some cables only charge.
5. Unlock the phone and allow this computer when it asks.
6. Later, when you have a project open in Android Studio, choose your phone in the list next to the **Run** button. [Project 1](03-first-app.md#run-the-finished-app) shows when.

**On Windows**, the phone may also need a driver from its maker. For a Google Pixel, get **Google USB Driver** in **SDK Manager**, **SDK Tools**. Google [lists the others](https://developer.android.com/studio/run/oem-usb).

**On Ubuntu**, add yourself to the `plugdev` group, install one package, then log out and in again:

```bash
sudo usermod -aG plugdev $LOGNAME
```

```bash
sudo apt-get install android-sdk-platform-tools-common
```

**Without a cable:** with Android 11 or newer, turn on **Wireless debugging** in Developer options. Then choose **Pair Devices Using Wi-Fi** in the device list in Android Studio and scan the code. Both must be on the same Wi-Fi.

Source: [Run apps on a hardware device](https://developer.android.com/studio/run/device). **Turn USB debugging off** when you are not using it, above all before you lend or sell the phone.

## Use the emulator

![](../assets/icons/book-open.svg)

1. In Android Studio, open **View**, **Tool Windows**, **Device Manager**. From the welcome screen, it is **More Actions**, **Virtual Device Manager**.
2. Press **+**, then **Create Virtual Device**.
3. Pick a phone, then a system image, then **Finish**. On an Intel or AMD computer choose `x86_64`. On Apple silicon choose `arm64`.
4. Press the start button next to it.

**It needs help from your processor.** Without that, it is too slow to use.

| System | What it uses | How to turn it on |
|---|---|---|
| Windows | WHPX | Turn on virtualization (Intel VT-x or AMD SVM) in the BIOS, the settings screen that you open with a key while the computer starts. The help page of your computer's maker names the key. Then open **Turn Windows features on or off**, tick **Windows Hypervisor Platform**, and restart |
| Mac | Hypervisor.Framework | Nothing to do |
| Linux | KVM | Turn on virtualization in the BIOS and [install KVM](https://developer.android.com/studio/run/emulator-acceleration#vm-linux) |

**On Windows, older guides mention HAXM or AEHD.** HAXM is no longer used, and support for AEHD ends on December 31, 2026. Use WHPX ([Google](https://developer.android.com/studio/releases/emulator)).

**The emulator does not run inside another virtual machine**, such as VirtualBox or VMware. Source: [Emulator acceleration](https://developer.android.com/studio/run/emulator-acceleration).

## Build in the terminal

You can skip this. Android Studio does all of it with buttons.

First open the project in Android Studio, then **View**, **Tool Windows**, **Terminal**. It starts in the project folder.

The terminal must know two things that Android Studio already knows:

- **Where Java is.** In Android Studio, open **Settings**, **Build, Execution, Deployment**, **Build Tools**, **Gradle**, and copy the folder shown for **Gradle JDK**. Then type one of these, with your folder between the quotes. It lasts until you close that terminal:
  - Mac or Linux: `export JAVA_HOME="your folder"`
  - Windows PowerShell: `$env:JAVA_HOME = "your folder"`
  - Windows Command Prompt: `set "JAVA_HOME=your folder"`
- **Where the Android SDK is.** Opening the project once in Android Studio writes this into a file named `local.properties`. Do not share that file. It only fits your computer.

The usual SDK folders are `%LocalAppData%\Android\Sdk` on Windows, `~/Library/Android/sdk` on a Mac, and `~/Android/Sdk` on Linux.

Then build. Each project brings its own Gradle, so nothing else is installed. ![](../assets/icons/circle-check.svg)

```bash
./gradlew assembleDebug
```

On Windows, type `.\gradlew.bat` in place of `./gradlew`.

---

[All pages](README.md) · Next: [Kotlin basics](02-kotlin.md)
