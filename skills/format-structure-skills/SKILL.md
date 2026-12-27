---
name: format-structure-skills
description: "Use before moving, renaming, splitting, adding or formatting any file in a project, even one file, because imports, scripts and public paths can break. Also use before adding a component, page or module that must match an existing project, and before tidying or reorganising folders. Not for fixing a bug in one place or for explaining code."
license: MIT
---

# Format Structure Skills

The project already has rules. Find them and follow them. A move is finished when nothing still points to the old place.

## Pick the path

| Request | What to do | What may you change? |
|---|---|---|
| Add a file, component or page | [Add](#add) | The new files, and the list that has to name them |
| Format a file | [Format](#format) | Only the files named |
| Move, rename or split | [Move](#move) | The file, and everything that points to it |
| Reorganise or tidy the project | [Reorganise](#reorganise) | Nothing, until the user agrees to a map |
| Start a new project | Use the standard layout of its framework, from its documentation | The new project |

## Find the rules first

1. Read the settings: `.editorconfig`, the formatter, the linter, the `package.json` or its equal, and any contributing guide.
2. Open the two closest neighbours of the file. Copy their naming, folder, export style, test place and line style.
3. If the settings and the files disagree, follow the settings for new files. Tell the user, and leave old files alone.

## Add

1. Put the file where its neighbours are, with the same kind of name.
2. Add it to the index or list only if its neighbours are there.
3. Use the helpers that the neighbours use, such as one that makes text safe.
4. Add a test if the neighbours have one, and run all tests.

Do not add a package, a folder level or a new pattern for one file.

## Format

1. Use the project's own formatter, in the project's version, on the named files only. Do not install one without a yes.
2. If it cannot run, follow its settings by hand. Say that the formatter did not check the result.
3. Change layout only. Do not rename, reorder logic or fix bugs in the same step. Report bugs that you see.
4. Run the tests, and look at the list of changed files.

## Move

1. **Find every pointer before you move.** Search the whole project for each of these:

   | Search for | Because |
   |---|---|
   | The file name without its ending | Imports often leave the ending out |
   | The folder name alone, such as `utils` | A path can be put together while the program runs: `` `../${folder}/money.js` `` |
   | `import(`, `require(`, `readFile`, `glob` | They can load files by a path that a search for the name does not find |
   | Settings: package exports, build, test, lint, CI, server routes | They name files as text |
   | Documentation and scripts | People follow them |

2. **Protect the public names.** What others import, link to or download must keep working. Point the old public name to the new place.
3. **Move, do not copy.** Use `git mv`, and leave no second copy. If you are not allowed to remove the old file, say so first in your report: the move is not finished.
4. **Update every pointer.** A folder setting that is built while the program runs needs care: after the move, does its default still find the file?
5. **Check everything that touches the path**, not only the tests: the build, and each script from the search. Read a script before you run it. Do not run one that publishes, sends, deletes or writes live data. Tests can pass while a script is broken. If you did not run one, name it as not checked.
6. Search for the old path again. Explain each result that is left.

## Reorganise

1. Ask what hurts, or name it yourself with an example: files that are hard to find, two places for one thing, a folder with everything in it.
2. If nothing hurts, say that the structure is fine and stop. That is a good result.
3. Show a map and wait for a yes:

   | From | To | Why | What points to it | Risk for others |
   |---|---|---|---|---|

4. Say how to undo it. Work on a branch or after a commit.
5. After the yes, move one group at a time with the steps in [Move](#move). Test after each group.

Do not format old files on the way. It hides the moves.

## Report

1. **Answer.** What was added, formatted or moved, or that nothing should move.
2. **Pointers.** What was updated, and what was left on purpose.
3. **Checks.** The commands you ran and what they showed, and what you could not run.
4. **Seen, not changed.** Other problems, in one line each.

## When you feel like skipping a step

| Thought | What to do |
|---|---|
| "The tests pass, so the move is done" | Check the scripts too, as in step 5, and search for the old path. |
| "I know a better structure" | Follow this one. Suggest yours once, in the report. |
| "While I am here, I will tidy the rest" | Only the named files. Report the rest. |
| "I will keep the old file, to be safe" | Two copies drift apart. Point the old public name to the new file. |
