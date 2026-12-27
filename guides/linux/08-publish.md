Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)

# ![Share and publish your app](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/linux/08-publish.svg)

Turn your code into an app with an icon, and give it to a friend or to everyone.

**On this page:** [Choose a way](#choose-a-way) · [What a Linux app needs](#what-a-linux-app-needs) · [Make a Flatpak](#make-a-flatpak) · [Send it to a friend](#send-it-to-a-friend) · [Flathub](#flathub) · [AI tools and Flathub](#ai-tools-and-flathub) · [Other ways](#other-ways) · [Licences and names](#licences-and-names) · [Coming dates](#coming-dates)

![](../assets/icons/book-open.svg) **Nothing on this page was run.** The steps come from official pages, opened on December 25 and 26, 2026. Rules change, so check the linked page before you submit.

## Choose a way

| | Good for | Updates | Main limit |
|---|---|---|---|
| Your code on GitHub | People who use a terminal | They download it again | They must install GTK and Python themselves |
| **A Flatpak file** | Friends and testers | You send a new file | The first install also downloads the GNOME runtime |
| **[Flathub](https://flathub.org/)** | Everyone | Automatic | A person reviews the app. Very small and very new apps are often refused |
| [Snap Store](https://snapcraft.io/) | Mainly Ubuntu | Automatic | Not every distribution includes Snap |
| Packages for one distribution | Fans of that distribution | Through the system | One package per distribution |

**Start with a Flatpak file.** One recipe works on most distributions, and it is also the first step to Flathub.

## What a Linux app needs

The task list has all of these files, in [`examples/02-task-list`](examples/02-task-list):

| File | Job |
|---|---|
| [`com.example.TaskList.desktop`](examples/02-task-list/com.example.TaskList.desktop) | Puts the app in the app menu: name, icon, and the command that starts it |
| [`com.example.TaskList.svg`](examples/02-task-list/com.example.TaskList.svg) | The icon |
| [`com.example.TaskList.metainfo.xml`](examples/02-task-list/com.example.TaskList.metainfo.xml) | The text for app stores: summary, description, licence and versions |
| [`com.example.TaskList.yml`](examples/02-task-list/com.example.TaskList.yml) | The recipe that builds the Flatpak |

**The app ID ties them together.** `com.example.TaskList` must be the same in the file names, inside the files, and in `APP_ID` in `main.py`. If it differs, the icon or the app can be missing.

**Choose your own ID before you share anything.** `com.example` is only for examples. Use a web address that you own, backwards. Without one, a project on GitHub can use `io.github.yourname.yourapp`.

**Check the files.** Run these in `examples/02-task-list`:

```bash
sudo apt install desktop-file-utils appstream
```

```bash
desktop-file-validate com.example.TaskList.desktop
```

```bash
appstreamcli validate --no-net --explain com.example.TaskList.metainfo.xml
```

## Make a Flatpak

A Flatpak has your app inside. It shares a **runtime**, with GTK, libadwaita and Python, with other apps.

**1. Install Flatpak.** Fedora Workstation has it already. On Ubuntu and Debian:

```bash
sudo apt install flatpak
```

**2. Add Flathub** for your own user. The runtime and the build tool come from there. Then log out and in again.

```bash
flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
```

**3. Install the build tool:**

```bash
flatpak install --user flathub org.flatpak.Builder
```

**4. Build and install the task list.** Run this in `examples/02-task-list`. The first time, it also downloads the runtime and its developer files, which are large:

```bash
flatpak run org.flatpak.Builder --force-clean --user --install --install-deps-from=flathub --repo=repo builddir com.example.TaskList.yml
```

**5. Start it,** from the app menu or with this:

```bash
flatpak run com.example.TaskList
```

**What the recipe says:**

- **`runtime-version: '51'`** is the GNOME version. Keep the quotes. Each version is supported for about a year, so you must raise it now and then.
- **`finish-args`** are the permissions. This app gets a window and the graphics chip, and nothing else.
- **`modules`** says where each file goes. `/app` is the app's own folder inside the sandbox.
- **`sources`** lists the files. For a real project you give a Git address or a release file instead.

The build makes the folders `builddir`, `repo` and `.flatpak-builder`. Do not add them to Git.

**To remove it,** with its data:

```bash
flatpak uninstall --user --delete-data com.example.TaskList
```

## Send it to a friend

After step 4, this makes one file:

```bash
flatpak build-bundle repo task-list.flatpak com.example.TaskList --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo
```

Your friend needs Flatpak and runs:

```bash
flatpak install --user task-list.flatpak
```

- The file works only on the same kind of chip. For Arm, build it on an Arm computer.
- The runtime is not inside, so your friend needs the internet once.
- It does not update by itself ([Flatpak](https://docs.flatpak.org/en/latest/single-file-bundles.html)).
- Your friend must trust you. Nobody has checked the file, and this command does not sign it.

## Flathub

**Flathub** is the largest app store for Flatpaks, and many distributions show it in their app store. The official pages mention no fee, but I also found no promise that it stays free.

**Do not submit the example apps.** Flathub refuses very minimal apps, and very new ones without real use. Build something of your own, let people use it, then submit it.

Before you submit, check the [requirements](https://docs.flathub.org/docs/for-app-authors/requirements):

- [ ] The ID is yours, and its web address or repository can be opened
- [ ] The licence allows sharing, and is in the metainfo file
- [ ] The metainfo file has at least one screenshot, a homepage, an age rating and a version. The example has no screenshot yet
- [ ] The app asks for as few permissions as possible
- [ ] The runtime is the newest version
- [ ] The build works without the internet. Every part is listed as a source
- [ ] The source is a release file or a Git version, not a folder on your computer
- [ ] You wrote the recipe yourself. See [AI tools and Flathub](#ai-tools-and-flathub)

Let the tool check your recipe:

```bash
flatpak run --command=flatpak-builder-lint org.flatpak.Builder manifest your.app.Id.yml
```

Then build the way Flathub does. The build from step 4 does not copy your screenshots, so the last check would show an error:

```bash
flatpak run --command=flathub-build org.flatpak.Builder --install your.app.Id.yml
```

```bash
flatpak run --command=flatpak-builder-lint org.flatpak.Builder repo repo
```

**Then submit it:**

1. Make a **fork** of [flathub/flathub](https://github.com/flathub/flathub) on GitHub. Turn off **Copy the master branch only**.
2. Take the branch `new-pr`, make your own branch from it, and add your recipe.
3. Open a pull request **to `new-pr`**, not to `master`. Name it `Add your.app.Id`, and fill in the form.
4. Volunteers review it. There is no fixed time. Answer their questions there.
5. When it is accepted, you get an invitation to a new repository for your app. Turn on two-factor login on GitHub, and accept within one week.

After the last merge, the app usually appears in one or two hours ([Flathub](https://docs.flathub.org/docs/for-app-authors/submission)).

**After it is live:** you send an update as a pull request in your app's own repository. Flathub signs the builds, so you do not need a certificate. A **verified** mark is a separate step, where you prove that the web address or account is yours ([verification](https://docs.flathub.org/docs/for-app-authors/verification)).

## AI tools and Flathub

Flathub has strict rules, and they changed twice in September 2026. On December 25, 2026, they [said](https://docs.flathub.org/docs/for-app-authors/requirements):

- **Code, texts, packaging files and other material** made with AI must be named: which parts, and about how much. Reviewers may still refuse the app.
- **The recipe** (manifest) may not contain anything made with AI, even if you say so.
- **The pull request** may not be opened or written by an AI tool. That includes the commit messages and your answers.
- Hiding it can get the app refused. Doing it again and again can get you banned.

**The example files in this guide were made with the help of an AI tool.** Use the recipe to learn and to build for yourself. **Do not send it to Flathub.** If you keep other parts, such as the code, the metainfo file or the icon, say so when you submit. Write your own recipe from the [Flatpak documentation](https://docs.flatpak.org/en/latest/manifests.html).

## Other ways

| Way | What you do | Know this |
|---|---|---|
| [Snap Store](https://ubuntu.com/docs/snapcraft/9/how-to/publishing/register-a-snap/) | Make a free account, register a name, and upload with `snapcraft` | You cannot change the name later |
| [Ubuntu PPA](https://ubuntu.com/docs/launchpad/user/reference/packaging/ppas/ppa/) | Upload the source of a Debian package. Launchpad builds it | It does not take a finished `.deb` file |
| [Fedora Copr](https://docs.copr.fedorainfracloud.org/user_documentation.html) | Give it an RPM recipe. Copr builds and signs it | The licence must be allowed in Fedora |
| [Arch User Repository](https://wiki.archlinux.org/title/AUR_submission_guidelines) | Share a build recipe with Git | It had waves of harmful packages in 2026, and [is not fully open](https://monthly-reports.archlinux.page/2026/11/). You may not be able to make an account |
| [AppImage](https://docs.appimage.org/) | One file that starts without installing | Hard for GTK 4 with Python, because you must pack every library yourself |
| PyPI, with `pip` | Upload a Python package | A poor choice here. Your users would have to compile PyGObject |

**Getting into a distribution itself**, such as Debian or Fedora, is usually done by its own volunteers, once people ask for your app.

## Licences and names

- **Choose a licence for your code.** Without one, others may not reuse it. [choosealicense.com](https://choosealicense.com/) explains MIT, GPL and others in plain words.
- **GTK, libadwaita and PyGObject use the LGPL.** An app that only uses them can have any licence, also a closed one. If you share copies or changed versions of the libraries themselves, you must follow the LGPL for those.
- **Do not put Ubuntu or GNOME in the name of your app.** For a name with Linux in it, you need a free [sublicence](https://www.linuxfoundation.org/legal/the-linux-mark).
- **"Works on Ubuntu" is fine** when it is true. Using the logos is not, unless you ask.

This is not legal advice.

## Coming dates

| Date | What |
|---|---|
| March 17, 2027 | GNOME 52 comes out. Runtime 50 probably ends some weeks later. The example uses 51 |
| May 2027 | Normal support for Ubuntu 22.04 ends |
| July 2027 | Support for Ubuntu 26.10 ends |
| December 11, 2027 | The EU [Cyber Resilience Act](https://digital-strategy.ec.europa.eu/en/policies/cra-summary) applies in full. A free hobby app is normally [not covered](https://digital-strategy.ec.europa.eu/en/policies/cra-open-source), but selling an app can change that |

---

Previous: [Test and protect your app](07-quality.md) · [All pages](README.md) · Next: [Errors and next steps](09-help.md)
