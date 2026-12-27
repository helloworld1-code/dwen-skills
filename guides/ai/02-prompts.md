Previous: [Start in five minutes](01-start.md) · [All pages](README.md) · Next: [Check the answer](03-check.md)

# <picture><source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/02-prompts-dark.svg"><img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/02-prompts-light.svg" alt="Write a useful prompt"></picture>

Say what you need in one sentence, then add only what changes the result.

**On this page:** [The parts](#the-parts) · [As short as the risk allows](#as-short-as-the-risk-allows) · [Show an example](#show-an-example) · [Correct the smallest error](#correct-the-smallest-error)

## The parts

Both [OpenAI](https://help.openai.com/en/articles/10032626-prompt-engineering-best-practices-for-chatgpt) and [Anthropic](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) advise clear and specific requests. Add a part when it helps, not because it is in this table.

| Part | Weak | Better |
|---|---|---|
| Result | Help with this | List the decisions and deadlines |
| Reader | Explain it well | Explain it to someone who has never used a spreadsheet |
| Facts | Use your knowledge | Use the attached minutes, pages 2 to 4 |
| Limits | Be accurate | Write "nobody yet" when no person is named |
| Form | Make it organised | A table with decision, person, date and page |
| Check | Double-check it | Next to each date, quote the sentence it came from |

## As short as the risk allows

**A simple change**

> Shorten this email to 80 words. Keep every date and amount. [email]

**A choice that is not clear**

> Compare [A] and [B] for [use] on [device]. My budget is [amount] a month. Keep requirements apart from wishes. Tell me which missing fact could change the choice.

**A larger job**

> First name the decision, the missing facts, and the steps that would be hard to undo. Then make the smallest useful draft. Ask before you send, publish, buy or delete anything. End with a list of the checks you really did.

"You are the world's best expert" adds no facts. A role helps when it gives a real point of view, such as "check this application against the attached list of requirements".

## Show an example

A request without examples is called **zero-shot**. A request with a few pairs of input and answer is called **few-shot**. Add a difficult case when two lines look alike but need different answers.

> Mark each line as confirmed, proposed or unknown. Keep the words of the source.
>
> "The committee approved 10 October." is confirmed.
> "Could we meet on Saturday?" is proposed.
> "The room was discussed." is unknown.
>
> Now mark: "We are waiting for Room 3 to be approved."

For the question "what was suggested?" the answer is **proposed**. For the question "which room is confirmed?" the answer is **unknown**. The sentence is the same. So say what the column means before you add more examples.

## Correct the smallest error

Use three words: **keep, change, check**.

> Keep the first two paragraphs. In paragraph three, change "required" to "recommended", because the notice gives people a choice. Check the rest for words that suggest a penalty. Return only the new paragraph and anything still open.

If the same error comes back after two corrections, look for a contradiction in your facts or instructions. A new try cannot supply a fact that you never gave.

Ready-made requests are on the page [Prompts to copy](10-prompts-to-copy.md).

---

Previous: [Start in five minutes](01-start.md) · [All pages](README.md) · Next: [Check the answer](03-check.md)
