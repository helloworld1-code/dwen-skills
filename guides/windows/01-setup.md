[All pages](README.md) · Next: [C# basics](02-csharp.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/01-setup.svg)

Check what your computer can do, then download only what you need.

**On this page:** [Pick your device](#pick-your-device) · [What to download](#what-to-download) · [Choose your tools](#choose-your-tools) · [Turn on Developer Mode](#turn-on-developer-mode) · [Way 1: command line](#way-1-command-line) · [Way 2: Visual Studio](#way-2-visual-studio) · [Which versions?](#which-versions)

## Pick your device

**Not sure what you have?** On Windows, open **Settings**, **System**, **About**. **System type** says x64 for Intel and AMD, or ARM. On a Mac, open the Apple menu, then **About This Mac**. It says **Chip** on Apple silicon, or **Processor** on Intel.

Open yours:

<details>
<summary><strong>Windows 11 PC with Intel or AMD</strong></summary>

**You can do everything in this guide.** Both example apps were built and used with commands on Windows Server 2025, which works much like Windows 11 ![](../assets/icons/circle-check.svg). An ordinary Windows 11 PC [was not tested](10-tested.md#not-tested).

Visual Studio 2026 [asks for](https://learn.microsoft.com/en-us/visualstudio/releases/2026/vs-system-requirements):

| | Minimum | Better |
|---|---|---|
| Memory | 4 GB | 16 GB |
| Processor | 64-bit | Four cores or more |
| Free storage | 20 to 50 GB for a typical install | On an SSD |
| Screen | 1366 x 768 | 1920 x 1080 |

You also need administrator rights to install it. **With 4 or 8 GB of memory**, start with the [command line](#way-1-command-line) and a light editor. It needs far less.

</details>

<details>
<summary><strong>Windows 11 PC with an Arm chip (Snapdragon)</strong></summary>

**You can do everything in this guide.** Both example apps were also built and used on Windows 11 for Arm ![](../assets/icons/circle-check.svg).

- The Visual Studio installer picks the Arm version by itself. Older advice that it only runs slowly on Arm is out of date.
- Some parts of Visual Studio are missing on Arm, such as Python and data science tools. You do not need them here.
- **Your users:** Windows 11 on Arm can run apps made for Intel and AMD, but a real Arm build is faster and uses less battery. You can make both on either kind of PC.

Source: [Visual Studio on Arm](https://learn.microsoft.com/en-us/visualstudio/install/visual-studio-on-arm-devices).

</details>

<details>
<summary><strong>Windows 10 PC</strong></summary>

**Possible, but move to Windows 11 if your PC allows it.** This was not tested.

- **Support ended on October 14, 2025.** People at home can get security updates until October 12, 2027, if they [enrol](https://www.microsoft.com/en-us/windows/extended-security-updates).
- **Visual Studio 2026 does not list Windows 10.** Use the [command line](#way-1-command-line).
- **Your apps can still run on Windows 10.** The examples are set to work from version 1809. That is a promise in the project file, and it was not tried on Windows 10.

</details>

<details>
<summary><strong>Windows in S mode</strong></summary>

S mode only runs apps from the Microsoft Store, so the tools do not work. You can leave it for free in **Settings**, **System**, **Activation**. You [cannot go back](https://support.microsoft.com/en-us/windows/experience/platform-variants/windows-10-and-windows-11-in-s-mode-faq).

</details>

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**You can learn C# right away. For Windows apps, you need Windows in a virtual machine.** This was not tested.

- **C# on macOS:** install the [.NET SDK](https://dotnet.microsoft.com/download) for macOS, choose **Arm64**, and do [C# basics](02-csharp.md).
- **Windows on your Mac:** Microsoft [names Parallels Desktop](https://support.microsoft.com/en-us/windows/experience/platform-variants/options-for-using-windows-11-with-mac-computers-with-apple-m1-m2-and-m3-chips) 18, 19 and 20 for M1, M2 and M3. Parallels costs money, and Windows 11 Pro needs its own licence. I found no such page for newer chips.
- **Memory:** the Mac and Windows share it. Plan for a Mac with 16 GB or more.
- **Limits:** no WSL and no Windows Sandbox inside it. Some games and hardware do not work.
- **Visual Studio for Mac** ended in August 2024. Do not start with it.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**You can learn C# right away. It is a weak base for Windows apps.** This was not tested.

- **C# on macOS:** install the [.NET SDK](https://dotnet.microsoft.com/download) and choose **x64**. .NET 10 [lists macOS 14 and newer](https://learn.microsoft.com/en-us/dotnet/core/install/macos). A MacBook Pro from 2017 stops at macOS 13, so use [Codespaces](https://github.com/codespaces) in the browser there.
- **Boot Camp** [installs Windows 10](https://support.apple.com/en-us/102622), not Windows 11. Windows 10 is past its support date, and Visual Studio 2026 does not list it.
- **Better:** borrow a Windows 11 PC for the projects, or write the code on your Mac and let [GitHub build and test it](07-quality.md#let-github-test-it). That is how this guide's apps were made. You see the app only in pictures, so it is slow for learning.

</details>

<details>
<summary><strong>Linux PC, Chromebook, or a computer that is too weak</strong></summary>

- **Linux:** the [.NET SDK](https://learn.microsoft.com/en-us/dotnet/core/install/linux) runs on the well-known systems. You can learn C# and test the rules of an app, but a WinUI app only runs on Windows.
- **Browser only:** [GitHub Codespaces](https://github.com/codespaces) gives you a small Linux computer in the browser, free for 120 core hours a month. That is about 60 hours on the smallest one. Good for C#, not for Windows apps.
- **Microsoft Dev Box** is closing down. Do not start with it, although older pages still suggest it ([Microsoft](https://learn.microsoft.com/en-us/azure/dev-box/dev-box-retirement-guide)).

</details>

## What to download

| Tool | What it is for | How you get it | Cost |
|---|---|---|---|
| .NET 10 SDK | Builds and runs C# code | [Way 1](#way-1-command-line), or inside Visual Studio | Free |
| winapp CLI 0.9 | Makes, starts and packs Windows apps from the terminal. Public preview, so details can change | [Way 1](#way-1-command-line) | Free |
| [Visual Studio Community 2026](https://visualstudio.microsoft.com/vs/community/) | One big program to write, run and debug apps | [Way 2](#way-2-visual-studio) | Free for learning, for one person and for open source. Limits for companies |
| ![](../assets/icons/logos/vscode.svg) [Visual Studio Code](https://code.visualstudio.com/) | A lighter editor, for Way 1 | Its own download | Free |
| ![](../assets/icons/logos/git.svg) [Git](https://git-scm.com/) | Keeps the history of your code | Its own download | Free |
| Windows App SDK 2.7, with **WinUI 3** | The windows, buttons and lists | Comes with each project | Free |
| [Microsoft Store account](08-publish.md#your-store-account) | Publishing | Only when you publish | Free |

**Visual Studio and Visual Studio Code are two different programs.** The first is large and does everything. The second is a small editor that you add parts to.

**Languages you will use:** **C#** for what the app does, and **XAML** for what the window looks like. XAML looks a little like HTML. You do not need C++.

## Choose your tools

Microsoft's [first app page](https://learn.microsoft.com/en-us/windows/apps/get-started/start-here) offers both ways as equals.

| | Way 1: command line | Way 2: Visual Studio |
|---|---|---|
| Download | Small | Large, 20 GB or more |
| Weak computer | Better | Slow |
| Finding bugs | Basic | Best |
| Change the window while the app runs | No | Yes, with Hot Reload |
| Tested in this guide | ![](../assets/icons/circle-check.svg) | ![](../assets/icons/book-open.svg) |

With 16 GB of memory, choose Visual Studio. You can also have both.

## Turn on Developer Mode

![](../assets/icons/book-open.svg) Windows must allow apps that you made yourself.

1. Press **Windows + R**, type `ms-settings:developers` and press **Enter**.
2. Turn on **Developer Mode** and confirm.

On Windows 11 25H2 and newer, you also find it under **Settings**, **System**, **Advanced**. A school or work PC may block it. It makes it easier to install apps from outside the Store, so turn it off again when you stop making apps ([Microsoft](https://learn.microsoft.com/en-us/windows/advanced-settings/developer-mode)).

## Way 1: command line

1. Open **Terminal** from the Start menu. On Windows 10, open **Windows PowerShell** if you do not have Terminal.
2. Install the two tools ![](../assets/icons/book-open.svg):

```powershell
winget install --id Microsoft.DotNet.SDK.10 --exact --source winget
```

```powershell
winget install --id Microsoft.WinAppCli --exact --source winget
```

3. Close the terminal and open a new one, so it finds them. Check both. The first should start with `10.0`, the second should be `0.6` or higher:

```powershell
dotnet --version
```

```powershell
winapp --version
```

4. Make an empty app and start it ![](../assets/icons/circle-check.svg):

```powershell
winapp new --name MyWinUIApp --template winui --use-defaults
```

```powershell
cd MyWinUIApp
```

```powershell
winapp run
```

An empty window means that your setup works. Close it.

**Good to know:**

- The winapp CLI sends anonymous usage data to Microsoft. To stop that, set `WINAPP_CLI_TELEMETRY_OPTOUT` to `1` ([Microsoft](https://aka.ms/winappcli-telemetry-optout)).
- The new project has a file named `AGENTS.md`. It holds instructions for AI coding tools. You can delete it.
- For Visual Studio Code, Microsoft has a [WinApp extension](https://learn.microsoft.com/en-us/windows/apps/develop/ai-assisted/vs-code-tools), also a preview. For help while you type C#, add **C# Dev Kit**. It asks you to sign in, and it is free for learning and small teams.

## Way 2: Visual Studio

![](../assets/icons/book-open.svg)

1. Download [Visual Studio Community 2026](https://visualstudio.microsoft.com/vs/community/) and run the installer.
2. Tick **WinUI application development**. That is the only part you need here.
3. Press **Install** and wait. It is a large download.
4. Open Visual Studio and choose **Create a new project**. Search for `WinUI` and choose **WinUI Blank App (Packaged)** for **C#**.
5. Press **F5**. An empty window means that your setup works.

**One command can do steps 1 to 3** and turn on Developer Mode. It is Microsoft's own setup file, and you can [read it first](https://raw.githubusercontent.com/microsoft/winget-dsc/refs/heads/main/samples/Configuration%20files/Learn%20tutorials/WinUI/winui-config.winget):

```powershell
winget configure -f https://aka.ms/winui-config
```

**Older tutorials** tell you to tick ".NET desktop development" and then "Windows App SDK C# Templates". That was for Visual Studio 2022.

## Which versions?

| | Use | Do not start with |
|---|---|---|
| .NET | **10**. Supported until November 2028. Version 11 is supported just as long, but the examples in this guide need the .NET 10 SDK. You can have both | 8 and 9. Support ended on November 10, 2026 |
| Windows App SDK | **2.7** | 1.x. Out of support since September 2026 |
| Visual Studio | **2026** | 2022. Its main support ends on January 12, 2027 |

Sources: [.NET](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core), [Windows App SDK](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/release-channels), [Visual Studio 2022](https://learn.microsoft.com/en-us/lifecycle/products/visual-studio-2022).

Many tutorials still show the older ones. If a project says `net8.0` or `Microsoft.WindowsAppSDK` version `1.`, it needs an update.

---

[All pages](README.md) · Next: [C# basics](02-csharp.md)
