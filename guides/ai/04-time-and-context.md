Previous: [Check the answer](03-check.md) · [All pages](README.md) · Next: [Build and fix software](05-software.md)

# <picture><source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/04-time-and-context-dark.svg"><img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/04-time-and-context-light.svg" alt="Time, cost and long chats"></picture>

Measure the time to a result you can use, and give the assistant only what it needs.

**On this page:** [What studies found](#what-studies-found) · [Count the right costs](#count-the-right-costs) · [Compare for yourself](#compare-for-yourself) · [Long chats](#long-chats) · [Move to another chat](#move-to-another-chat)

## What studies found

| Who | Result | What you can take from it |
|---|---|---|
| 453 professionals, short writing tasks, [published 2023](https://pubmed.ncbi.nlm.nih.gov/37440646/) | 40% less time and 18% higher quality on average with AI | Try it on writing tasks with a clear goal |
| 16 experienced programmers in projects they knew well, [early 2025](https://metr.org/blog/2025-07-10-early-2025-ai-experienced-os-dev-study/) | They took 19% **longer** with AI, and believed they were faster | Measure your own work. A feeling is not a measurement |
| Nearly 1,000 pupils in one school in Turkey, autumn 2023, [published 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12232635/) | After practising maths with open AI help, pupils scored 17% lower on an exam without AI than pupils who had practised without AI. With a version that gave guided hints, there was no clear difference from that group | Test what you learned with the chat closed |

The authors of the programmer study now mark it as out of date. Their [update of February 2026](https://metr.org/blog/2026-02-24-uplift-update/) says that AI probably helps more than before, and that their newer numbers are weak evidence. Do not use it to rank the tools of today.

These studies had different people and tasks. Do not mix the percentages.

## Count the right costs

A token can be part of a word, a sign or a longer piece. The number [depends on the model and the language](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens). A rule of thumb for English can be wrong for other languages and for code.

- **Input** is your text, the earlier chat, files and tool results.
- **Output** is what it writes. Some providers count thinking or saved input separately.
- **With a subscription,** look at your own limits. A shorter answer does not promise one more message.
- **With an API,** look at the present prices, tool fees and units.

**Example with invented prices.** Input costs $2 per million tokens and output $8 per million. Then 12,000 tokens in cost $0.024, and 1,000 tokens out cost $0.008. Together that is **$0.032**. Ten equal runs cost $0.32.

## Compare for yourself

Take three pairs of similar tasks. Change which way you start with. Decide first what "good enough" means.

| Task | By hand | With AI: ask and wait | With AI: check and repair | With AI: total | Result |
|---|---:|---:|---:|---:|---|
| Announcement | 12 min | 3 min | 4 min | 7 min | Both good. 5 minutes saved |
| Code change | 20 min | 6 min | 18 min | 24 min | Both good. 4 minutes lost |
| Your task | | | | | |

The numbers are invented. A result that fails your check is not finished.

**Ways to waste less:**

- Send the first real error with the lines around it, not the whole log.
- Ask for one draft before you ask for ten.
- Ask only for the changed part when the rest is settled.
- Use a calculator for a simple sum.
- Never leave out a needed test or source to save tokens.

## Long chats

Stay in one chat while the task and its facts stay the same. Start a new one when the subject changes, when old rules keep coming back, or when you want a fresh look. A new chat can still use what the product remembers about you, so check its memory setting.

A [2024 study](https://aclanthology.org/2024.tacl-1.9/) found that the models it tested often missed facts in the **middle** of a long text. Newer models differ. So name the file, version, section and question. For a long document, ask for a table with page numbers before you ask for a summary.

## Move to another chat

Copy this, fill it in, and attach the files.

```text
Goal and reader:
Stage: planning / drafting / editing / checking
Files that count, with version and date:
Decisions made:
Decisions replaced:
Limits, and what needs my yes:
Done, and how it was checked:
Still to check:
Next step, and what good looks like:
```

**Example:** "Continue the plan for the library app. Use plan 3, pages 4 to 7. The old name in plan 2 is replaced. Payments are only pretend. Look at the booking part only. Change no code. Report contradictions with page numbers."

Before you send it, remove passwords and private data, and check that the latest decisions are in it. A file name does not bring the file along.

---

Previous: [Check the answer](03-check.md) · [All pages](README.md) · Next: [Build and fix software](05-software.md)
