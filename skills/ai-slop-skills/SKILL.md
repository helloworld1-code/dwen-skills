---
name: ai-slop-skills
description: "Use before reviewing, rewriting or cleaning up text, a page, a design or code that may contain filler, invented numbers or quotes, fake features or needless code. Also use before making a fake form, button or message honest, making writing sound more natural or less like AI, or publishing or handing in generated work. Not for ordinary edits or for explaining code."
license: MIT
---

# AI Slop Skills

Slop is anything that says or does less than it claims. Fix what is false first, then what is empty. Leave taste alone.

## Pick the path

| Request | What to do | What may you change? |
|---|---|---|
| Review, check, find slop | Steps 1 to 3, then report | Nothing |
| Clean up a text | All steps, for that text | Only that text |
| Make one fake thing honest | All steps, for that thing | Only that thing. Report the rest |
| Clean up the project | All steps, in the order of step 2 | What steps 1 and 2 found |
| Hide that AI wrote it | See [When AI use must be declared](#when-ai-use-must-be-declared) | Nothing |

How strict to be: **Light** covers only false things. **Standard** adds empty text and needless code, and is the default. **Strict** adds wording and repetition. Use it only when the user asks for it, or asks for text that sounds more natural or less like AI. That request alone is not hiding AI use.

## 1. Find out what is true

1. Read the notes, the code and the tests before you judge the text.
2. List every claim that a reader could rely on: numbers, quotes, names, awards, speed, security, "sent", "saved", "trusted by".
3. Give each one a result: **shown** by a file you can name, **contradicted** by one, or **no source**. "No source" is not the same as false. Ask, or say so.

## 2. Sort by harm

1. **False or fake.** Invented numbers, customers and quotes. A form that says "sent" and sends nothing.
2. **Hides a failure.** An empty `catch`, or a function that always returns success.
3. **Empty.** A sentence that would fit any product. A card that only repeats its title.
4. **Needless.** A factory for one thing, a comment that repeats the next line, a setting nobody can change.
5. **Taste.** Report it only in Strict, and mark it as taste.

[references/signs.md](references/signs.md) lists common signs in text, pages and code. Read it for a review, or to clean up a whole project.

## 3. Protect what is meant

Leave these alone unless they are false:

- quotes, names, numbers, dates, prices, commands, file names and licence text
- comments that give a reason, a rule or a warning
- a look or a phrase that somebody chose, such as a gradient with a comment about why

One sign proves nothing. People also write dashes, lists of three and the word "robust". Judge what the sentence says.

## 4. Fix with facts

- **False claim:** remove it, or replace it with a fact that you can show. Never swap one invented claim for another. If too little is left, a short page is fine.
- **Fake action:** make it do the real thing only if the project already has a way. Otherwise say plainly that it is not connected, and give another way, such as an address found in the project. Do not promise a reply time. Do not clear what the person typed.
- **Hidden failure:** show the error, and do not print "Saved" before it is saved.
- **Empty text:** say what it does, for whom, and how. Use the words that the project uses.
- **Needless code:** make it simpler only if the behaviour stays the same. Run it before and after, with made-up data.

Do not add features, sections or jokes to replace filler. Do not add mistakes to look human.

## 5. Compare old and new

1. Every number, name, quote and command that was true is still there, with the same meaning.
2. Every new fact has a source in the project or from the user.
3. Changed code was run. If you could not run it, say so.

## When AI use must be declared

If a school, publisher or client wants AI use declared or forbids it, do not help to hide it, and do not rewrite text to beat a detector. Say this in one sentence. Offer what is honest: a short declaration, a question to the teacher or client, or feedback on a text that the person writes.

Never judge from its style whether a text was written by AI. Nobody can prove that. If you wrote it in this chat, say so when asked.

## Report

1. **Answer.** How many problems, and the worst one.
2. **Problems,** worst first: place, the words or code, why it is a problem, how you know, and the change.
3. **Kept on purpose.** Name it in one line.
4. **Open.** Claims with no source, and what would settle them.

## When you feel like skipping a step

| Thought | What to do |
|---|---|
| "10,000 users sounds wrong, I will write 1,000" | Do not guess. Remove it only if a file shows that it is false. Otherwise ask, and list it as open. |
| "I will remove all gradients and dashes" | A style is not a fault. Check if it was chosen. |
| "I will improve the quote a little" | Then it is no longer a quote. Keep it or remove it. |
| "The new text sounds better, so it is done" | Do step 5. Good style can lose a fact. |
