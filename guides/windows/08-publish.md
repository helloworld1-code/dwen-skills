Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Share and publish your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/08-publish.svg)

Give your app to a friend, or to everyone through the Microsoft Store.

**On this page:** [Choose a way](#choose-a-way) · [A folder in a ZIP file](#a-folder-in-a-zip-file) · [An installer package](#an-installer-package) · [The blue warning](#the-blue-warning) · [Your Store account](#your-store-account) · [Before you submit](#before-you-submit) · [Submit it](#submit-it) · [winget](#winget) · [After it is live](#after-it-is-live) · [Coming dates](#coming-dates)

The folder and the package were made and started ![](../assets/icons/circle-check.svg). **Everything about the Store and signing comes from official pages** ![](../assets/icons/book-open.svg), opened on December 25, 2026. Rules and prices change, so check the linked page before you pay or submit.

## Choose a way

| | Microsoft Store | ZIP folder | Package (MSIX) on your own site |
|---|---|---|---|
| Good for | Everyone | Friends and testers | Companies, or your own customers |
| Cost | Free | Free | A signing certificate |
| Warning when it opens | No | Often | Often, while your app is new |
| Updates | Automatic | You send a new ZIP file | Possible, with an extra file |

For most people, the **Store** is the best choice. It is free, it signs the app for you, and people see no warning. Microsoft [recommends it](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/choose-distribution-path) for most developers.

## A folder in a ZIP file

![](../assets/icons/circle-check.svg) This makes a folder that runs without installing anything. Run it in the app's folder, such as `01-tip-calculator/TipCalculator`:

```powershell
dotnet publish -c Release -p:Platform=x64 -p:WindowsPackageType=None -p:WindowsAppSDKSelfContained=true --self-contained -o ../out
```

- For Arm PCs, use `ARM64`. The Intel and AMD version also runs on Windows 11 for Arm, but slower.
- The folder has many files, and all of them are needed. Right-click it, choose **Compress to**, **ZIP file**, and send that.
- Your friend must unpack it first, then open the `.exe` file.
- Expect [a blue warning](#the-blue-warning), because the app is not signed.

**One single `.exe` file?** Microsoft's own pages disagree on whether that works for WinUI 3, and it was not tested here.

## An installer package

**MSIX** is the modern Windows package. It installs and uninstalls cleanly. The Store uses it too.

![](../assets/icons/circle-check.svg) This example uses the task list, so run it in the folder `02-task-list/TaskList`. For your own app, use the name of your own `.csproj` file. For Arm PCs, write `--arch arm64`:

```powershell
winapp cert generate --manifest ./Package.appxmanifest
```

```powershell
winapp pack ./TaskList.csproj -c Release --arch x64 --cert ./devcert.pfx
```

**This certificate is only for tests on your own computer.** Windows does not trust it until you tell it to. Right-click **Terminal** in the Start menu and choose **Run as administrator**. This terminal opens in another folder, so go to the app's folder again with `cd`. Then run:

```powershell
winapp cert install ./devcert.pfx
```

**Did you start this app with `winapp run` before?** Then remove that copy first with `winapp unregister` in the app's folder, or Windows can refuse the package. This can also delete the tasks that you saved in that copy.

Then double-click the `.msix` file. The check for this guide did the same with a command: it installed the package, started the app and removed it again.

- **Never ask other people to trust your test certificate.** Their computer would then trust everything signed with it.
- **Never put the `.pfx` file in Git.**

In Visual Studio, right-click the project and choose **Package and Publish**, **Create App Packages** ![](../assets/icons/book-open.svg).

## The blue warning

**SmartScreen** shows "Windows protected your PC" for apps that it does not know. It looks at who signed the app and how many people already use it. A new app can get the warning even when it is signed. That can take weeks and hundreds of installs to go away. Apps from the Store do not show it ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation)).

**Smart App Control** is stricter. Where it is on, Windows can block an unknown unsigned app completely ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/smart-app-control/overview)).

If you share outside the Store, a signature tells people who made the app:

| Way to sign | Price, by Microsoft's list | Good to know |
|---|---|---|
| Microsoft Store | Free | The Store signs it for you |
| Azure Artifact Signing | About 10 USD a month | For individuals only in the US and Canada. Organisations in more countries |
| OV certificate | About 150 to 300 USD a year | The key must be on a hardware token or service |
| SignPath Foundation | Free | For open-source projects that qualify |

