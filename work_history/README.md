# work_history

Each issue's processing is kept in one file per issue. The processing order is in [docs/issue-workflow/README.md](../docs/issue-workflow/README.md).

## Category codes

| Code | Issue category |
|---|---|
| `FEAT` | Feature |
| `FIX` | Bug fix |
| `REFACTOR` | Refactoring and improvement |
| `DATA` | Data patch |
| `DOCS` | Documentation |
| `CHORE` | Environment and settings |
| `RESEARCH` | Research |

The issue category is written only with these codes: uppercase in records, lowercase in commit messages and PR titles. It is not part of the branch name (the branch is created before the category is confirmed). GitHub issue labels use the same names.

## File name

`<4-digit issue number>-<English name>.md`. Example: `0012-search-sort.md`

## Writing rules

- **History accumulates.** When a step ends, add a new entry at the end of `## History`. Earlier entries stay as they are. If something earlier was wrong, add the correction as a new entry.
- **Header and pauses cells are filled once.** Only fill empty cells; filled values stay.
- **Times come from a command.** Write the output of `date '+%Y-%m-%d %H:%M'` as is.
- **Every pause is written.** Waiting for the user (bug reproduction, completion check, PR review, an answer to a question) and stopping for any other reason each get one row in the pauses table. When work starts again, fill that row's resume time.

## Mistake book

`work_history/mistakes.md` collects the mistakes the agent made. The retrospective adds to it; the retrospective and grading read it. When to write and the grading table are in the "Retrospective" section of [docs/issue-workflow/README.md](../docs/issue-workflow/README.md).

- Like the issue records, it belongs to each repository. It is not copied on install or update. The retrospective creates it the first time it adds an entry.
- **It accumulates.** New entries and "blocked" lines are added at the end. Earlier entries and lines are never changed. If something earlier was wrong, add a correcting line. When two sessions added entries with the same number, both are kept and the entries not yet on the default branch are renumbered before they are pushed (after 6 of the workflow).
- Entries are added by hand, without a script. Before committing, check the file with `scripts/work_history.sh check work_history/mistakes.md` (see below).

```markdown
# Mistake book

## <number>. <the mistake in one line>

- Situation: <the input and step at the time. Example: after 2. writing the evidence in the PR body>
- What was done: <what the agent actually did>
- What should have been done: <the right action>
- Source: <record file and history entry. Example: 0036-check-means.md after 5>
- Rule that prevents it: <the document location that prevented this mistake when it was added. "none" if there was none>

- <entry number> blocked: <document location> (#<issue number>)
```

Numbers start at 1 and go up. A "blocked" line is added when grading finds "blocked", at the end of the file, not between entries.

## Commands that create and edit

Records are created and edited with `scripts/work_history.sh`. Do not copy the format by hand. The editing commands find the file by issue number. Every command inserts the current time. Uses only bash and awk.

```bash
scripts/work_history.sh new    <number> <English name> "<issue title>" <issue url>   # create a record in the format below
scripts/work_history.sh append <number> "<part step. name>" <body file or ->       # add an entry at the end of the history
scripts/work_history.sh pause  <number> "<reason>"                                 # add a row to the pauses table
scripts/work_history.sh resume <number>                                            # fill the last pauses row with an empty resume time
scripts/work_history.sh set    <number> "<Category | Finished | PR>" <value>       # fill an empty header cell
scripts/work_history.sh check  <file>...                                           # check whole files for Hangul; changes nothing
```

- Tables are edited only inside the `## Pauses` section. Other tables in the history (the review verification table and so on) are not touched.
- `new` fails without changing anything if a record with the same number exists. The English name takes only lowercase letters, digits and `-`, the issue title only one line, and the issue url no spaces or `|`.
- `set` fails without changing a filled cell. `append` never changes earlier history.
- Each step gets its own entry. `append` fails without changing anything, and prints the title, when the title names more than one step: when the part before its first full stop (the whole title if it has none) has two step numbers joined by `-`, `–`, `~`, `,`, `·`, `&`, `/`, "and" or "to", such as `before 1-5.`, `before 7, 8.` or `DOCS 1 · after 1.`. A step number is a one- or two-digit number after a part name (`before`, `after` or a category code); the numbers joined to it count with or without their own part name. A title with one step number or none is accepted, and so is anything after the first full stop. Earlier entries are not read, so a record that already has such a title still takes new entries.
- Records are in English. Every command that writes text (`new`'s issue title, `append`'s step name and body, `pause`'s reason, `set`'s value) fails without changing anything when the text contains Hangul (syllables, jamo or compatibility jamo), and shows the line that has it. Other non-ASCII characters such as `→`, `·`, `—` and `≤` are allowed. The check matches UTF-8 bytes, so it works the same on macOS and Linux and with any locale.
- `check` runs the same test over whole files, for text written without the script (the mistake book, corrections made by hand). For each file with Hangul it prints `<file>:<line number>: <line>` for the first such line, and it fails if any file has Hangul or does not exist. It never changes a file. Earlier records written before this check may contain Hangul; they are not rewritten, so check only the files a commit changes.
- A body of `-` is read from standard input: `scripts/work_history.sh append 7 "after 1. Tests and checks pass" - <<'EOF'`
- A record in an older format (for example the earlier Korean headings) has no `## Pauses` section. `pause`, `resume` and `set` fail on it with "The record has no '## Pauses' section" and change nothing. `append` does not look at headings and still adds the entry at the end.

## Format

```markdown
# #<number> <issue title>

| Item | Value |
|---|---|
| Issue | <issue url> |
| Branch | issue/<number>-<English name> |
| Category | <category code. Filled in at `before 7`> |
| Started | <YYYY-MM-DD HH:MM> |
| Finished | <filled in at `after 6`> |
| PR | <filled in at `after 2`> |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|

## History

### <YYYY-MM-DD HH:MM> <part> <step number>. <step name>

<what was done in that step and the result>
```

`new` leaves the cells filled later (Category, Finished, PR) empty, like `| Finished | |`. `<...>` is a description, not text to copy.

History entry titles use the part and step names exactly as in the workflow documents, like `before 6. Brainstorming`, `FEAT 1. TDD`, `after 2. Commit · push · PR`.
