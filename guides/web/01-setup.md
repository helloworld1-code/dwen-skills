[All pages](README.md) · Next: [Web basics](02-basics.md)

# ![Set up your computer](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/01-setup.svg)

Check your device, download the tools, and make sure they work.

**On this page:** [What you need](#what-you-need) · [What to download](#what-to-download) · [Install the tools](#install-the-tools)

## What you need

| Item | Minimum | Notes |
|---|---|---|
| Computer | Windows, macOS or Linux | An older laptop is fine for both projects |
| Operating system | One that still gets security updates | The exact versions depend on your computer. See [Pick your device](#pick-your-device) |
| Memory | 1 GB for VS Code itself | That is VS Code's own figure. A browser and dev tools need more, so 8 GB is a comfortable amount (my suggestion, not an official figure) |
| Storage | A few GB free | VS Code takes under 500 MB. Each project also downloads its own packages |
| Browser | Chrome, Edge, Firefox or Safari | Test in more than one before you publish |
| Internet | Needed to install packages | The projects run offline after that |

<a id="pick-your-device"></a>

### Pick your device

Both projects were run on an Intel Mac, and the task app was also run on Linux. The other rows come from the tools' official support pages and were not run. What changes between devices is which versions you can install and which optional tools work. Open yours:

| Your device | Should run both projects | Docker Desktop (optional) | Main limit |
|---|---|---|---|
| ![](../assets/icons/logos/apple.svg) Mac with Apple silicon | Yes | Yes | Few, if macOS is current |
| ![](../assets/icons/logos/apple.svg) Mac with Intel | Yes, on macOS 13.5 or newer | Yes, on macOS 15 or newer | New tools are dropping Intel Macs |
| ![](../assets/icons/logos/windows.svg) Windows PC, Intel or AMD | Yes | Yes, with 8 GB of memory | Some commands differ from macOS and Linux |
| ![](../assets/icons/logos/windows.svg) Windows PC, Arm | Yes | Early access only | Some tools have no Arm version yet |
| ![](../assets/icons/logos/linux.svg) Linux PC | Yes | Yes | You look after more of the setup yourself |
| Chromebook | Yes, with Linux turned on | Not covered here | School and work devices may block Linux |
| Tablet or phone | Only through a cloud computer | No | Needs internet and has a monthly free limit |

**Not sure which one you have?**

- **Mac:** open the Apple menu, then **About This Mac**. It says **Chip** (for example Apple M2) on Apple silicon, or **Processor** (for example Intel Core i5) on Intel. The model year and macOS version are there too.
- **Windows:** open **Settings**, **System**, **About**, and read **System type**. It says x64-based or ARM-based.
- **Linux:** run `uname -m`. `x86_64` means Intel or AMD, and `aarch64` means Arm.

<details>
<summary><strong>Mac with Apple silicon (M1 or newer)</strong></summary>

**You can use everything in this guide.** Every Mac with Apple silicon can run macOS 27, the current version ([Apple](https://www.apple.com/os/macos/)).

- **Download:** the **Apple silicon** or **arm64** version when a page offers a choice. For Node.js, the normal macOS installer works.
- **Avoid Intel versions of tools.** They need Rosetta, which Apple is ending for almost all apps starting with macOS 28 ([Apple](https://support.apple.com/en-us/102527)).
- **Watch for:** servers often use Intel or AMD chips. If you build a Docker image for one, you may need to add `--platform linux/amd64`.

</details>

<details>
<summary><strong>Mac with Intel (2020 or older)</strong></summary>

**Both projects run well, but the time left is short.** macOS 26 is the last version for any Intel Mac. The newest macOS your Mac can officially use depends on its year, and that decides which tools you get:

| Intel Mac | Newest official macOS | What it means |
|---|---|---|
| MacBook Pro 16-inch (2019), MacBook Pro 13-inch with four ports (2020), iMac 27-inch (2020), Mac Pro (2019) | 26 | All tools here work |
| MacBook Pro 2018 to 2020 (other models), MacBook Air 2020, iMac 2019, iMac Pro 2017, Mac mini 2018 | 15 | All tools here work today |
| MacBook Air 2018 and 2019 | 14 | See the limits below |
| MacBook Pro 2017, MacBook 2017, iMac 2017 | 13 | See the limits below |

Sources: Apple's lists for macOS [26](https://support.apple.com/en-us/122867), [15](https://support.apple.com/en-us/120282), [14](https://support.apple.com/en-us/105113) and [13](https://support.apple.com/en-us/102861).

**What each tool needs**

| Tool | On an Intel Mac |
|---|---|
| Node.js 26 | macOS 13.5 or newer. Node.js plans Intel Mac support until early 2028 ([source](https://github.com/nodejs/node/blob/v26.15.1/BUILDING.md)) |
| VS Code | The current version needs macOS 15. On 13 and 14, version 1.150 is the last one and gets no more fixes ([source](https://code.visualstudio.com/docs/supporting/faq)) |
| Docker Desktop | macOS 15 or newer today, because it supports the current macOS and the two before it ([source](https://docs.docker.com/desktop/setup/install/mac-install/)) |
| Playwright | macOS 14 or newer ([source](https://playwright.dev/docs/intro)) |
| Homebrew | Avoid it for a new setup. It no longer builds packages for Intel Macs and plans to stop working on them in or after September 2027 ([source](https://docs.brew.sh/Support-Tiers)) |

**What to do**

- **Download:** the **Intel** or **x64** version when a page offers a choice.
- **Use the installers in [What to download](#what-to-download)** instead of Homebrew.
- **On macOS 13 or 14:** both projects should still run, but these versions of VS Code no longer get fixes, and macOS 13 is no longer in Apple's [security updates](https://support.apple.com/en-us/100100). You can edit in the browser at [vscode.dev](https://vscode.dev/) and run commands in the Terminal app.
- **If it feels slow:** close other apps, keep one project open at a time, and skip Docker, which needs at least 4 GB of memory for itself and your system.

**About unofficial upgrades.** Tools such as OpenCore Legacy Patcher can put a newer macOS on an older Mac. Apple does not support this, and an update can break it. Both projects were run on such a Mac and worked, but that is one computer, not a promise. Back up first if you choose to do it.

**If your Mac can no longer be updated,** installing Linux on it, or using a cloud computer, keeps it useful for web development.

</details>

<details>
<summary><strong>Windows PC</strong></summary>

**Everything in this guide should work** on 64-bit Windows. This part comes from official pages and was not run on Windows.

- **Windows 11 is the safe choice.** Windows 10 support ended on October 14, 2025. Microsoft's extra security updates for home users run until October 12, 2027, and you have to join that programme ([Microsoft](https://support.microsoft.com/en-us/windows/windows-10-support-has-ended-on-october-14-2025-2ca8b313-1946-43d3-b55c-2b95b107f281)).
- **32-bit Windows does not work.** Neither Node.js 26 nor current VS Code supports it.
- **Intel or AMD:** choose **x64**. **Arm** (such as Snapdragon): choose **ARM64**. Node.js supports both, and tests x64 more fully.
- **Docker Desktop** needs 8 GB of memory and virtualization turned on. The Arm version is still early access ([source](https://docs.docker.com/desktop/setup/install/windows-install/)).
- **In PowerShell,** use `npm.cmd` if `npm` is blocked.

</details>

<details>
<summary><strong>Linux PC</strong></summary>

**Everything in this guide should work.** The task app's install, checks, tests and build were run on Debian, in Docker, with Node.js 24 and 26. It is also a good way to give an old computer a new life.

- **System:** Ubuntu 20.04, Debian 10 or newer is enough for Node.js 26, but use a version that still gets updates.
- **Chip:** 64-bit Intel, AMD or Arm. 32-bit Arm, such as an older Raspberry Pi system, is only experimental in Node.js and no longer supported by VS Code.
- **Safari is not available,** so test your site in Safari on someone's iPhone or Mac before you publish.

</details>

<details>
<summary><strong>Chromebook</strong></summary>

**It should work after you turn on Linux** in the ChromeOS settings. This was not run on a Chromebook.

- School and work Chromebooks may block Linux. Ask the administrator.
- Then follow the Linux steps. VS Code and Node.js install inside the Linux part.
- Android emulators and graphics acceleration are not supported in it yet. Web development does not need them ([Google](https://support.google.com/chromebook/answer/9145439)).

</details>

<details>
<summary><strong>Tablet or phone</strong></summary>

**You can write and preview code, but not run Node.js on the device itself.** This was not tried on a tablet or phone.

- **Project 1:** edit the files at [vscode.dev](https://vscode.dev/). It has no terminal, so it cannot run Project 2.
- **Project 2:** use [GitHub Codespaces](https://docs.github.com/en/codespaces/overview), a computer in the cloud that you open in the browser.
- **Free limit:** a personal GitHub account gets 120 hours and 15 GB of storage each month. The smallest machine uses 2 of those hours for each hour it runs, so that is about 60 real hours ([source](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces)). Stop it when you finish.
- Add a keyboard if you can. A small screen is hard work.

</details>

### Accounts

**Only when you publish:** a free [GitHub](https://github.com/) account to store code, and an account with a host. Your own domain name is optional and costs money every year.

## What to download

### Required

| Tool | What it does | Get it | Check it |
|---|---|---|---|
| A modern browser | Shows and inspects your pages | You already have one | Open it |
| ![](../assets/icons/logos/vscode.svg) Visual Studio Code | Code editor, free for private and commercial use | [code.visualstudio.com](https://code.visualstudio.com/) | Open it |
| ![](../assets/icons/logos/nodejs.svg) Node.js 26 (LTS) | Runs JavaScript outside the browser. Includes `npm`, which installs packages | [nodejs.org/en/download](https://nodejs.org/en/download) | `node --version` |
| ![](../assets/icons/logos/git.svg) Git | Saves the history of your code | [git-scm.com/install](https://git-scm.com/install/) | `git --version` |

**Which Node.js?** Choose one marked **LTS** (long-term support). Node.js says real applications should only use LTS releases. On December 24, 2026 that means 26, 24 or 22. Your computer decides which file to download, so check [Pick your device](#pick-your-device) first. Project 2 needs 24.15 or newer in the 24 line, or any 26.

### Installed for you, inside each project

You do not download these by hand. `npm install` reads `package.json` and puts them in a `node_modules` folder.

| Package | Version tested | What it does | Used by visitors? |
|---|---|---|---|
| ![](../assets/icons/logos/react.svg) `react`, `react-dom` | 19.3.1 | Builds the screen from components | Yes |
| ![](../assets/icons/logos/express.svg) `express` | 5.3.0 | Receives web requests on the server | Server only |
| `helmet` | 9.0.0 | Adds security headers | Server only |
| ![](../assets/icons/logos/vite.svg) `vite` | 8.4.6 | Development server and build tool | No |
| `@vitejs/plugin-react` | 6.4.0 | Lets Vite understand React files | No |
| ![](../assets/icons/logos/typescript.svg) `typescript` | 7.1.2 | Finds type mistakes before you run the code | No |
| ![](../assets/icons/logos/vitest.svg) `vitest`, `jsdom` | 5.1.2, 31.3.0 | Run screen tests without a real browser | No |
| ![](../assets/icons/logos/testinglibrary.svg) `@testing-library/react` | 16.3.3 | Tests the screen the way a person uses it | No |
| `oxlint` | 1.99.0 | Warns about likely mistakes | No |

There is no database to install. SQLite is built into Node.js as `node:sqlite`. Node.js marks it as a **release candidate**, so it is close to final but not yet called stable ([source](https://nodejs.org/api/sqlite.html)).

### Optional

| Tool | When you want it |
|---|---|
| ![](../assets/icons/logos/tailwindcss.svg) [Tailwind CSS](https://tailwindcss.com/docs/installation/using-vite) | You prefer writing styles as class names |
| ![](../assets/icons/logos/playwright.svg) [Playwright](https://playwright.dev/docs/intro) | You want tests that click through your site in real browsers |
| ![](../assets/icons/logos/postgresql.svg) [PostgreSQL](https://www.postgresql.org/download/) | Your app outgrows SQLite, or your host does not keep files |
| ![](../assets/icons/logos/docker.svg) [Docker Desktop](https://docs.docker.com/get-started/get-docker/) | You want to run the app on Linux exactly as a server would |

## Install the tools

### ![](../assets/icons/logos/apple.svg) macOS

1. Install VS Code from [code.visualstudio.com](https://code.visualstudio.com/). ![From docs, not run](../assets/icons/book-open.svg)
2. Install the Node.js 26 LTS package from [nodejs.org](https://nodejs.org/en/download). ![From docs, not run](../assets/icons/book-open.svg)
3. Install Git: open the **Terminal** app and run the command below. A window opens. Choose **Install** and wait for it to finish. ![From docs, not run](../assets/icons/book-open.svg)

```bash
xcode-select --install
```

### ![](../assets/icons/logos/windows.svg) Windows ![From docs, not run](../assets/icons/book-open.svg)

1. Install VS Code and Node.js 26 LTS from the same links. Microsoft suggests installing Node.js directly on Windows if you are new, and using WSL (Linux inside Windows) if you prefer Bash or will publish to Linux ([source](https://learn.microsoft.com/en-us/windows/dev-environment/javascript/nodejs-on-windows)).
2. Install Git from [git-scm.com](https://git-scm.com/install/windows), or run the command below in PowerShell. The Git for Windows project does not maintain that package, so its version may differ:

```powershell
winget install --id Git.Git -e --source winget
```

### ![](../assets/icons/logos/linux.svg) Linux ![From docs, not run](../assets/icons/book-open.svg)

Follow [nodejs.org/en/download](https://nodejs.org/en/download) for Node.js, since your system's own package may be old. Install Git with your package manager, for example `sudo apt install git` on Ubuntu.

### Check everything ![Run](../assets/icons/circle-check.svg)

The terminal is where you type commands. Close VS Code if it is open, so it can find the tools you just installed. Open it again, choose **View**, then **Terminal**, and run:

```bash
node --version
npm --version
git --version
```

Each should print a version number. `node` should say `v26` or `v24`.

**On Windows**, PowerShell may say that running scripts is disabled. Type `npm.cmd` instead of `npm`, for example `npm.cmd install`, or use Command Prompt. You do not need to change any security setting. ![From docs, not run](../assets/icons/book-open.svg)

### ![](../assets/icons/logos/git.svg) Tell Git who you are

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

This name and email are stored in every commit, and **anyone can read them if the repository is public**. GitHub can give you a private `noreply` address to use instead ([how](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/setting-your-commit-email-address)).

---

[All pages](README.md) · Next: [Web basics](02-basics.md)
