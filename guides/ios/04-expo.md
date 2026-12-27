Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [SwiftUI ideas you need](05-swiftui.md)

# ![Project 2: an app from any computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/04-expo.svg)

Run a task list on your iPhone from a Mac, Windows or Linux computer. No Xcode needed.

**On this page:** [How it works](#how-it-works) · [Start it](#start-it) · [Open it on your iPhone](#open-it-on-your-iphone) · [Check it](#check-it) · [What is in the project](#what-is-in-the-project) · [Start your own](#start-your-own) · [Limits](#limits) · [Practice](#practice)

## How it works

<img src="../assets/screens/ios-task-app.png" alt="Task list on an iPhone with one finished task, one open task and the text 1 left to do" width="280">

The picture comes from the iPhone simulator.

- **React Native** lets you write phone apps with React. It draws real iPhone controls, not a web page.
- **Expo** is a set of tools around React Native. It starts, tests and builds your app.
- **Expo Go** is a free iPhone app that opens your project while you work on it.

New to React? Read [React ideas you need](../web/05-react.md) in the web guide first. The ideas are the same. Only the building blocks change: `View` in place of `div`, and `Text` around all text.

| Part | Version used here |
|---|---|
| Expo SDK | 58 |
| React Native | 0.88 |
| React | 19.3 |
| TypeScript | 6.0 |
| Node.js | 26 |

Expo plans to release SDK 59 in early January 2027 ([Expo](https://expo.dev/changelog/sdk-59-beta)). See [Limits](#limits) for what that changes.

## Start it

![](../assets/icons/circle-check.svg) Install [Node.js](01-setup.md#install-the-tools) first. Skip step 1 if you already have this repository.

**On Windows**, if PowerShell says that running scripts is disabled, use Command Prompt. Or type `npm.cmd` and `npx.cmd` in place of `npm` and `npx`.

1. Download the repository:

```bash
git clone https://github.com/helloworld1-code/dwen-skills.git
```

2. Go to the project:

```bash
cd dwen-skills/guides/ios/examples/02-task-app
```

3. Install the packages. This can take several minutes:

```bash
npm install
```

You may see warnings about known problems in packages that were found after this page was written. **Do not run `npm audit fix --force`.** See [Errors and next steps](09-help.md#expo) for why.

## Open it on your iPhone

![](../assets/icons/book-open.svg) You need an iPhone with **Expo Go**, on the same Wi-Fi as your computer.

1. Sign in on your computer with the same Expo account you use in Expo Go. On a real iPhone, Expo Go only opens the project when both match ([Expo](https://docs.expo.dev/troubleshooting/expo-go-sign-in-required/)):

```bash
npx expo login
```

2. Start the project:

```bash
npm start
```

3. Scan the QR code with the iPhone's Camera app. The app opens in Expo Go.
4. Add a task, tick it, then close Expo Go and open it again. The task should still be there.
5. Change some text in `src/TaskScreen.tsx` and save. The iPhone updates by itself.

**Not connecting?** School and café Wi-Fi often blocks devices from seeing each other. Stop the project with **Control + C** and use a tunnel, which is slower:

```bash
npx expo start --tunnel
```

**Have a Mac with Xcode?** Press **i** in the terminal to open the app in the iPhone simulator instead. ![](../assets/icons/book-open.svg)

You can also build your own copy of the app and run it there, without Expo Go. You need Xcode 26.4 or newer, and **CocoaPods**, a tool that adds the native packages. To get it, install [Homebrew](https://brew.sh), then run `brew install cocoapods`. The first build is slow: ![](../assets/icons/book-open.svg)

```bash
npx expo run:ios
```

**About Expo's setup page:** on the day this was checked, one Expo page said that Expo Go on an iPhone needs a paid Apple membership. Other Expo pages say to install it from the App Store, and the App Store lists it for SDK 58. Try the free App Store version first.

## Check it

![](../assets/icons/circle-check.svg) These work on a computer with no iPhone and no Xcode.

| Command | What it checks |
|---|---|
| `npm run typecheck` | The types in the code |
| `npm test` | 12 automated tests for the rules, the database and the screen |
| `npx expo-doctor` | That the package versions fit together |
| `npm run bundle:ios` | That all the code can be packed for iPhone. It does not make an app you can install |

## What is in the project

| File | Job |
|---|---|
| [`App.tsx`](examples/02-task-app/App.tsx) | Opens the database, then shows the screen |
| [`src/TaskScreen.tsx`](examples/02-task-app/src/TaskScreen.tsx) | The screen |
| [`src/taskStore.ts`](examples/02-task-app/src/taskStore.ts) | Reads and saves tasks with SQL |
| [`src/taskRules.ts`](examples/02-task-app/src/taskRules.ts) | Checks a title and counts what is left |
| [`tests/`](examples/02-task-app/tests) | The automated tests |
| [`app.json`](examples/02-task-app/app.json) | The app's name, version and unique ID |

**The database is on the phone.** The app uses SQLite, a small database kept in one file. It works without the internet, and nothing is sent to a server.

**Typed text never becomes part of the SQL.** The question mark is a safe slot for the value:

```ts
await db.runAsync('INSERT INTO tasks (title) VALUES (?)', title);
```

Do not build SQL by joining text. Someone could type SQL into the box and change your data.

**After each change, the app reads the list again.** This keeps the screen and the database the same.

## Start your own

![](../assets/icons/book-open.svg) This makes a new project with several screens and TypeScript:

```bash
npx create-expo-app@latest my-app
```

For one empty screen, like this project, use the small starter:

```bash
npx create-expo-app@latest my-app --template blank-typescript
```

Add Expo packages with `npx expo install`, not `npm install`. It picks the version that fits your SDK:

```bash
npx expo install expo-sqlite
```

## Limits

- **Expo Go is for learning.** It cannot load packages that bring their own native code. For a real app, Expo recommends a **development build**, which is your own version of Expo Go ([Expo](https://docs.expo.dev/develop/development-builds/introduction/)).
- **Expo Go supports one SDK at a time.** When the App Store version moves to SDK 59, this SDK 58 project will not open in it until you [upgrade the project](https://docs.expo.dev/workflow/upgrading-expo-sdk-walkthrough/).
- **Your own build on a real iPhone** needs either a Mac with Xcode (free), or a cloud build and the paid Apple Developer Program.
- **Building on an Intel Mac** needs Xcode 26.4 or newer, so macOS 26. On older Intel Macs, use Expo Go and cloud builds.

## Practice

1. Change the button colour, then check that the white text is still easy to read.
2. Add a "Clear finished" button. Write the test first.
3. Add a due date. You will need a new database column, and a plan for people who already have the old table.

---

Previous: [Project 1: your first app](03-first-app.md) · [All pages](README.md) · Next: [SwiftUI ideas you need](05-swiftui.md)
