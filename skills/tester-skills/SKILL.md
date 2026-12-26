---
name: tester-skills
description: "Use before running any test, check or package script, even when the request only says to run them, because a test script can write to live data. Also use when code, a page or an app needs testing, a bug must be reproduced, a fix must be proven, tests must be written, or someone asks if something works, passes, or is ready to release or launch, including a website launch audit. Not for explaining code."
license: MIT
---

# Tester Skills

A result counts only if you ran the check and saw it. Everything else is reported as not known.

## Pick the path

| Request | What to do | May you change project files? |
|---|---|---|
| Run the tests | Run what was named and report | No |
| Test this, is it ready | [Test against the rules](#test-against-the-rules) | No, unless asked for tests |
| Reproduce a bug | Step 1 of [Prove a fix](#prove-a-fix). Report the cause if you see it, then stop | No |
| Fix a bug, or prove a fix | [Prove a fix](#prove-a-fix) | Yes, for that bug |
| Is this website ready to launch | [references/website-launch-audit.md](references/website-launch-audit.md) | No, unless asked to fix |
| Click through the app | [references/browser-checks.md](references/browser-checks.md) | No |

Temporary copies, screenshots and reports are fine on every path. Keep them outside the project, say where they are, and remove copies of real data at the end.

If the user limits the work ("only unit tests", "no new files"), that limit wins. Name what it leaves untested in one line.

## Before you run anything

1. **Read each script before you start it.** Look for what it writes, sends, deletes or charges.
2. **Find where the data goes.** Follow the default path, address or database name. If it is live, shared or unknown, do not run the script like that. Point it to a made-up file or a test service. If you cannot keep it away from live data, do not run it, and mark the check BLOCKED. Copy real data only when the check needs it.
3. **Use made-up data.** No real customers, passwords or cards. Never make a real payment or message a real customer. A marked test message to an address the owner controls is fine after a yes.
4. **Find the rules**, if you must judge whether something works or is ready. Look for acceptance rules, an issue, a specification or existing tests. If there are none, write the rules you assume and label them as assumed. If the main one is unclear, ask: "Which journey must work before release?"
5. **Ask first** before you install a tool. Also ask before you do any of these on a live service: send something, change data, sign in, or run a load test. Opening the public pages of a site the user asked you to check is fine.

## Test against the rules

1. Write one line per rule and pick the cheapest check that could prove it wrong.

   | Question | Check |
   |---|---|
   | Is a calculation or a decision right? | Unit test |
   | Do two parts agree, such as code and a database? | Integration test |
   | Can a person finish the journey? | Browser or device test |
   | Can everyone use it? | Automated accessibility scan, then keyboard by hand |
   | Is it fast enough? | A measurement, with the device and network named |

2. For each rule, try the normal case, the exact limit, one step on each side of it, and input that must be refused. Add empty, very long, repeated and interrupted use where they can happen.
3. Run the existing tests first. Then look at what they never touch. Passing tests prove only what they check.
4. Work out the expected value from the rule, not from the code.
5. If a test fails, run it again alone. If the result changes between runs, mark it FAIL with the note "unstable: passed N of M runs", and look for the cause.

## Prove a fix

1. Reproduce the bug with a check that fails for the reported reason. Keep the output.
2. Fix the cause with the smallest change.
3. Run the same check and see it pass.
4. Run the rest of the related tests.
5. Keep the check in the project's test suite, with a case on each side of the limit.

If the fix is already in the code, run the check on the old version in a separate copy of the project, then on the current one. Never undo the user's changes in place. If you cannot get the old version, report that the check passes now and was not seen to fail.

If you cannot reproduce the bug, say what you tried. Do not change code on a guess and call it fixed. Report other faults you find and leave them alone.

## Result words

Use exactly one for every check:

| Result | Meaning |
|---|---|
| PASS | It ran, and the result matched the rule |
| FAIL | It ran, and the result did not match |
| BLOCKED | It could not run. Name what is missing |
| SKIPPED | It was left out on purpose. Give the reason |
| NOT TESTED | The check should be done, but nobody ran it. The result is not known |

If a rule is about what a file, page or setting contains, reading it is the check. If it is about what the software does, run it.

A missing browser, device, account or service is BLOCKED, not FAIL. One blocked check does not hide the others: report every result you have. A script that exits without checking anything is not a PASS for the thing it is named after.

## Report

1. **Answer.** The first sentence answers the question: ready, not ready, fixed, or how many passed.
2. **Results table.** Check, expected, seen, result.
3. **Failures.** For each: the steps, the input, expected and seen, the file and line if known, and how bad it is for the person using it.
4. **Not proven.** Every BLOCKED, SKIPPED and NOT TESTED item, and what is needed to run it.
5. **How it ran.** The commands, the versions that matter, and where test data was written. Say if live data was untouched, and how you know.

Call something ready only when every important rule is PASS. Leave out rules that do not apply. For a small request, such as "run the unit tests", the answer and one short list are enough.

## When you feel like skipping a step

| Thought | What to do |
|---|---|
| "The change is tiny" | Run the check that covers it. Small changes break limits. |
| "The tests pass, so it works" | Compare them with the rules. Name the rules with no test. |
| "I can see from the code that it works" | Reading does not prove behaviour. Run it, or write NOT TESTED. |
| "The test is wrong, I will change the expected value" | Change it only if the rule says so, and tell the user. |
| "It is only one order in the live file" | Stop. Use a made-up file. |
