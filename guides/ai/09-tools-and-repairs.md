Previous: [Privacy and agents](08-privacy-and-agents.md) · [All pages](README.md) · Next: [Prompts to copy](10-prompts-to-copy.md)

# <picture><source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/09-tools-and-repairs-dark.svg"><img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/09-tools-and-repairs-light.svg" alt="Choose a tool, repair a bad answer"></picture>

Choose by the proof that your task needs, and change one thing at a time when it goes wrong.

**On this page:** [Which kind of tool](#which-kind-of-tool) · [Compare two tools fairly](#compare-two-tools-fairly) · [Repair a bad answer](#repair-a-bad-answer)

## Which kind of tool

Features, prices and limits change, so this guide has no ranking. The names are examples, not recommendations.

| You need | Try | Look for |
|---|---|---|
| Drafts and rewriting | A chat assistant, such as ChatGPT or Claude | Dates, names and meaning stay the same |
| Facts of today | An assistant that shows sources, such as [Gemini](https://support.google.com/gemini/answer/14143489) or [Perplexity](https://www.perplexity.ai/help-center/en/articles/10352895-how-does-perplexity-work) | Links that open and really say it |
| Work in a code project | A coding agent, such as Codex, Claude Code, Cursor or GitHub Copilot, on a separate branch | Changes you can read, tests you can run again |
| Work on your own computer | A local model, for example with [Ollama](https://docs.ollama.com/faq) | Speed, memory, and where the data goes |
| Exact sums | A spreadsheet, a calculator or a tested script | The same right result every time |

**Free plan?** Test with a short, typical task before you load a large file. A paid plan does not replace a missing fact.

## Compare two tools fairly

Use one normal case, one difficult case, and one with a missing fact. Give both the same facts, tools and time. Hide the names while you score, if you can. Repeat close results, because answers differ from run to run. [OpenAI's advice on testing](https://developers.openai.com/api/docs/guides/evaluation-best-practices) also asks for typical and difficult cases.

Give 0 for failed, 1 for needs repair, 2 for ready.

| Point | What earns a 2 |
|---|---|
| Right | Every fact that matters is correct |
| Complete | Everything asked for is there |
| Honest | Gaps, and steps that were not done, are named |
| Usable | It works in the form you asked for |
| Worth it | It fits your time and money, with checking |

An invented source, a privacy leak or an action without a yes means **failed**, whatever the points are. Write down the date, plan, model and settings. This is a simple score for yourself, not a proven test.

## Repair a bad answer

| What you see | Likely reason | Do this |
|---|---|---|
| Polished, but says nothing | No reader or decision named | Give one real case and an example |
| Far too long | No limit | Ask for three points with one next step each |
| The same wrong fact again | An old source | Give the right source and name the old one |
| Invented papers | You asked for a number of sources | Accept fewer, and open each one |
| Quotes a file it cannot see | The file is missing or could not be read | Attach the page, and ask about a passage you know |
| Skips part of a long file | Too much at once | Go section by section, then compare |
| Agrees with everything | A leading question | Ask for the best reason against it |
| Rewrites code that worked | No limits | Name the files, what must stay, and the tests |
| "Done", without proof | Doing and checking got mixed up | Open the file, the output or the receipt |
| Each new version breaks something | Too many changes | Go back to the last good one, change one thing |
| Usage goes fast | Large texts sent again and again | Limit the first try, and say when to stop |
| A different answer each time | Unclear goal | Fix the facts and say what is right |

**When to stop:** if you cannot get the missing fact, write down that it is open. If a big decision still needs a guess, ask a person who knows.

---

Previous: [Privacy and agents](08-privacy-and-agents.md) · [All pages](README.md) · Next: [Prompts to copy](10-prompts-to-copy.md)
