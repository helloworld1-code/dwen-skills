Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Put it on Google Play](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/08-publish.svg)

What it costs, the steps, and the rules that catch people out.

**On this page:** [Plan for the 12 testers](#plan-for-the-12-testers) · [Your account](#your-account) · [Coming deadlines](#coming-deadlines) · [Before you upload](#before-you-upload) · [Make the upload file](#make-the-upload-file) · [Test tracks](#test-tracks) · [Release it](#release-it) · [Share it without Google Play](#share-it-without-google-play) · [After it is live](#after-it-is-live)

![](../assets/icons/book-open.svg) **Nothing on this page was run, except building the upload file.** It comes from Google's official pages, opened on December 25, 2026. Rules and prices change, so check the linked page before you pay or upload.

## Plan for the 12 testers

This is the rule that surprises most new developers.

If you made a **personal** account after November 13, 2023, you cannot publish straight away. First you need a **closed test** with at least **12 people** who stay in it for **14 days in a row**. Then you apply, answer questions about the test, and wait for an answer. Google says that usually takes seven days or less ([Google](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en)).

- Someone who leaves and comes back starts again at day one, so invite more than 12.
- Ask friends, classmates or colleagues before your app is finished.
- Count on at least three weeks between your first upload and a public app.

## Your account

| | Personal account | Organisation account |
|---|---|---|
| Price | 25 USD, once | 25 USD, once |
| Who you prove you are | Your legal name and address, and an ID | A D-U-N-S number (free), documents and a website |
| 12-tester rule | Yes, for new accounts | The rule only names personal accounts |
| Needs a real phone | Yes, for new accounts | |

Sources: [signing up](https://support.google.com/googleplay/android-developer/answer/6112435?hl=en) and [what Google checks](https://support.google.com/googleplay/android-developer/answer/10841920?hl=en).

**Good to know before you pay:**

- **You must be 18 or older.** Prepaid cards are not accepted.
- **You need a real phone**, even if you built everything in the emulator. New personal accounts must confirm one with the Play Console app. It must run Android 10 or newer and must not be rooted ([Google](https://support.google.com/googleplay/android-developer/answer/14316361?hl=en)).
- **Some details become public.** Your developer email is shown on Google Play. Your legal name and address can be shown too.
- **Some apps need an organisation account**, such as finance and health apps ([Google](https://support.google.com/googleplay/android-developer/answer/13634885?hl=en)).
- **Google keeps a share of digital sales.** In the EEA, the UK, the US, Australia and Japan it is 10% on your first million dollars a year, plus 5% if you use Google's billing. Most other places still have the older 15% rate, which you must sign up for. The new one arrives there by September 30, 2027 ([rates](https://support.google.com/googleplay/android-developer/answer/112622?hl=en), [dates](https://support.google.com/googleplay/android-developer/answer/16954621?hl=en)). Free apps pay nothing.

You do not need to pay to learn. Join when your app is ready for other people.

## Coming deadlines

| When | What | Source |
|---|---|---|
| Now | New apps and updates must have `targetSdk` 36 or higher. The examples use 37 | [Google](https://developer.android.com/google/play/requirements/target-sdk) |
| February 1, 2027 | Updates must support 16 KB memory pages. This only affects apps with C or C++ code, also inside a library | [Google](https://developer.android.com/guide/practices/page-sizes) |
| February 15, 2027 | Limits on memory use, and shrinking rules for apps with more than 10 MB of code | [Google](https://support.google.com/googleplay/android-developer/answer/19029379?hl=en) |
| April 2027 | Apps must work well on foldable phones, and need 3 foldable screenshots as well as 2 from a phone | [Google](https://developer.android.com/blog/posts/google-play-adaptive-quality-standards) |
| August 2027 | New apps and updates must have `targetSdk` 37 | [Google](https://developer.android.com/blog/posts/google-play-adaptive-quality-standards) |
| 2027, no month given | Developer verification reaches the whole world. See [below](#share-it-without-google-play) | [Google](https://developer.android.com/developer-verification/guides) |

## Before you upload

- [ ] An **application ID** you will keep, such as `com.yourname.tips`. Change `applicationId` in `app/build.gradle.kts`, because the projects here use `com.example`, which Google Play does not allow. It cannot change after the first upload
- [ ] A higher `versionCode` for each upload
- [ ] An **icon**, screenshots, and a short and a long description
- [ ] A **privacy policy** on a public web page, and a link to it inside the app. You need one even if you collect nothing ([Google](https://support.google.com/googleplay/android-developer/answer/9859455?hl=en))
- [ ] The **Data safety** form, including what your libraries collect
- [ ] The **content rating** questions and the **target audience**. Apps for children have extra rules
- [ ] If people can make an account: a way to delete it inside the app, and also on a web page ([Google](https://support.google.com/googleplay/android-developer/answer/13327111?hl=en))
- [ ] A test account for the reviewer, if your app has a login

A small website for the privacy policy can be free. See [Put it online](../web/08-publish.md) in the web guide.

## Make the upload file

Google Play wants an **Android App Bundle**, a file that ends in `.aab`. Google makes the right download for each phone from it.

1. In Android Studio, choose **Build**, **Generate Signed Bundle / APK**, then **Android App Bundle**.
2. The first time, choose **Create new** to make an **upload key**. Google says that it should be valid for at least 25 years.
3. Save the key file **outside** your project, with a strong password. Keep a second copy somewhere safe.
4. Choose **release**, then **Create**.

Source: [Sign your app](https://developer.android.com/studio/publish/app-signing).

**There are two keys.** You sign with the upload key. Google holds the **app signing key** and signs what people download. If you lose the upload key, you can [ask for a new one](https://support.google.com/googleplay/android-developer/answer/9842756?hl=en).

**Never put the key file or its password in Git.** In the terminal, `./gradlew bundleRelease` also makes a bundle ![](../assets/icons/circle-check.svg). It is not signed until you add signing settings, so Google Play will not take it yet.

## Test tracks

| Track | Who | Good for |
|---|---|---|
| Internal | Up to 100 people that you list by email | Your own first check. Ready within minutes |
| Closed | Lists of people you choose | The 12-tester rule |
| Open | Anyone with the link | A public beta. Locked until your account may publish |
| Production | Everyone | The real release |

Internal testing does **not** count for the 12-tester rule. Source: [Set up tests](https://support.google.com/googleplay/android-developer/answer/9845334?hl=en).

## Release it

1. In [Play Console](https://play.google.com/console), choose **Create app**.
2. Finish every task on the **Dashboard**.
3. Upload the bundle to **Internal testing** and install it from Google Play. This is the first time you see exactly what other people will get.
4. Start the **closed test** and invite your testers. Anyone who joined the internal test must leave it first, or they cannot join this one.
5. After 14 days, choose **Apply for production** on the Dashboard.
6. Create the production release and send it for review.

Before you send a first version, open the **pre-launch report**, if there is one, and fix the crashes in it.

## Share it without Google Play

Android lets people install an app from a website, an email or another store. They must allow that source first ([Google](https://developer.android.com/distribute/marketing-tools/alternative-distribution)).

**This is changing.** Google now asks developers to **verify** who they are, also outside Google Play:

- It began on September 30, 2026 in Brazil, Indonesia, Singapore and Thailand, for apps from the stores that take part. Installing a file directly is not affected yet.
- In 2027 it covers all apps in every country, on phones with Google's certification. People can still allow an app from an unverified developer, but it takes several steps and a one-day wait.
- **Students and hobbyists** can get a free account for up to 50 devices, with no government ID.
- **Running your own app from your computer is not affected.**
- If you publish on Google Play, you verify there. There is nothing extra to pay.

Sources: [overview](https://developer.android.com/developer-verification/guides), [questions](https://developer.android.com/developer-verification/guides/faq) and the [free account](https://developer.android.com/developer-verification/guides/limited-distribution).

## After it is live

- Watch **Android vitals** in Play Console for crashes and freezes. Fix those first.
- Release an update to a few percent of people first, then to everyone.
- Raise `targetSdk` once a year. If you fall behind, new people with newer phones cannot find your app.
- Answer reviews politely. Many people change their rating after a fix.

---

Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
