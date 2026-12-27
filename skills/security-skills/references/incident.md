# A leaked secret or a break-in

Stop the harm first. Tidy up later.

## A key or password leaked

1. **Replace it where it was made.** The owner makes a new key and turns off the old one in the provider's settings. Do this first: deleting it from a file does not make it safe. If a live system still uses the old key, put the new one in place first, then turn off the old one straight away.
2. **Check for misuse.** The owner looks at the provider's log and bill since the day it leaked.
3. **Take it out of the code.** Search with `git grep -l`, which shows file names only. Plain `grep` prints the key. You may open the file with your editing tool to change it. Do not repeat the value. Read that one value from an environment variable or a secret manager, and leave the other settings as they are. Add the file that holds it to `.gitignore`, and check that the file was not already in Git.
4. **Look for others.** Search the code and the history for more. Show names and places, never values.
5. **The Git history.** Once the old key is off, you usually do not need to rewrite it. Copies, forks and saved views can still hold it, and a rewrite affects everyone who works on the project. Do it only if the user asks. GitHub explains it in [Removing sensitive data from a repository](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository).
6. **Stop the next one.** Turn on secret scanning and push protection if the host offers them.

You can do steps 3 and 4. Steps 1, 2 and 6 need the owner's account, so give clear instructions and say that they are not done. Until step 1 is done, the leak is **open**, whatever the code looks like.

## Someone got in

1. Write down what was seen, when and where. Keep the logs. Do not wipe the machine yet.
2. Limit the damage: end sessions, turn off the affected accounts and keys, close the way in. Ask before each step that affects users.
3. Find the way in and fix it. A restored backup with the same fault will be broken into again.
4. Restore from a backup made before the break-in. Check it first.
5. If personal data may be involved, tell the user that notice rules with short deadlines can apply, and that they need legal advice for their place. Do not hide it.
6. Afterwards, write what happened, why, and what changes.
