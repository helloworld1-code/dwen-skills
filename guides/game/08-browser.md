Previous: [Linux and Arch Linux](07-linux.md) · [All pages](README.md) · Next: [Steam Deck](09-steam-deck.md)

# ![Browser games](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/08-browser.svg)

Put your game on a web page. Players click a link and play, with nothing to install. This is the best first release.

![](../assets/icons/circle-check.svg) **Run:** both games were exported and played in a browser on a Mac. ![](../assets/icons/book-open.svg) **Not run:** real phones, Safari and Firefox.

**On this page:** [Export for the web](#export-for-the-web) · [Try it on your computer](#try-it-on-your-computer) · [Browsers and phones](#browsers-and-phones) · [Make it smaller](#make-it-smaller) · [Put it online](#put-it-online) · [Phaser and Babylon.js](#phaser-and-babylonjs)

## Export for the web

**First check two things.** The project must use the **Compatibility** renderer, and GDScript. Godot 4 games in C# [cannot be exported for browsers](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html).

1. In **Editor > Manage Export Templates**, tick Web and choose **Install Selected Templates**.
2. Open **Project > Export**, click **Add**, and choose **Web**. Both examples already have this preset.
3. Leave **Thread Support** off. Then the game works on almost every web host.
4. Make a folder named `build`, and put an empty file named `.gdignore` in it. Without that file, Godot packs the exported pictures into your next export.
5. Click **Export Project**, turn off **Export With Debug**, and save it as `build/index.html`.

Or from a terminal, inside the project folder. The first line is for Mac and Linux. On Windows, make the folder and the file by hand, as in step 4:

```bash
mkdir -p build && touch build/.gdignore
```

```bash
godot --headless --path . --export-release "Web" build/index.html
```

| File | What it is |
|---|---|
| `index.html` | The page |
| `index.wasm` | The engine, about 32 MB before the server makes it smaller |
| `index.pck` | Your game. Five Taps has only 3 KB |
| `index.js` and the rest | Start the engine, play sound, and show the icon |

Keep all of them together, and do not rename them.

## Try it on your computer

A double-click on `index.html` does not work. The browser needs a web server. In the editor, click the **run in browser** button at the top right. Or start a small server inside `build`:

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

Open `http://127.0.0.1:8000`. Press Ctrl+C in the terminal to stop it. On Windows write `py` instead of `python3`.

## Browsers and phones

| Where | What to expect |
|---|---|
| Chrome, Edge and Firefox on a computer | The best place to start. They need WebAssembly and WebGL 2.0 |
| Safari on a Mac, iPhone or iPad | Works best with Thread Support off. Godot says Safari [has several WebGL problems](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html) that others do not |
| Android phones | Test on a cheap one. Large games can run out of memory |
| School computers | Games sites are often blocked |

Four limits to plan for:

- **Sound** starts only after a click, a tap or a key. A **Start** button solves this.
- **Another tab** stops the game. It should come back paused.
- **Saves** stay in this one browser. They are gone if the player clears its data, and Safari [can delete them after 7 days](https://webkit.org/tracking-prevention/) without a visit.
- **Keys** such as the arrows and space can also scroll the page. Test the game inside the page where you publish it.

## Make it smaller

The engine is the largest part, and every Godot web game has it. You control the rest:

- Use small pictures. A picture shown at 200 pixels does not need 4,000.
- Use OGG for music. Keep WAV for short sounds.
- Delete files you do not use, or leave them out in the **Resources** tab of the export window. The examples leave out their tests.
- Try it on a slow connection. In Chrome, open the developer tools, then **Network**, and choose a slow profile.

## Put it online

| Way | How |
|---|---|
| [itch.io](15-itch-io.md) | Upload a ZIP. Made for games, and free |
| Your own page | Upload the `build` folder. The web guide shows [free ways to publish](../web/README.md#pages) |

You need special server settings only if you turn **Thread Support** on: the headers `Cross-Origin-Opener-Policy: same-origin` and `Cross-Origin-Embedder-Policy: require-corp`.

Then send the link to three people. Ask them what the game is about after one round. If they cannot say it, fix the first screen before you add anything new.

## Phaser and Babylon.js

If you already know web development, these make much smaller downloads than Godot, and you work with normal web tools. See [the other engines](01-engines.md#phaser). Start them inside a [normal web project](../web/README.md), and plan the same things: a Start button for sound, a pause in the background, touch, and a test on a slow phone.

---

Previous: [Linux and Arch Linux](07-linux.md) · [All pages](README.md) · Next: [Steam Deck](09-steam-deck.md)
