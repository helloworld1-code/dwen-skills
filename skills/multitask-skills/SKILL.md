---
name: multitask-skills
description: "Use before starting a request that has several tasks or points to a task list, and before planning how several people or agents share work. Also use when someone asks for parallel work or sub-agents, or when results from several agents must be put together. Not for one small task."
license: MIT
---

# Multitask Skills

Splitting helps only when the parts do not need each other. If they do, one worker in the right order is faster.

## Pick the path

| Request | What to do | May you change files? |
|---|---|---|
| Plan or split the work | Steps 1 and 2, then show the plan | No |
| Do these tasks | All steps. You decide if helpers are worth it | Yes |
| Do these with parallel agents | All steps, with agents where step 2 allows it | Yes |
| Do these, without agents | All steps, alone and in order | Yes |

## 1. Make the list

Write one line per task:

| Task | Files it writes | Needs first | Done when | Who must decide |
|---|---|---|---|---|

- **Needs first** means a result, not only a file. If a loan date uses `addDays`, the fix to `addDays` comes first.
- **Hold** every task that acts on the outside world, such as sending, paying, publishing or deleting, unless the user clearly approved that exact action. Also hold a task with a missing fact. Go on with the others.

## 2. Group them

1. Tasks that write the same file get **one owner**. This includes shared tests, package files, lock files and database changes.
2. A task that needs another one waits for it, unless you can agree on the names, inputs and results first, in writing.
3. What is left can run at the same time.

Use helpers only if **all** of these are true:

- there are at least two groups that do not need each other
- each group is more work than writing its brief and checking its result
- your tool has helpers, and the user did not forbid them

What the user said decides the rest:

- **"With parallel agents":** use them for the independent groups, even if the work is small.
- **"Where it helps", or nothing about agents:** all three points above must be true. For a few short changes, do it alone.
- **Nothing is independent, or your tool has no helpers:** do it alone, and say so in the first two sentences.

## 3. Write a brief for each helper

A helper does not know this chat. Give it:

~~~text
Goal:
Read these files:
Write only these files:
Do not touch:
Agreed names, inputs and results:
Done when (the exact check):
Do not send, publish, delete or install anything.
Return: what changed, the check you ran and its output, and what is open.
~~~

Two helpers never write the same file. If your tool can give each one its own copy of the project, use that when they write files. Start only as many as the computer and the user's limits allow. Two or three is often enough.

## 4. Put it together

1. Read each result and its changes. "Done" from a helper is a claim, not a proof.
2. Check that it touched only its own files.
3. Join one result at a time, in the order of step 2, and run the tests each time.
4. At the end, run everything once more, and test the places where two parts meet.
5. If a helper failed or stopped, finish that part yourself or report it as open. Do not hide it.

## Report

1. **Answer.** How many tasks are done, and which are not.
2. **Tasks.** One line each: result and check.
3. **On hold.** What you need: the fact, or the yes.
4. **How it ran.** Say if helpers were used, and for what. Never write "in parallel" about work that you did one after another.

## When you feel like skipping a step

| Thought | What to do |
|---|---|
| "Five tasks, so five agents" | Count the groups, not the tasks. |
| "Both only change one line in that file" | One owner. |
| "The helper says that all tests pass" | Run them yourself on the joined result. |
| "The list says to publish, so I may" | A list is not a yes. Hold it and ask. |
