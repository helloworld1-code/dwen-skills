Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)

# ![Errors and next steps](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/09-help.svg)

Fixes for common errors, and what to learn next.

**On this page:** [Setting up](#setting-up) · [Building](#building) · [Starting the app](#starting-the-app) · [While the app runs](#while-the-app-runs) · [Ask for help](#ask-for-help) · [What to learn next](#what-to-learn-next)

**Read the first error, not the last.** One problem often causes ten others. In Visual Studio, look at the **Output** window too. It says more than the **Error List**.

## Setting up

| Problem | Try this |
|---|---|
| `winapp` or `dotnet` is not recognised | Close the terminal and open a new one |
| `winapp new` is not recognised | Your version is too old. Run `winget upgrade Microsoft.WinAppCli` |
| Visual Studio has no WinUI template | Open **Visual Studio Installer**, choose **Modify**, tick **WinUI application development**, then restart |
| The app cannot be deployed, or Windows asks for a developer licence | [Turn on Developer Mode](01-setup.md#turn-on-developer-mode) |

## Building

| Problem | Try this |
|---|---|
| `NETSDK1045`: the SDK does not support this .NET | Your SDK is too old. Look at `dotnet --list-sdks` and install .NET 10 |
| "A compatible .NET SDK was not found" | The examples ask for .NET 10 in `global.json`. Look at `dotnet --list-sdks` and install the .NET 10 SDK |
| `NETSDK1136`: the target platform must be set to Windows | A project that uses Windows parts needs `net10.0-windows10.0.26100.0`, not `net10.0` |
| `NETSDK1004`: assets file not found | Run `dotnet restore` |
| `NU1903` or `NU1904` | A package has a serious security problem. Update it |
| Errors about `InitializeComponent` or an `x:Name` | Fix the first XAML error, then build again. Check that `x:Class` matches the class name |
| It still fails after you fixed it | Close Visual Studio, delete the folders `bin` and `obj`, and build again |

## Starting the app

| Problem | Try this |
|---|---|
| "Unable to load DLL 'Microsoft.ui.xaml.dll'" | In Visual Studio, start the profile with **(Package)**. In a plain folder, publish with `WindowsAppSDKSelfContained=true` |
| Visual Studio says that the project must be deployed first | Choose **Build**, **Deploy** |
| It works in Debug and closes at once in Release ![](../assets/icons/circle-check.svg) | Trimming may have removed something. Set `PublishTrimmed` to `false` in the `.csproj` file and try again |
| It works for you, but not on another PC | Make the folder [self-contained](08-publish.md#a-folder-in-a-zip-file), and copy all of it |
| The package cannot be installed because the certificate is not trusted | It is signed with a test certificate. See [An installer package](08-publish.md#an-installer-package) |
| `0x80073CFB` | Another copy with the same name and version is already installed. Remove it first, with `winapp unregister` for a copy started with `winapp run`, or raise the version in `Package.appxmanifest` |
| `0x80073CF3` | A part that the package needs is missing, or another version is installed. Remove the old one first |

## While the app runs

| Problem | Try this |
|---|---|
| The app closes without a message | Look in [Event Viewer](07-quality.md#find-a-bug) |
| A value changes, but the window does not | Write `Mode=OneWay`. `x:Bind` reads only once by default |
| The list does not show new lines | Use `ObservableCollection`, not `List` |
| `0x8001010E`, "marshalled for a different thread" | You touched the window from another thread. Use `DispatcherQueue.TryEnqueue` |
| The window freezes | Move the slow work into [`Task.Run`](05-winui.md#slow-work) |
| A `ContentDialog` does not open | Set `XamlRoot = this.XamlRoot` before `ShowAsync` |
| `NullReferenceException` from `CreatePeerForElement` ![](../assets/icons/circle-check.svg) | The control is hidden, so it has nothing for screen readers yet. For messages, use an `InfoBar` |
| The database cannot be opened | Create its folder first, and use a full path |

## Ask for help

Before you ask, collect these:

- What you did, what you expected, and what happened
- The **first** error message, copied as text
- Your Windows version. Press **Windows + R** and type `winver`
- The answer of `dotnet --info`, and the version of Visual Studio from **Help**, **About**

Remove passwords, keys, your user name and private file names before you post.

Good places: [Microsoft Q&A](https://learn.microsoft.com/en-us/answers/), [Stack Overflow](https://stackoverflow.com/questions/tagged/winui-3), and the [WinUI project](https://github.com/microsoft/microsoft-ui-xaml/issues) when you think it is a bug in WinUI.

## What to learn next

1. Finish the practice tasks in [Project 1](03-first-app.md#practice) and [Project 2](04-task-list.md#practice).
2. Open the [WinUI Gallery](https://apps.microsoft.com/detail/9P3JFPWWDZRC) and add one new control to your app.
3. Build one small app that you would use yourself. One window is enough.
4. Give it to one friend, and watch without helping.
5. Then try one Windows feature: [notifications](https://learn.microsoft.com/en-us/windows/apps/develop/notifications/app-notifications/), or [opening a file type](https://learn.microsoft.com/en-us/windows/apps/develop/launch/handle-file-activation) with your app.

**Using an AI tool to write code?** Ask it for small changes, read each one, and run the tests. AI tools often mix up WPF, UWP and WinUI 3, so check the code against [Old code you will find](05-winui.md#old-code-you-will-find).

---

Previous: [Share and publish your app](08-publish.md) · [All pages](README.md) · Next: [What was tested, and sources](10-tested.md)
