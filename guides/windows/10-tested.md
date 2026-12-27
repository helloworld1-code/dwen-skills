Previous: [Errors and next steps](09-help.md) · [All pages](README.md)

# ![What was tested, and sources](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/10-tested.svg)

What ran on a real Windows system, what did not, and the official pages used.

**On this page:** [What was tested](#what-was-tested) · [Not tested](#not-tested) · [Official sources](#official-sources)

## What was tested

Tested on December 25, 2026, on GitHub's computers, with .NET SDK 10.0.405 and Windows App SDK 2.7.2. You can see [every run](https://github.com/helloworld1-code/dwen-skills/actions/workflows/windows-check.yml).

| What | Tip calculator | Task list |
|---|---|---|
| Built, with the quick tests, on Windows Server 2025 (Intel or AMD) | ![](../assets/icons/circle-check.svg) 11 tests passed | ![](../assets/icons/circle-check.svg) 5 tests passed |
| The same on Windows 11 for Arm | ![](../assets/icons/circle-check.svg) 11 tests passed | ![](../assets/icons/circle-check.svg) 5 tests passed |
| The release version, used in a real window, on both | ![](../assets/icons/circle-check.svg) Passed | ![](../assets/icons/circle-check.svg) Passed |
| Automatic accessibility rules, on both | ![](../assets/icons/circle-check.svg) No problems | ![](../assets/icons/circle-check.svg) No problems |
| Packages with known security problems | ![](../assets/icons/circle-check.svg) None found | ![](../assets/icons/circle-check.svg) None found |
| Started with `winapp run` | ![](../assets/icons/circle-check.svg) Started | ![](../assets/icons/circle-check.svg) Started |
| MSIX package made, installed, started and removed | Not tested | ![](../assets/icons/circle-check.svg) Passed, with a test certificate |
| Unsigned file for the Store, for Intel, AMD and Arm | Not tested | ![](../assets/icons/circle-check.svg) Made, not sent to the Store |

**What the window tests do:** they type a wrong bill and a right one, choose a tip, and check the message and the total. In the task list, they press the button with nothing typed, add one task with the button and one with the keyboard, tick one, close the app, open it again, check that both are still there, and delete them.

| Code on the pages | Result |
|---|---|
| `winapp new` and the empty app on [Set up your computer](01-setup.md) | ![](../assets/icons/circle-check.svg) Built and started |
| The practice code on [C# basics](02-csharp.md) | ![](../assets/icons/circle-check.svg) Ran, and printed exactly what the page shows |
| Everything on [WinUI ideas](05-winui.md) | ![](../assets/icons/circle-check.svg) Accepted by the compiler |
| The settings and internet examples on [Save and load data](06-data.md) | ![](../assets/icons/circle-check.svg) Saved and loaded, and got a real answer from GitHub. Error messages checked too |

**Two real crashes were found and fixed this way.** They are described in [Project 1](03-first-app.md#how-the-code-works) and in [Speed and size](07-quality.md#speed-and-size).

These checks run again each time the examples or these pages change.

## Not tested

- **Visual Studio.** Menu names and buttons come from Microsoft's pages
- **Windows 11 on an ordinary Intel or AMD PC.** Windows Server 2025 looks and works much like it, but it is not the same
- Windows 10, S mode, and Windows in a virtual machine on a Mac
- Installing the tools with `winget`. GitHub's computers already have .NET, and a GitHub action installed the winapp CLI
- Real use with Narrator, large text, contrast themes or a second screen
- Bought certificates, the SmartScreen warning, the Microsoft Store and winget publishing

If a step does not work for you, please open an issue with your Windows version, the answer of `dotnet --info` and the full error message.

## Official sources

Opened on December 25, 2026.

- **Learn:** [Windows apps](https://learn.microsoft.com/en-us/windows/apps/), [Your first WinUI app](https://learn.microsoft.com/en-us/windows/apps/get-started/start-here), [C#](https://learn.microsoft.com/en-us/dotnet/csharp/), [MVVM Toolkit](https://learn.microsoft.com/en-us/dotnet/communitytoolkit/mvvm/), [SQLite in WinUI](https://learn.microsoft.com/en-us/windows/apps/develop/data-access/sqlite-data-access), [Testing](https://learn.microsoft.com/en-us/windows/apps/develop/testing/)
- **Versions:** [.NET](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core), [Windows App SDK](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/release-channels), [Visual Studio 2026](https://learn.microsoft.com/en-us/visualstudio/releases/2026/release-notes), [winapp CLI](https://github.com/microsoft/WinAppCli/releases), [Windows 11](https://learn.microsoft.com/en-us/lifecycle/products/windows-11-home-and-pro)
- **Devices:** [Visual Studio system requirements](https://learn.microsoft.com/en-us/visualstudio/releases/2026/vs-system-requirements), [Visual Studio on Arm](https://learn.microsoft.com/en-us/visualstudio/install/visual-studio-on-arm-devices), [Windows 11 on Macs](https://support.microsoft.com/en-us/windows/experience/platform-variants/options-for-using-windows-11-with-mac-computers-with-apple-m1-m2-and-m3-chips), [Boot Camp](https://support.apple.com/en-us/102622)
- **Publishing:** [Choose a way](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/choose-distribution-path), [Signing](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/code-signing-options), [Store policies](https://learn.microsoft.com/en-us/windows/apps/publish/store-policies), [Make a submission](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/create-app-submission)
- **Logos and icons:** technology logos from [Devicon](https://devicon.dev/) ([MIT](../assets/icons/LICENSE-devicon.txt)) and [Simple Icons](https://simpleicons.org/) (CC0). Status icons, and some banner icons, from [Lucide](https://lucide.dev/) ([ISC](../assets/icons/LICENSE-lucide.txt)). Sizes and some colours were changed. The titles use the [Inter](https://rsms.me/inter/) typeface (SIL Open Font License). Logos are trademarks of their owners and are used only to name each technology.

This guide is an independent publication. It is not affiliated with, authorized, sponsored or approved by Microsoft Corporation.

---

Previous: [Errors and next steps](09-help.md) · [All pages](README.md)
