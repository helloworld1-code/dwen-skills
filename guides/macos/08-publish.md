Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Share and publish your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/08-publish.svg)

Turn your code into an app, then share it yourself or through the Mac App Store.

**On this page:** [Choose a way](#choose-a-way) · [Make an app](#make-an-app) · [The icon](#the-icon) · [Intel and Apple silicon](#intel-and-apple-silicon) · [Share it with a friend](#share-it-with-a-friend) · [Sign and notarize](#sign-and-notarize) · [The Mac App Store](#the-mac-app-store) · [Homebrew](#homebrew) · [Updates](#updates) · [Costs](#costs) · [Dates to know](#dates-to-know) · [Before you share](#before-you-share)

## Choose a way

| | Good for | What people see | You need |
|---|---|---|---|
| Your own Mac | Learning | Nothing, it opens | Nothing |
| A file without notarization | A friend who knows you | A strong warning, and several steps | Nothing |
| **A notarized file** on your website or GitHub | Most apps outside the Store | One normal question | Apple Developer Program |
| **The Mac App Store** | Reaching people who do not know you | Nothing, it installs | Apple Developer Program, the sandbox and a review |

## Make an app

A Mac app is a folder with a name that ends in `.app`. Finder shows it as one thing. Right-click an app and choose **Show Package Contents** to look inside:

```text
TipCalculator.app
└── Contents
    ├── Info.plist             facts about the app
    ├── MacOS/TipCalculator    the program
    └── Resources/AppIcon.icns the icon
```

Xcode makes this for you. Without Xcode, the script [`make-app.sh`](examples/make-app.sh) does it. ![](../assets/icons/circle-check.svg) Run it in the folder `examples`:

```bash
./make-app.sh 01-tip-calculator
```

It builds the release version, makes the folders, writes `Info.plist`, makes the icon and adds a signature. The script is short, so read it once. These are the important lines in `Info.plist`:

| Key | Meaning |
|---|---|
| `CFBundleIdentifier` | The app's unique name, such as `com.yourname.TipCalculator`. You cannot change it after the first upload to App Store Connect |
| `CFBundleShortVersionString` | The version that people see, such as `1.0.0` |
| `CFBundleVersion` | The build number. Raise it for every build that you give to others |
| `LSMinimumSystemVersion` | The oldest macOS that can open it |
| `LSApplicationCategoryType` | The category, only for the App Store. The script does not add it |

**Change `com.example`** to a name of your own before you share an app. Without Xcode, edit the line `CFBundleIdentifier` in `make-app.sh` and run it again. In the task list, also change the folder name in `TaskListApp.swift`. The app then starts with an empty list, because it looks in a new folder.

## The icon

Make one picture of 1024 by 1024 pixels, named `AppIcon.png`. The script makes the 10 sizes that a Mac needs and puts them in one `.icns` file. ![](../assets/icons/circle-check.svg)

- **Draw a full square, without round corners.** macOS 26 and newer cut the corners for you ([Apple](https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass)). On macOS 15 and older, a square icon stays square.
- **Icon Composer** is Apple's newer tool. It makes one file with light, dark and clear looks, and Xcode turns that into icons for older systems too ([Apple](https://developer.apple.com/documentation/xcode/creating-your-app-icon-using-icon-composer)). ![](../assets/icons/book-open.svg)

## Intel and Apple silicon

A **universal** app has both kinds of code, and runs well on every Mac. ![](../assets/icons/circle-check.svg)

```bash
./make-app.sh 01-tip-calculator universal
```

```bash
lipo -archs 01-tip-calculator/build/TipCalculator.app/Contents/MacOS/TipCalculator
```

The answer should be `x86_64 arm64`. The first word is Intel, the second is Apple silicon.

| Your app has | On Apple silicon | On Intel |
|---|---|---|
| Both | Yes | Yes |
| Only Apple silicon | Yes | No |
| Only Intel | Through Rosetta, up to macOS 27. Not from macOS 28, except some older games | Yes |

In Xcode, keep **Architectures** on **Standard Architectures**. The release build is then universal, unless your minimum is macOS 27, which has no Intel version ([Apple](https://developer.apple.com/documentation/xcode-release-notes/xcode-27-release-notes)). ![](../assets/icons/book-open.svg)

## Share it with a friend

Put the app in a zip file with Apple's own tool. It keeps the signature whole: ![](../assets/icons/circle-check.svg)

```bash
ditto -c -k --keepParent 01-tip-calculator/build/TipCalculator.app TipCalculator.zip
```

Your friend will see a warning that Apple could not check the app. That check is called **Gatekeeper**. To open the app anyway ([Apple](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac)): ![](../assets/icons/book-open.svg)

1. Try to open it once, and close the warning.
2. Open **System Settings**, **Privacy & Security**, and scroll down to **Security**.
3. Click **Open Anyway**. The button stays for about an hour.
4. Confirm, and type the password of the Mac.

**The old trick is gone.** Control-click and **Open** has not worked for this since macOS 15 ([Apple](https://developer.apple.com/news/?id=saqachfa)).

**Do not ask strangers to do this.** Apple says that overriding this check is the most common way a Mac gets infected ([Apple](https://support.apple.com/en-us/102445)). For them, notarize the app.

## Sign and notarize

![](../assets/icons/book-open.svg) This part needs the paid program and was **not run**.

**Signing** says who made the app, and shows if someone changed it. **Notarization** is an automatic check by Apple for harmful software. It is not a review of your idea or design.

### With Xcode

1. Choose **Product**, **Archive**.
2. In the window that opens, choose your archive and click **Distribute App**.
3. Choose **Direct Distribution**, then **Distribute**.

Xcode signs the app and sends it for notarization ([Apple](https://developer.apple.com/documentation/xcode/creating-distribution-signed-code-for-the-mac)).

### Without Xcode

The Command Line Tools have everything you need.

1. Make a **Developer ID Application** certificate. Only the Account Holder of the membership can do this ([Apple](https://developer.apple.com/help/account/certificates/create-developer-id-certificates)).
2. Go to the folder that has the app:

```bash
cd 01-tip-calculator/build
```

3. Sign the app. `-o runtime` turns on the Hardened Runtime:

```bash
codesign -s "Developer ID Application" -f --timestamp -o runtime TipCalculator.app
```

4. Save your login once. Have your Apple Account email, your **Team ID** from your developer account, and an [app-specific password](https://support.apple.com/en-us/102654) ready. Do not use your normal password. The command asks for the details, so nothing secret stays in your command history:

```bash
xcrun notarytool store-credentials "my-notary-login"
```

5. Zip the app and send it. Most take under 5 minutes:

```bash
ditto -c -k --keepParent TipCalculator.app TipCalculator.zip
```

```bash
xcrun notarytool submit TipCalculator.zip --keychain-profile "my-notary-login" --wait
```

6. Attach the answer to the app, so that it also opens without the internet:

```bash
xcrun stapler staple TipCalculator.app
```

7. **Make the zip again**, because the first one has the app without the answer. Then go back to `examples` with `cd ../..`

If Apple refuses it, `xcrun notarytool log` followed by the ID and `--keychain-profile "my-notary-login"` tells you why ([Apple](https://developer.apple.com/documentation/security/customizing-the-notarization-workflow)).

**Never lose or share the certificate's private key.** If your certificate is revoked, people can no longer open the apps that you signed with it.

### Zip, disk image or installer?

| | Use it for |
|---|---|
| `.zip` | The simplest. People move the app to **Applications** themselves |
| `.dmg`, a disk image | The usual look for Mac downloads |
| `.pkg`, an installer | Only when files must go to several places. It needs a second certificate, Developer ID Installer |

![](../assets/icons/circle-check.svg) Make a simple disk image from a folder that has your app in it:

```bash
hdiutil create -volname "Tip Calculator" -srcFolder 01-tip-calculator/build/TipCalculator.app -o TipCalculator.dmg
```

To give it to strangers, sign and notarize the disk image too ([Apple](https://developer.apple.com/documentation/xcode/packaging-mac-software-for-distribution)).

**Put the file on GitHub** with **Releases**. Each file must be under 2 GiB, and downloads have no limit ([GitHub](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)).

## The Mac App Store

![](../assets/icons/book-open.svg) Taken from Apple's pages. Nothing was sent to the Store.

1. **Join** the [Apple Developer Program](https://developer.apple.com/programs/enroll/).
2. **Turn on the sandbox** in Xcode, with only the permissions you need. See [The sandbox](06-data.md#the-sandbox).
3. **Make the app's page** in [App Store Connect](https://appstoreconnect.apple.com/): **Apps**, **+**, **New App**, **macOS**. Use the same bundle ID as the app.
4. **Fill it in:** description, keywords, category, copyright, age questions, privacy answers and at least one picture. You also need two web pages that are already online: a **privacy policy**, and a **support page** with a way to contact you ([Apple](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/)). Mac pictures must be 1280 x 800, 1440 x 900, 2560 x 1600 or 2880 x 1800 pixels ([Apple](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/)).
5. **Upload:** in Xcode, **Product**, **Archive**, **Distribute App**, **App Store Connect**. This guide's packages need an Xcode app project first.
6. **Test with TestFlight:** up to 100 people from your team and 10,000 others. A build works for 90 days ([Apple](https://developer.apple.com/help/app-store-connect/test-a-beta-version/testflight-overview/)).
7. **Send it for review.**

**Extra rules for Mac apps** ([guideline 2.4.5](https://developer.apple.com/app-store/review/guidelines/)): the app runs on the current macOS, is complete in one bundle, does not download more code, does not start at login without asking, does not ask for administrator rights, has no licence keys, and updates only through the Store.

**Trader status in the EU.** You must say whether you are a trader, even if you do not share the app in the EU. If you are, the Store shows your address, phone number and email there ([Apple](https://developer.apple.com/help/app-store-connect/manage-compliance-information/manage-european-union-digital-services-act-trader-requirements/)). Decide this before you publish.

**Also have an iPhone app?** With **universal purchase**, people pay once for both. Use one record and the same bundle ID from the start. Two records cannot be joined later ([Apple](https://developer.apple.com/help/app-store-connect/create-an-app-record/add-platforms/)).

## Homebrew

[Homebrew](https://brew.sh/) installs Mac software from Terminal. An app is called a **cask**. ![](../assets/icons/book-open.svg)

- The official list only takes apps that open without a Gatekeeper warning. So sign and notarize first ([Homebrew](https://docs.brew.sh/Acceptable-Casks)).
- Your project must already be known. If you add your own app, that means 90 forks, 90 watchers or 225 stars on GitHub ([Homebrew](https://docs.brew.sh/Package-Acceptance-Policy)).
- You can make your own list, a **tap**, without these rules. People must then choose to trust it ([Homebrew](https://docs.brew.sh/Tap-Trust)).

## Updates

- **App Store:** upload a build with a higher number. Macs update by themselves.
- **Your own website:** put up a new file, or add [Sparkle](https://sparkle-project.org/), a free updater that many Mac apps use. Do not add it to an App Store app.
- **Keep old data working.** People can skip versions. See [Change the database later](04-task-list.md#change-the-database-later).

## Costs

| | Price |
|---|---|
| Building apps for yourself, Xcode, sharing without notarization | Free |
| Apple Developer Program: notarization, TestFlight and the Store | 99 USD a year, or your local price |
| Apple's part of each sale in the Store | 30%, or 15% in the [Small Business Program](https://developer.apple.com/app-store/small-business-program/), which you must join and which is for up to 1 million USD a year. Some countries, such as Japan and those in the EU, can have [other rates](https://developer.apple.com/programs/whats-included/) |
| Sales outside the Store | Nothing to Apple. Your payment service takes a part |

Some non-profits, schools and government bodies can ask for a [fee waiver](https://developer.apple.com/help/account/membership/fee-waivers/). Single persons cannot. To sell apps, you must also sign the Paid Apps Agreement and give tax and bank details.

## Dates to know

| Date | What happens |
|---|---|
| January 12, 2027 | Every Store app must have answered the new age questions about shared location and dating ([Apple](https://developer.apple.com/news/?id=yxkh08us)) |
| April 2027 | New SDK rule for iPhone, iPad, watch, TV and Vision Pro apps. [Apple's page](https://developer.apple.com/app-store/submitting/) does **not** name Mac apps |
| September 2027 | Homebrew stops working on Intel Macs ([Homebrew](https://brew.sh/2026/09/13/homebrew-7.0.0/)) |
| November 29, 2027 | GitHub removes its macOS 15 computers ([GitHub](https://github.com/actions/runner-images/issues/15456)) |
| macOS 28, no date yet | Intel-only apps stop opening on Apple silicon, except some older games ([Apple](https://support.apple.com/en-us/102527)) |

Check [Apple's list of coming requirements](https://developer.apple.com/news/upcoming-requirements/) before each release.

## Before you share

- [ ] The name `com.example` is gone
- [ ] The version and the build number are higher than last time
- [ ] The app was tested as a **release** build, on a second Mac, from a real download
- [ ] It works on the oldest macOS that `Info.plist` promises
- [ ] It opens with old data
- [ ] `codesign --verify --strict ./YourApp.app` says nothing, which means it is fine. Keep the `./`: without it, `codesign` reads a name that starts with a digit as the number of a running program
- [ ] There are no keys, passwords or private files inside the app
- [ ] People can read what you do with their data

---

Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
