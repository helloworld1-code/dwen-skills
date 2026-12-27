Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Put it on the App Store](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/08-publish.svg)

What it costs, the steps, and the rules that catch people out.

**On this page:** [Which account?](#which-account) · [Coming deadlines](#coming-deadlines) · [Before you upload](#before-you-upload) · [Build with Xcode](#build-with-xcode) · [Build without a new Mac](#build-without-a-new-mac) · [TestFlight](#testflight) · [App Review](#app-review) · [After it is live](#after-it-is-live)

![](../assets/icons/book-open.svg) **Nothing on this page was run.** It comes from Apple's and Expo's official pages, opened on December 24, 2026. Rules and prices change, so check the linked page before you pay or upload.

## Which account?

| | Free Apple Account | Apple Developer Program |
|---|---|---|
| Price | Free | 99 USD a year, or the local price |
| Test on your own iPhone | Yes, for 7 days at a time | Yes |
| TestFlight and App Store | No | Yes |
| Push notifications, iCloud, in-app purchase | No | Yes |

Sources: [account types](https://developer.apple.com/help/account/basics/about-your-developer-account) and [enrolling](https://developer.apple.com/programs/enroll/).

**Good to know before you pay:**

- **Your legal name is public.** If you join as an individual, the App Store shows your personal legal name as the seller. An organisation shows its legal name, and needs a D-U-N-S Number, a website and proof that you can sign for it.
- **There is no student version.** Apple can waive the fee for some non-profits, schools and government bodies, but not for individuals ([Apple](https://developer.apple.com/help/account/membership/fee-waivers/)).
- **You must be an adult where you live** to join.
- **Apple keeps a share of digital sales:** usually 30%, or 15% if you join the Small Business Program. Some regions have other rules ([Apple](https://developer.apple.com/app-store/small-business-program/)).

You do not need to pay to learn. Join when your app is ready for other people.

## Coming deadlines

| When | What | Source |
|---|---|---|
| Now | Uploads need Xcode 26 or newer and the iOS 26 SDK | [Apple](https://developer.apple.com/news/upcoming-requirements/) |
| January 12, 2027 | New questions in the age rating form must be answered for every app | [Apple](https://developer.apple.com/news/?id=yxkh08us) |
| April 2027 | Uploads need the iOS 27 SDK and must support iOS 15 or newer as the minimum. Apple gives no exact day | [Apple](https://developer.apple.com/app-store/submitting/) |
| April 2027 | iPhone Duo screenshots are needed for apps built with the iOS 27.1 SDK or newer | [Apple](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/) |

**On an Intel Mac**, the April rule means you can no longer build an upload on your own computer.

## Before you upload

- [ ] A **bundle identifier** you will keep. It cannot change after the first upload
- [ ] An app name of 2 to 30 characters
- [ ] An **icon**, 1024 by 1024 pixels
- [ ] At least one **screenshot** for each required size, with no see-through parts
- [ ] A **privacy policy** on a web page, and a link to it inside the app
- [ ] Answers to the **App Privacy** questions, including what your packages collect
- [ ] Answers to the **age rating** questions
- [ ] A support web address that works
- [ ] A **trader** answer for the European Union. If you are a trader, your address, phone number and email are shown to people there ([Apple](https://developer.apple.com/help/app-store-connect/manage-compliance-information/manage-european-union-digital-services-act-trader-requirements/))

A small website for the privacy policy and support page can be free. See [Put it online](../web/08-publish.md) in the web guide.

## Build with Xcode

For a Mac with Apple silicon, or an Intel Mac on macOS 15.6 or newer until April 2027.

1. In [App Store Connect](https://appstoreconnect.apple.com/), create the app: **Apps**, the plus button, **New App**. Use the same bundle identifier as your project.
2. In Xcode, choose your team under **Signing & Capabilities** and set the version and build number. Each upload needs a new build number.
3. Choose **Any iOS Device** at the top of the window, not a simulator.
4. Choose **Product**, **Archive**.
5. In the window that opens, choose **Distribute App** and follow the steps.
6. Wait for App Store Connect to finish processing the build.

Source: [Distributing your app](https://developer.apple.com/documentation/xcode/distributing-your-app-for-beta-testing-and-releases).

## Build without a new Mac

For Windows, Linux and older Macs. The app is built on a Mac in the cloud. You still need the paid Apple program to put it on an iPhone or in the App Store.

**Expo projects: Expo Build** (also called EAS Build). It works from Mac, Windows and Linux. On the day this was checked, its default for SDK 58 used Xcode 27.1, which should also meet the April 2027 rule ([Expo](https://docs.expo.dev/build-reference/infrastructure/)).

1. Change `bundleIdentifier` in `app.json` to your own.
2. Sign in, then set up the project. The second command asks which platform you want (choose iOS), and may ask to create a project in your Expo account. It adds a file named `eas.json`, and a project ID in `app.json`:

```bash
npx eas-cli@latest login
```

```bash
npx eas-cli@latest build:configure
```

3. Build and send it to App Store Connect. Expo can create the signing files for you:

```bash
npx eas-cli@latest build --platform ios --auto-submit
```

The free plan has up to 15 iPhone builds a month. When you reach the limit, builds stop until the next month, and you are not charged. The wait can be more than 90 minutes at busy times ([prices](https://expo.dev/pricing)).

**Swift projects: GitHub Actions.** GitHub has Macs that run your build. Standard Macs are free for public repositories, and one version includes Xcode 27 ([GitHub](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)). You must set up signing yourself, which is harder. Never put signing files or passwords in the repository. Use GitHub's encrypted secrets.

**Xcode Cloud** is Apple's own service, with 25 hours a month in the paid program. You need Xcode on a Mac to set it up the first time ([Apple](https://developer.apple.com/documentation/xcode/configuring-your-first-xcode-cloud-workflow)).

## TestFlight

TestFlight lets other people try your app before it is public.

| | Internal testers | External testers |
|---|---|---|
| Who | People on your App Store Connect team | Anyone with an email invite or a link |
| How many | Up to 100 | Up to 10,000 |
| Review by Apple first | No | Yes, for the first build |

Each build stops working after 90 days ([Apple](https://developer.apple.com/help/app-store-connect/test-a-beta-version/testflight-overview/)).

## App Review

**Uploading does not start the review.** In App Store Connect, open your app's version, fill in the details and choose the build. Then select **Add for Review** and **Submit for Review** ([Apple](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/submit-an-app/)). You also need this after Expo's `--auto-submit`.

Apple then checks your app. It says that at least half of submissions are reviewed within 24 hours, and 90% within 48 hours ([Apple](https://developer.apple.com/distribute/app-review/)).

Common reasons for a "no", from the [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/):

| Rule | What it means | What to do |
|---|---|---|
| 2.1 | The app crashes, has empty parts, or the reviewer cannot sign in | Test on a real iPhone. Give a test account in the review notes |
| 4.2 | It is only a website in an app, or does too little | Add something useful that works like an app |
| 5.1.1 | The privacy policy is missing, or people cannot delete their account | Link the policy in the app. Let people delete their account inside the app |
| 4.8 | It offers a login such as Google, but no private choice | Add a login that hides the email, such as Sign in with Apple |
| 3.1.1 | Digital items are sold in a way Apple does not allow | Use in-app purchase. Rules differ by country |

If Apple says no, read the message, fix that point, and reply politely in App Store Connect. You can explain or appeal.

## After it is live

- Watch crash reports and reviews. Fix crashes first.
- Release an update in stages when you can, so a bad version reaches fewer people.
- Keep the project building with new Xcode versions, even when nothing else changes.
- If you stop paying for the program, people can no longer download your app. It keeps working for people who already have it, and you can renew to bring it back ([Apple](https://developer.apple.com/support/renewal/)).

---

Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
