# Website launch audit

Read this when the user asks if a website is ready to launch, go live or be published.

Contents: [Before you start](#before-you-start) · [The 20 checks](#the-20-checks) · [How serious is it](#how-serious-is-it) · [Verdict and report](#verdict-and-report)

## Before you start

Find out, from the project first and then by asking:

- the framework, the host and the public address
- which pages are public, and which forms they have
- what the site collects about visitors, including through analytics
- where the visitors are, because that decides which privacy laws matter
- the one thing each page wants visitors to do

Look at the source, the built files and the live site. Each one shows different faults. A key can be missing from the source and still sit in the built file.

Test forms on a test copy. On a live site, sending a form, running a load test or changing DNS needs the owner's yes.

## The 20 checks

Give each check one result from `SKILL.md`. If its parts differ, use the worst one, in the order FAIL, BLOCKED, NOT TESTED, PASS, and give the result of each part as evidence. Use SKIPPED with the reason "does not apply" when the site has no such part.

Even when fixing is allowed, do not replace live keys, publish the site, or delete content or data without a clear yes.

### Law and privacy

These are checks for gaps, not legal advice. Mark any legal text you write as a draft for a qualified person to review.

1. **Privacy policy.** It can be reached from every page. It says who runs the site and how to contact them, what is collected, why and on what legal basis, for how long, who receives it, and how to ask for access or deletion. The law may ask for more. It matches what the site really does. Name the laws that may apply, such as the GDPR in the EU or the Data Privacy Act of 2012 (RA 10173) in the Philippines.
2. **Terms.** A terms page exists where the site has accounts, sales or uploads. Agreement uses an empty checkbox, never one that is already ticked.
3. **Cookies.** List the cookies and scripts that load before any choice. Where consent is needed, trackers wait for it, Reject is as easy to see as Accept, and the choice can be changed later.

### Security

4. **No secrets in the browser.** Search the source, the built files and the Git history for keys, tokens and passwords. Variables that start with `NEXT_PUBLIC_`, `VITE_` or `REACT_APP_` are visible to every visitor. Report where a secret is and what kind it is, never its value. Tell the owner to replace an exposed secret, because deleting the line does not undo it. Check the kind of key first: some are made to be public, such as a Stripe publishable key, or a Supabase publishable key when Row Level Security is on.
5. **HTTPS.** HTTP goes to HTTPS, on the main address and on `www`. No image, script or font loads over HTTP. If there are accounts, passwords are stored with a slow password hash such as Argon2id or bcrypt, or by a sign-in provider.

### Search and sharing

6. **Title and description.** Every public page has its own title and description in plain words, a language and a canonical address. Google sets no length limit. It cuts long ones to fit the screen, so put the important words first.
7. **Sharing preview.** `og:title`, `og:type`, `og:image` and `og:url` are present, and the image address is a full URL that opens.
8. **Tab icon.** The site has its own icon, not the framework's, and it is clear at 16 pixels on light and dark tabs.
9. **Sitemap and robots.txt.** The sitemap lists public pages only. `robots.txt` does not block the whole site, and no public page still has `noindex` from testing.

### Accessibility

10. **Text for images.** Images that carry meaning have a description. Decorative ones have `alt=""`. Buttons with only an icon have a name.
11. **Contrast and keyboard.** Text reaches 4.5:1, large text and control edges 3:1. Every control works with the keyboard and shows focus. Colour is never the only sign.

### Speed

12. **Images.** Sent near the size they are shown, in a modern format, with width and height set. Images below the first screen load late.
13. **Load speed.** Run Lighthouse or PageSpeed Insights on the main pages, for phone and computer, and report the numbers with the date. Good is LCP within 2.5 s, INP within 200 ms and CLS within 0.1 for at least 75% of real visits, with phone and computer counted separately. Lighthouse is a lab test: one run does not prove this, and it cannot measure real INP. Say which numbers come from real visitors.

### Quality

14. **Phones.** The page does not scroll sideways at 320 CSS pixels. Data tables, maps, diagrams and games may scroll inside their own area. Menus, forms and buttons work by touch. Name the real phones used, or say that none were.
15. **Missing pages.** An unknown address shows a helpful page with a way back, and returns status 404, not 200.
16. **Links.** No broken links, images or downloads, and no leftover `href="#"`.
17. **Forms.** Checked in the browser for quick help and again on the server. Errors appear beside the field. A test message really arrives.
18. **Spam.** Public forms have a limit on the server, plus a hidden trap field or a challenge where the risk calls for it.

### Results

19. **Analytics.** Visits and the main action are recorded, consent is respected, and the privacy policy names the tool. Having no analytics is a valid choice.
20. **One clear next step.** Each page has one main action, labelled with what it does, such as "Book a table".

### Useful commands

Run only what the project allows. `npx` downloads the tool, so ask first if the project does not already have it.

```bash
curl -sI http://example.com
```

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://example.com/no-such-page
```

The first Lighthouse command tests a simulated phone, the second a computer. Save the reports outside the project. On Windows, use your temporary folder.

```bash
npx lighthouse https://example.com --output=html --output-path=/tmp/lighthouse-phone.html
```

```bash
npx lighthouse https://example.com --preset=desktop --output=html --output-path=/tmp/lighthouse-computer.html
```

## How serious is it

| Level | Meaning | Examples |
|---|---|---|
| Blocker | Do not launch | Exposed secret, passwords stored as plain text, no HTTPS, personal data taken with no privacy policy, main form broken, `robots.txt` blocks everything |
| High | Fix before launch | Trackers load before a needed consent, page unusable on phones or by keyboard, open form with no spam limit |
| Medium | Fix in the first week | No sharing preview, very large images, no 404 page |
| Low | Later | Small wording and polish |

Judge by the real effect on this site. The examples are a guide, not a rule.

## Verdict and report

Use this report instead of the one in `SKILL.md`. Checks that do not apply stay in the table only.

1. **Verdict.** Use the first one that fits:
   - **Not ready:** a blocker is open.
   - **Not proven:** no blocker was found, but a check that could hide a Blocker or High problem was not run. Name it.
   - **Ready after fixes:** no blocker, but High items are open.
   - **Ready:** none of these.
2. **Table.** All 20 checks with result, evidence and fix.
3. **Blockers first,** each with the exact change needed.
4. **Changes made,** if fixing was allowed, and the check that was run again after each one.
5. **After launch.** Submit the sitemap, confirm analytics on the live address, look at a real sharing preview and watch for errors.

Sources, checked on 26 December 2026: [WCAG 2.2](https://www.w3.org/TR/WCAG22/) · [Web Vitals](https://web.dev/articles/vitals) · [Google on titles](https://developers.google.com/search/docs/appearance/title-link) and [descriptions](https://developers.google.com/search/docs/appearance/snippet) · [Open Graph](https://ogp.me/) · [Lighthouse](https://github.com/GoogleChrome/lighthouse)
