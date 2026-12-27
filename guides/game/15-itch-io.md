Previous: [Epic Games Store](14-epic-games-store.md) · [All pages](README.md) · Next: [NetEase Games](16-netease.md)

# ![itch.io](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/15-itch-io.svg)

The easiest place for a first game. It is free, needs no approval before you start, and people can play in the browser.

![](../assets/icons/book-open.svg) **Not run.** The browser version was [tested on a Mac](22-tested.md#what-was-tested), but not uploaded to itch.io.

**On this page:** [Publish Five Taps](#publish-five-taps) · [Limits](#limits) · [A good page](#a-good-page) · [Money](#money) · [Rules to know](#rules-to-know) · [Faster updates](#faster-updates)

## Publish Five Taps

1. [Export the game for the web](08-browser.md#export-for-the-web).
2. Pack the **files inside** `build`, not the folder itself. On a Mac or Linux, in the project folder:

```bash
cd build && zip -r ../five-taps-web.zip .
```

   On Windows, open `build`, select all files, right-click, and choose **Compress to ZIP file**.

3. Make an account on [itch.io](https://itch.io/), and choose **Create new project**.
4. Write a title. Under **Kind of project** choose **HTML**.
5. Upload the ZIP, and tick **This file will be played in the browser**.
6. Set the size: 720 × 480 for Five Taps, and 480 × 720 for Star Catcher. Turn on the **fullscreen button**, and **Mobile friendly** if you tested it on a phone.
7. Save it. Only you can see it now.
8. Open the page in a private window with its secret link, or on your phone. Play a round.
9. Change **Visibility** to **Public**.

If you see a grey or black box, read [Browser errors](21-help.md#browser).

## Limits

For [games in the browser](https://itch.io/docs/creators/html5):

| | At most |
|---|---|
| Files in the ZIP | 1,000 |
| Size after unpacking | 500 MB |
| One file | 200 MB |
| Length of a path | 240 characters |

It must be a **ZIP**, not RAR or 7z. `index.html` must be at the top. Capital letters count: `Star.png` is not `star.png`.

If you turned on **Thread Support** in Godot, you must also tick [SharedArrayBuffer support](https://itch.io/t/2025776/experimental-sharedarraybuffer-support) on the page. The examples do not need it.

## A good page

- **Cover picture:** 630 × 500 is the [recommended size](https://itch.io/docs/creators/getting-started), and 315 × 250 the smallest. Show the real game in it.
- **First sentence:** what the player does. "Catch falling stars before they hit the ground."
- **Controls:** keys, touch and controller.
- **Three pictures** or a short moving one.
- **What you tested,** and an address for problems.
- **Credits** for art, sound, fonts and [Godot](https://godotengine.org/license/).

Ask one player to explain the game after one round. If they cannot, change the first screen.

## Money

Publishing is [free](https://itch.io/docs/creators/faq). For a game played in the browser, people can only [give a donation](https://itch.io/docs/creators/html5). To ask for a fixed price, set **Kind of project** to **Downloadable**, and offer the game as a download.

| | [What itch.io says](https://itch.io/docs/creators/payments) |
|---|---|
| itch.io's part | 10%, but you can choose from 0% to 100% |
| The payment company | About US$0.30 and 2.9% for each payment |
| When you can take it out | 7 days after the sale, from US$5, after you fill in a tax form |
| How long that takes | Often 10 to 14 days. The first time can be longer |

## Rules to know

- **Age.** You must be 13 for an account. To publish you must be [18, or have the permission of a parent](https://itch.io/docs/legal/terms).
- **AI.** itch.io asks if [pictures, sound, text or code](https://itch.io/t/4309690/generative-ai-disclosure-tagging) were made with AI. If you keep the code of these examples, say yes for code: they were made with the help of an AI tool.
- Upload only what you made or [may use](20-production.md#art-and-sound).

## Faster updates

`butler` is itch.io's [free tool for the terminal](https://itch.io/docs/butler/). It sends only the parts that changed. After you install it and log in with `butler login`:

```bash
butler push build your-name/five-taps:web
```

---

Previous: [Epic Games Store](14-epic-games-store.md) · [All pages](README.md) · Next: [NetEase Games](16-netease.md)