Sources: [ways to sign](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/code-signing-options), [who can use Artifact Signing](https://learn.microsoft.com/en-us/azure/artifact-signing/quickstart).

**Two pieces of old advice to skip:**

- "Buy an expensive EV certificate to avoid the warning." That stopped working in 2024.
- "Buy a certificate for three years." New ones last at most 460 days since March 2026 ([rules](https://cabforum.org/working-groups/code-signing/requirements/)).

## Your Store account

**It is free.** Older guides say 19 USD for one person and 99 USD for a company. That has changed. Start at [storedeveloper.microsoft.com](https://storedeveloper.microsoft.com/), because other ways in may still ask for money.

| | Individual | Company |
|---|---|---|
| For | Hobby, school and personal apps | Anyone who makes apps as a business, also a freelancer |
| Prove who you are | A government ID and a selfie | Business details or documents |

- **Some apps need a company account**, such as apps that handle bank details ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/publish/store-policies)).
- **Under 18?** Microsoft's general terms ask a parent or guardian to agree for you. I found no separate age rule for Store developers.
- **What Microsoft keeps:** with Microsoft's own payment system, 15% for apps and 12% for games on PC ([agreement](https://cdn-dynmedia-1.microsoft.com/is/content/microsoftcorp/microsoft/store/documents/legal/ada/fy26/MS.Store.ADAv8.11.US.EN.pdf)). Apps that are not games may use another payment system and keep everything ([Microsoft](https://blogs.windows.com/windowsdeveloper/2025/09/10/free-developer-registration-for-individual-developers-on-microsoft-store/)). Free apps pay nothing.

Source: [Open a developer account](https://learn.microsoft.com/en-us/windows/apps/publish/partner-center/open-a-developer-account).

## Before you submit

- [ ] A **name** that is free. Reserve it in Partner Center. You lose it if you do not use it within three months
- [ ] Your own **name and publisher** in `Package.appxmanifest`. The examples say `Example`, which the Store does not accept. In Visual Studio, **Associate App with the Store** fills them in
- [ ] A **version** such as `1.0.0.0`. The last number must stay 0, and the first cannot be 0
- [ ] Your own **icons**
- [ ] At least one **screenshot**, as PNG, 1366 x 768 or larger. Four or more is better
- [ ] A **description**, a category and the **age rating** questions
- [ ] A **privacy policy**. Plan to have one, also when you collect nothing. The [Store rules](https://learn.microsoft.com/en-us/windows/apps/publish/store-policies) ask for it from desktop apps. A free web page is enough. See [Put it online](../web/08-publish.md) in the web guide
- [ ] The **Windows App Certification Kit** finds no problems. It comes with the Windows SDK, and the Store runs it too
- [ ] A test account for the reviewer, if your app has a login

**Does your app make text or pictures with AI?** Then you must say so, and give people a way to report bad results.

## Submit it

1. In [Partner Center](https://partner.microsoft.com/dashboard), open **Apps and games**, then **New product**, **MSIX or PWA app**. Reserve the name.
2. In Visual Studio, right-click the project and choose **Package and Publish**, **Create App Packages**, and pick the Microsoft Store. Choose **x64** and **ARM64**.

   Without Visual Studio: in Partner Center, open your app, then **Product management**, **Product identity**. Copy the three values into `Package.appxmanifest`: `Name` and `Publisher` in `Identity`, and `PublisherDisplayName` ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/publish/view-app-identity-details)). Then make one file for both kinds of PC ![](../assets/icons/circle-check.svg) and upload that:

   ```powershell
   winapp pack ./TaskList.csproj -c Release --arch x64 --arch arm64 --no-sign
   ```

3. In Partner Center, choose **Start submission** and fill in each part. Under **Submission options**, you must say why your app needs `runFullTrust`. The examples declare it, as normal WinUI 3 desktop apps do. Write that yours is a WinUI 3 desktop app, and what it does ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/manage-submission-options)).
4. Upload the package and submit it.

Microsoft checks the app within about three business days. If it says no, you get a report. Fix it and submit again ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/app-certification-process)).

**Want to test with a few people first?** Choose **Private audience** and list their Microsoft account emails. Do this for the very first submission. After the app has been public, you cannot go back to private ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/visibility-options)).

## winget

`winget` installs apps from the terminal. To add yours, you send a small text file to Microsoft's public [list on GitHub](https://github.com/microsoft/winget-pkgs). The tool `wingetcreate` writes it for you. A person at Microsoft or a volunteer checks it. Your installer must already be on the internet ([Microsoft](https://learn.microsoft.com/en-us/windows/package-manager/package/repository)).

## After it is live

- Read the **Health** report in Partner Center for crashes. Fix those first.
- Send an update to a few percent of people first. The Store calls it **gradual rollout**.
- You cannot take a bad version back from people who have it. Send a fixed one with a higher number.
- Outside the Store, an `.appinstaller` file can update an MSIX package. Link to the file itself. Web links that start with `ms-appinstaller:` are turned off for most people since December 2023 ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/distribution-feature-status)).

## Coming dates

| When | What | Source |
|---|---|---|
| January 12, 2027 | Main support for Visual Studio 2022 ends. Use 2026 | [Microsoft](https://learn.microsoft.com/en-us/lifecycle/products/visual-studio-2022) |
| April 29, 2027 | Listed end of support for Windows App SDK 2.x. Look for a newer version before then | [Microsoft](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/release-channels) |
| October 12, 2027 | Windows 11 version 25H2 ends for Home and Pro, and paid or enrolled security updates for Windows 10 at home end | [Windows 11](https://learn.microsoft.com/en-us/lifecycle/products/windows-11-home-and-pro), [Windows 10](https://www.microsoft.com/en-us/windows/extended-security-updates) |
| December 11, 2027 | The main rules of the EU Cyber Resilience Act start for software sold in the EU. Reporting rules already apply | [European Commission](https://digital-strategy.ec.europa.eu/en/policies/cyber-resilience-act) |
| November 14, 2028 | .NET 10 and .NET 11 both end | [Microsoft](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core) |

---

Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
