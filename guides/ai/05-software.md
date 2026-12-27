Previous: [Time, cost and long chats](04-time-and-context.md) · [All pages](README.md) · Next: [Study and research](06-study-and-research.md)

# <picture><source media="(prefers-color-scheme: dark)" srcset="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/05-software-dark.svg"><img src="https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ai/05-software-light.svg" alt="Build and fix software"></picture>

AI helps most with code when you can tell if the change is right.

**On this page:** [Example: one tap too many](#example-one-tap-too-many) · [Ask for help with an error](#ask-for-help-with-an-error)

Write down what a user should see before you ask for code. Keep a copy that you can go back to, for example a Git commit. Try things away from the live version. GitHub's advice for code made by AI starts with [running the tests and checks](https://docs.github.com/en/copilot/tutorials/review-ai-generated-code), and also warns of invented packages and removed tests.

## Example: one tap too many

A library app makes two bookings when someone taps **Reserve** twice.

**The first request**

> A member can tap Reserve twice while the first request is still running. Expected: one booking. Look at the form and at the server code that saves bookings. Explain the likely cause, and the smallest test that shows it. Use invented data. Do not change files yet.

**Give it** the code, the versions, the exact steps, what you expected and what you saw. Add the error with private parts removed.

**Think about the proposal.** Turning the button off while the request runs helps on the screen. But what if the booking is saved and the answer gets lost on the way? The app tries again, and there are two. So ask how the server knows that it is the same booking. And a member must still be able to make a new booking later.

| Test | What you should see |
|---|---|
| One tap | One booking and one message |
| Two fast taps | One booking |
| The answer gets lost and the app tries again | The first booking, not a second one |
| It fails before saving | A clear error, and a way to try again |
| The member books again on purpose | A new booking, if the rules allow it |

**The second request, when you agree with the plan**

> Make the smallest change that fixes this. Leave my other changes alone. Ask before you change the database or add a package. Show the changed files, the tests you really ran, what they showed, what is still a risk, and how to undo it.

**Read the proof.** A green button on the screen does not prove how many bookings are in the database. Look at both. Say **passed** only when a check ran and showed the right thing, **blocked** when something stopped it, and **not tested** when nothing ran.

## Ask for help with an error

```text
System and versions:
Last time it worked:
Smallest steps that show it:
Expected:
What happens:
First real error, with the lines around it:
What I tried:
What may be changed:
```

Ask for one test that tells the two most likely causes apart. Before you run a command, ask which folder and files it touches, if it uses the internet, and how to undo it. Do not run a command that deletes things and that you cannot explain. Never paste a password or key.

[Cursor](https://cursor.com/blog/agent-best-practices) and [OpenAI](https://learn.chatgpt.com/docs/prompting) have pages about working with coding agents. The [skills](../../skills/README.md) in this repository, such as Tester and Security, give an agent these habits.

---

Previous: [Time, cost and long chats](04-time-and-context.md) · [All pages](README.md) · Next: [Study and research](06-study-and-research.md)
