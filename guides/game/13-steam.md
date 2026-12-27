Previous: [Nintendo Switch](12-nintendo-switch.md) · [All pages](README.md) · Next: [Epic Games Store](14-epic-games-store.md)

# ![Steam](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/game/13-steam.svg)

Steam is the largest shop for PC games. It costs US$100 for each game, and takes weeks to prepare. Read this page before you pay.

![](../assets/icons/book-open.svg) **Not run.** This page comes from Valve's pages. I have not published a game on Steam.

**On this page:** [Is your game ready?](#is-your-game-ready) · [What it costs](#what-it-costs) · [How long it takes](#how-long-it-takes) · [The steps](#the-steps) · [Upload your game](#upload-your-game) · [Rules to know](#rules-to-know)

## Is your game ready?

Steam is not the place for your very first test. Put the game on [itch.io](15-itch-io.md) first, for free, and let ten people play it. Come back when strangers ask for more.

## What it costs

- **US$100 for each game**, the [Steam Direct fee](https://partner.steamgames.com/doc/gettingstarted/appfee). You do not get it back if you stop.
- Valve [returns it](https://partner.steamgames.com/steamdirect) in a payment after the game earned at least US$1,000, counted by Valve's rules.
- Valve keeps a part of each sale. The amount is in the agreement you sign. I did not find it on the public pages I checked.
- You pay tax on what you earn. The rules depend on your country.

## How long it takes

| Part | [Valve's time](https://partner.steamgames.com/steamdirect) |
|---|---|
| Checking your bank, tax and identity | 15 to 30 days |
| From paying the fee to releasing, for your first few games | At least 21 days |
| A public [Coming Soon page](https://partner.steamgames.com/doc/store/coming_soon) before the release | At least 2 weeks |
| [Checking your store page](https://partner.steamgames.com/doc/store/releasing) | Usually 3 to 5 working days |

For your first game, the check of your bank, tax and identity comes before you can make the store page. **Example:** you pay on day 0. The check ends on day 20. You make the page and send it for review, and it is public on day 32. Then the earliest release is day 46, because the page needs two weeks. The 21 days are already over by then. If a check finds a problem, it is later. So begin at least two months before the day you want, and do not announce a date too early.

## The steps

1. Register at [Steamworks](https://partner.steamgames.com/). The name on the bank account must be the same as the legal name you sign with.
2. Pay the fee. You get a number for your game, the **App ID**.
3. Make the store page: a short text, pictures and a video of **real play**, and the systems you truly tested.
4. Answer the **Content Survey**. It gives the age ratings and asks about AI.
5. Send the page for review, [at least 7 working days](https://partner.steamgames.com/doc/store/review_process) before you want it public.
6. Upload the game, and send that for review too.
7. Publish the Coming Soon page, and tell people. They can put the game on their wishlist.
8. After the waiting time, press the release button yourself.

## Upload your game

You need the [Steamworks SDK](https://partner.steamgames.com/doc/sdk). It has a tool called **SteamPipe** that [sends the files](https://partner.steamgames.com/doc/sdk/uploading).

| Word | Meaning |
|---|---|
| **App** | Your game |
| **Depot** | One group of files. Make one for Windows, one for Linux and one for Mac |
| **Build** | One version you uploaded |
| **Branch** | Who gets which build. `default` is for everybody |

1. [Export](05-windows.md#export-the-game) the game for each system.
2. Make one depot for each, and set which file starts the game.
3. Upload the build, and put it on a [branch with a password](https://partner.steamgames.com/doc/store/application/branches).
4. Install it through Steam on another computer, and play.
5. Test the update too: install the old build, play, update, and look for your save.
6. Only then put it on `default`.

You do not need Steam's extras for a first release. **[Steam Cloud](https://partner.steamgames.com/doc/features/cloud)** copies saves between computers, and you can turn it on without changing the code. Do not copy screen settings, because each computer has its own.

## Rules to know

- **AI.** You must say if the game contains [pictures, sound, text or other content made with AI](https://partner.steamgames.com/doc/gettingstarted/contentsurvey) that players see. If the game makes content while it runs, you must also explain how you stop illegal results.
- **Adverts.** Steam [does not accept](https://partner.steamgames.com/steamdirect) games that earn money by showing adverts, or that give out cryptocurrency or NFTs.
- **Refunds.** Players can [return a game](https://store.steampowered.com/steam_refunds/) within 14 days if they played less than two hours. A very short game feels this.
- **Germany.** Without a valid age rating, Steam [hides the game there](https://partner.steamgames.com/doc/gettingstarted/contentsurvey/germany).
- **Steam Deck.** Valve also [checks how the game works on it](09-steam-deck.md).

---

Previous: [Nintendo Switch](12-nintendo-switch.md) · [All pages](README.md) · Next: [Epic Games Store](14-epic-games-store.md)
