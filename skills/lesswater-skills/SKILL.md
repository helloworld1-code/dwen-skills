---
name: lesswater-skills
description: "Use before any work when the request asks for little usage, few tokens, low cost, or something quick, cheap or short, even for a small fix or question, and when someone is almost out of usage or asks how much was saved. Also use before opening a log, bundle or data file, or when a chat has become long or keeps repeating itself. Not for ordinary small tasks where nobody mentions usage."
license: MIT
---

# Lesswater Skills

Save on reading, repeating and talking. Never save on the check that shows the work is right.

## Pick a mode

Pick the smallest mode that fits. The user's choice wins. Name the mode only if the user asked for one.

| Mode | For | Reading | Checking |
|---|---|---|---|
| **Eco** | One clear change in one place | The lines you change, and who uses them | The one check that fails if you are wrong |
| **Balanced** | A bug, or a change in a few files | The files on the path of the problem | The tests for that part, and one case at the limit |
| **Deep** | Money, safety, lost data, a release, an unclear cause | All that matters for the decision | Everything important |

Go one mode up when a check fails, when the cause is not clear, or when a mistake would cost more than the reading. Say so in one line.

## Read less

1. **List before you read.** Look at file names and sizes. Skip built files, packages, logs and data unless the question is about them.
2. **Leave large files out of every search.** One wide search can print a whole log. Name the folder, and limit the results:

   ```bash
   git grep -n --untracked "rate" -- src tests
   ```

   Check the folder names first. A wrong name gives no result and no error.

3. **For a log, ask for the errors first,** with a limit on the count and the line length. The first real error is usually the cause. The last lines are usually the result.

   ```bash
   LC_ALL=C grep -a -n -i -m 20 -E "error|fail" build.log | LC_ALL=C cut -c1-300
   ```

   If this finds nothing, look at the last 40 lines. Then read a few lines around the first error, not the file.
4. **Do not read twice.** If you have seen a file and nothing changed it, use what you know.
5. **Keep test output short.** Show the totals and every failure. Never cut away a failure or a warning.

## Do less, not worse

- Make the change that was asked. Report other problems in one line each.
- Send independent commands together.
- Do not start helper agents to save usage. Each one has to read everything again.
- If two tries fail for the same reason, stop and rethink. Do not repeat them.

## Always do these, in every mode

1. Read the lines that you change.
2. Look for others that use them.
3. **Run the check.** A test that takes a second costs less than a wrong answer. Run it even when the user says that usage is almost gone.
4. If you skipped or could not run a check, say which one.

If the user clearly says "do not run the tests", follow that, and say what is not proven.

## Say less

Start with the answer. Give the place, the change and the check. Leave out the plan, the repeated question and the file that did not change. Keep warnings, failures and anything the user must decide.

## Saved how much?

Give a number only if it was measured. You cannot see what the other way would have cost.

- **No measurement:** say "I have no measurement", and then what you left out, such as "I did not read the 2 MB log". Do not give an estimate or a percentage.
- **To measure:** run the same task both ways, on the same project and model, at least three times each. Compare the middle values that the tool reports, and check that both results are right.
- **Water and energy:** say nothing about litres or power unless the provider publishes a figure for this exact use.

## A long chat

Suggest a new chat when the subject changes, or when old decisions keep coming back. Write a short handover first: the goal, the files that count, decisions made, decisions replaced, what was checked, and the next step. Leave out secrets.

## When you feel like skipping a step

| Thought | What to do |
|---|---|
| "Usage is almost gone, so I skip the test" | Skip talking, not testing. |
| "It is one number, nothing can break" | A number has users. Look for them and run the check. |
| "I saved about 80%" | You did not measure it. Say what you left out. |
| "I will read everything, to be sure" | Start at the problem and follow it. |
