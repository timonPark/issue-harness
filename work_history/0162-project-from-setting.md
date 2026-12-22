# #162 Read the GitHub project from the setting in project-status.sh

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/162 |
| Branch | issue/162-project-from-setting |
| Category | REFACTOR |
| Started | 2026-12-23 08:07 |
| Finished | 2026-12-23 08:40 |
| PR | https://github.com/timonPark/issue-harness/pull/163 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-23 08:28 | after 3. Waiting for PR review of #163 (main) and #164 (ko) | 2026-12-23 08:36 |

## History

### 2026-12-23 08:07 before 1. Receive the issue identifier

#162, handed to this session with the instruction to process it; sub-issue of epic #161, registered from candidate 1 of the structure review of 2026-12-22.

### 2026-12-23 08:07 before 2. Read the issue

Read #162 with `gh issue view 162 --json title,body,labels,milestone,blockedBy,comments` and the whole of epic #161 with `gh issue view 161`. Label REFACTOR, parent epic #161 (its only sub-issue), no milestone, no blockers, no comments, OPEN.

### 2026-12-23 08:07 before 3. Create the branch

No earlier work for 162: no worktree, no branch and no record on `origin/main` with this number. Branch `issue/162-project-from-setting` from `origin/main` (bb97d7f) in `../issue-workflow-162-project-from-setting`. Original folder: the repository folder, on main.

### 2026-12-23 08:07 before 4. Go into the worktree

Every later command runs in the worktree. Worktree setup setting: `none`.

### 2026-12-23 08:07 before 5. Create the record · mark in progress

Record created. GitHub project setting: `none`, so `scripts/project-status.sh` is not called for #162 or the epic.

### 2026-12-23 08:09 before 6. Brainstorming

Read: `scripts/project-status.sh`, `scripts/tests/issue-graph.test.sh` (fake `gh` on `PATH`), `scripts/work_history.sh` (finds its folder with `BASH_SOURCE`), `README.md` ("What's inside", install step 3, update step 2), `CLAUDE-snippet.md` (settings table), `CLAUDE.md`, the "GitHub project" section of `docs/issue-workflow/README.md`, epic #161, and the same files on `origin/ko`. Glossary and decision records: both settings `none`.

- Now: the script stops with "Fill in OWNER and PROJECT_NUMBER" until its two values are filled; then every `gh project` call gets them. `README.md:168` and `README.md:177` (and the same lines of the four translations) tell the user to fill them, and to fill them again after every update. Only `bash -n` checks the script.
- What to make: the script reads owner and number from the first "GitHub project" row with a project url in the `CLAUDE.md` beside its own `scripts/` folder; exit 2 before any `gh` call when it cannot; `scripts/tests/project-status.test.sh`; install step 3, update step 2 and "What's inside" in the five READMEs; the "GitHub project" row of `CLAUDE-snippet.md`; the "Run and check" setting of `CLAUDE.md`. The same on `ko` with its own row name and word for none. Outputs in the issue: none.
- What not to make: a fallback (values in the script, environment variables, arguments), reading imported files or other settings, a shared helper file for the tests, changes to fields, statuses, views, diagrams (no step or flow changes) or `docs/issue-workflow/` (its "GitHub project" section already says "the GitHub project from the settings").
- Done criteria: the twelve in the issue.
- Means of verification: all on this machine. The new test runs copies of the script in temporary folders with their own `CLAUDE.md` and a fake `gh` that logs every call; the tests of what the three commands write are run first on the script before the change with its two values filled, in a copy outside the repository. `scripts/project-status.sh 1 done` in the worktree for the `none` case. `git grep` for the old names, `wc -l` for the size, reading the five READMEs side by side. No real GitHub project: this repository has none, as the issue says.
- Mismatches: none with the documents. Found on `ko`: its script differs from main's beyond language (Korean date field names, no check for missing fields, no `--limit 100`), and its `README.md` has no translations and a one-sentence update step 2. The Korean edition gets this issue's change on its script as it is; bringing the field check to `ko` is not this issue.
- Nothing for the user to decide: no stop, question or rule of the template changes.
- Implementation chosen: read the rows in bash itself (`read` and `[[ =~ ]]`), no awk: one regular expression finds the row, one finds `https://github.com/(users|orgs)/<owner>/projects/<number>` in its cell, so the first url of the cell and anything after the number need no extra code. Owner: letters, digits, `-` and `_`, which `<owner>` does not match. The row name is compared exactly. When no row has a url: a row whose whole value is `none` (backticks allowed) gives the "no project is used" message, otherwise the values found are shown. The project is read at the place where the two values were checked, before the argument check, so the order of the failures stays. Rejected: awk (needs `match` and `substr` for the same), reading `git rev-parse --show-toplevel` (depends on the current folder), a message per kind of wrong value (the value shown says it).
- No decision record: reading the setting is easy to change back and is in the epic with its reason. No new term.
- Category judged: REFACTOR. The script's structure changes (where the project comes from); what the commands do stays.

### 2026-12-23 08:09 before 7. Confirm the category

REFACTOR, same as the label.

### 2026-12-23 08:10 before 8. Check past records

Searched `work_history/` for `project-status` and "fake gh". Overlapping: 0047-project-fields.md (REFACTOR; added the field check and checked the script with a fake `gh` against a copy with the two values filled, outside the repository, and chose not to make a permanent test file), 0091-issue-graph.md (the test file with a fake `gh` on `PATH` that this issue's test follows). 0107-syntax-check.md put `bash -n` for the script into "Run and check". Mistake book: entry 3 (zsh does not split a variable into words; fake `gh` calls in a loop in #47).

### 2026-12-23 08:10 before 9. Write the plan

1. REFACTOR 1, before: run the "Run and check" commands and write the result. Write `scripts/tests/project-status.test.sh`; run its tests of the three commands on a copy of the script before the change with the two values filled, outside the repository. Verify: every test named `todo`, `in-progress`, `done`, `fields` or `arguments` passes there; the tests named `setting` fail, because that behaviour does not exist yet.
2. REFACTOR 1, change: the script reads the project from the setting. Verify: the whole test file passes; `scripts/project-status.sh 1 done` in the worktree says the setting is `none` and exits 2.
3. Documents: the "GitHub project" row of `CLAUDE-snippet.md`, "Run and check" in `CLAUDE.md`, install step 3, update step 2 and "What's inside" in `README.md` and the four translations. Verify: the `git grep` of the done criteria finds nothing, `wc -l` of `CLAUDE.md` and its import, the five READMEs read side by side.
4. REFACTOR 2 to 5: the commands again next to the result from before, code review by a subagent, verification, applying.
5. after 1: the commands, grading with the mistake book, the cold read (`CLAUDE.md` and `CLAUDE-snippet.md` change). No Mermaid diagram changes, so no parse.
6. PR on `main`; the same change in Korean from `origin/ko` in its own worktree with its own checks and PR; one stop for both.

Judgement: just right. One reader function in the script, one test file in the shape of the existing one, and the sentences the issue lists; nothing is added for cases the issue does not name.

### 2026-12-23 08:14 REFACTOR 1. Refactor

Before, with no file changed (bb97d7f): `scripts/tests/work_history.test.sh` 51 passed, 0 failed; `scripts/tests/issue-graph.test.sh` 50 passed, 0 failed; no skipped tests; `bash -n` exit 0 for `work_history.sh`, `project-status.sh` and `issue-graph.sh`.

The test file was written first and run on the script before the change: a copy of `HEAD:scripts/project-status.sh` outside the repository whose only difference is `OWNER="octo"` and `PROJECT_NUMBER="7"` (checked with `diff`), with the test file and `CLAUDE-snippet.md` beside it. Result: 45 passed, 54 failed. All 54 failures are named `setting:`; the 30 tests named `todo:`, `in-progress:`, `done:`, `fields:` and `arguments:` (counted with `grep -cE` on the test file) all pass, among them "in-progress: a filled Actual start is not changed". The 15 `setting:` tests that pass there are the ones whose url names the same project as the filled values.

Changed:
- `scripts/project-status.sh`: the two values and their check are gone. `read_project` reads the `CLAUDE.md` beside the script's `scripts/` folder (found with `BASH_SOURCE`), takes the first "GitHub project" row of a table whose cell has `https://github.com/(users|orgs)/<owner>/projects/<number>`, and sets owner and number from it. Otherwise `no_project` prints what is wrong and a line with the setting, the file and the form of the url, and exits with 2; it runs where the check of the two values ran, before the argument check and before any `gh` call. Four messages: no `CLAUDE.md`, no row, `none` ("this repository uses no GitHub project ... Skip the call"), no project url (with the values found). `main` and the functions it calls are unchanged.
- `scripts/tests/project-status.test.sh`: 99 tests. Each case is a temporary repository with a copy of the script and its own `CLAUDE.md`; the fake `gh` logs every call.
- `CLAUDE-snippet.md`: the "GitHub project" row says that the script reads it from this row of `CLAUDE.md` and shows both forms with `<owner>` and `<number>`.
- `CLAUDE.md`: "Run and check" runs the new test.
- `README.md`, `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md`: "What's inside" (the script's row and the tests' row), install step 3, the first sentence of update step 2. The rest of update step 2 is unchanged.

Tried in the worktree: `scripts/project-status.sh 1 done` prints that the "GitHub project" setting is `none` and exits with 2; the same from `/tmp` without arguments.

### 2026-12-23 08:14 REFACTOR 2. Tests and checks pass

| Command | Before | After |
|---|---|---|
| `scripts/tests/work_history.test.sh` | 51 passed, 0 failed | 51 passed, 0 failed |
| `scripts/tests/issue-graph.test.sh` | 50 passed, 0 failed | 50 passed, 0 failed |
| `scripts/tests/project-status.test.sh` | not in "Run and check"; on the old script with its values filled 45 passed, 54 failed (the 30 tests of the commands pass) | 99 passed, 0 failed |
| `bash -n` on the three scripts | exit 0 | exit 0 |

No skipped tests. No test passed before and is missing now; the new command is the difference, and it is intended.

`git grep -nE 'OWNER|PROJECT_NUMBER' -- 'README*.md' CLAUDE-snippet.md docs`: no line, exit 1. `wc -l CLAUDE.md CLAUDE-snippet.md`: 49 and 73, 122 together; there is no `.claude/rules/`.

### 2026-12-23 08:20 REFACTOR 3. Code review

One review of the whole change on the work branch, by a new subagent with the instructions of `docs/issue-workflow/code-review.md` (points 1 to 5; the glossary and decision record points left out, both settings are `none`). It read only and ran no test.

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Fable 5.2 (as it reported) | 5 min 6 s (305536 ms reported by the tool) |

Result: no high or medium finding, seven low ones. One of them was the empty Category cell of this record: filled now with `scripts/work_history.sh set 162 Category REFACTOR`, which before 7 should have done.

### 2026-12-23 08:21 REFACTOR 4. Verify the review

Each finding checked against the code or by running a copy of the script outside the repository with a `gh` that only prints its call. The review's seven findings are ten rows here, because findings 1 and 4 each hold several points.

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | `scripts/project-status.sh:39-46` | A row inside a fenced code block or an html comment of `CLAUDE.md` is read like any other row | true, outside the scope | Run: a fenced row above the real one gave `gh project field-list 1 --owner fenced`. The issue names the forms of the cell and the placeholder row, not markdown blocks; skipping them needs new reading rules. Shown at the PR review |
| Claude Code | `scripts/project-status.sh:39-46` | Two filled rows with different projects: the first is used without a word; exit 2 would serve the epic better | not valid | The issue states it: "the first row with a project url is used" |
| Claude Code | `scripts/project-status.sh:17` | A repository whose `CLAUDE.md` is not tracked by git has none in an issue worktree, so the script fails there; the READMEs do not say so | true, outside the scope | True by the workflow's own text: a new worktree has only the files git tracks. A sentence about it in the template is not among the documents the issue lists. Shown at the PR review |
| Claude Code | `scripts/project-status.sh:51` | `None`, `none` with more text and a third column get the general message, not the one for `none` | not valid | Run: all three exit with 2 and show the value found. The workflow documents write the value as `none`; the issue asks for the separate message for `none` |
| Claude Code | `scripts/tests/project-status.test.sh:177-210` | No test with several rows of which none has a url | valid, applied | Test added: the shipped snippet row, then a row with `none`, gives the message for `none` |
| Claude Code | `scripts/tests/project-status.test.sh:180` | The placeholder of earlier versions is tested alone, not followed by a filled row | valid, applied | Test added |
| Claude Code | `scripts/tests/project-status.test.sh` | No test of a last line without a newline, nor of CRLF line endings | valid, applied | Three tests added (CRLF with a url, CRLF with `none`, the row as the last line without a newline) |
| Claude Code | `README.md:168`, `README.md:177`, the four translations | The READMEs write `<project number>` in the form of the url; the snippet, the script's message and the issue write `<number>` | not valid | In the READMEs the commands of the same step name it `<project number>`, and `<number>` is the issue number in step 4 below. The issue fixes `<owner>` and `<number>` for the snippet's row only |
| Claude Code | `README.zh.md:168` | The Chinese sentence says the project need not be written elsewhere; the others say it is written nowhere else | valid, applied | Read the line; changed to the wording the review gives |
| Claude Code | `work_history/0162-project-from-setting.md:7` | The Category cell of the header is empty | valid, applied | Filled with `scripts/work_history.sh set` before the code review entry |

### 2026-12-23 08:22 REFACTOR 5. Apply

Applied: five tests in `scripts/tests/project-status.test.sh` (now 107 tests, 107 passed), the sentence in `README.zh.md`, the Category cell.

Each added test was seen failing. The script was copied to the session's temporary folder, one guarded line was changed with `sed`, the test file was run, and the script was restored from the copy and compared with `cmp` each time:

| Line changed for a moment | Tests that failed |
|---|---|
| `\|\| [[ -n "$line" ]]` removed from the reading loop | "setting: the row is the last line and has no newline" (106 passed, 1 failed) |
| `[[:space:]\|]*` at the end of the row pattern made `[ \|]*` | "setting: CRLF line endings: the url is read", "setting: CRLF line endings: none is read as none" (105 passed, 2 failed) |
| The loop that looks for `none` reads only the first row found | "setting: the shipped snippet row, then a row with none: the message says what is wrong" (106 passed, 1 failed) |
| `break` after the first row without a url | "setting: the placeholder of earlier versions, then a filled row" and three others (103 passed, 4 failed) |

The Korean edition gets the same tests in its own worktree.

### 2026-12-23 08:25 after 1. Tests and checks pass

Run again after the last edit: `scripts/tests/work_history.test.sh` 51 passed, 0 failed; `scripts/tests/issue-graph.test.sh` 50 passed, 0 failed; `scripts/tests/project-status.test.sh` 107 passed, 0 failed; no skipped tests; `bash -n` exit 0 for the three scripts. Against the result from before (51 and 50 passed, `bash -n` exit 0): nothing lost; the new test file is the intended difference.

- Old names: `git grep -nE 'OWNER|PROJECT_NUMBER' -- 'README*.md' CLAUDE-snippet.md docs` prints nothing (exit 1); the same search with `CLAUDE.md` and `.claude` added printed nothing either.
- Outputs of the issue: none. No decision record added. No Mermaid diagram changed, so no parse.
- Size: `wc -l CLAUDE.md CLAUDE-snippet.md` gives 122 together.
- `scripts/project-status.sh 1 done` in the worktree: the message that the "GitHub project" setting is `none`, then the line with the file and the form of the url, exit 2.
- `origin/main` is still bb97d7f after `git fetch origin`.

Grading with the mistake book: none. Searched it for `project-status`, "GitHub project", "settings table", "placeholder" and "Run and check"; the lines found are about a Korean name in a record, a claim about `bash -n`, and the order of the cold read, none about where the project is written or what "Run and check" runs.

Cold read, once, by a new subagent, started after the commands had passed. It was given `CLAUDE.md` and `CLAUDE-snippet.md` and five situations without the expected results; it also read `README.md` and parts of `docs/issue-workflow/`. Situations 2, 3 and 5 were answered as the issue states. In 1 it said rightly that the script should not have been called, and in 4 it guessed the filled row, but for both it found no sentence. Ten points, seven applied.

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | No document says what the script does when the setting is `none`, missing or not a url | valid, applied | Install step 3 of the five READMEs now says it stops with exit code 2 before it calls GitHub and says what the setting takes |
| 1 | before 5 and after 7 do not repeat that the call is skipped when the setting is `none` | not valid | The "GitHub project" section says it for "every step that calls `scripts/project-status.sh`" |
| 2 | Whether the url may be in backticks, a link or with a view is not said | not valid | Each of these is read (tests of section D), so no way of writing it that a reader chooses goes wrong |
| 2 | Which `CLAUDE.md` is read is not said | valid, applied | "the `CLAUDE.md` at the repository root" in the snippet's row and in install step 3 |
| 2 | Whether the script needs the section title "Issue workflow settings" | not valid | No sentence ties the script to the title; it reads the row, as the snippet's row says |
| 2 | The snippet writes `<number>` and the README `<project number>` | valid, applied | The READMEs now write `<number>` like the snippet and the script's message. This corrects the row of REFACTOR 4 that judged the same point of the code review not valid: two readers stumbled over it |
| 3 | What to do when the setting does not hold the url | valid, applied | Update step 2: "and writes it there if it holds anything else" |
| 3 | What "(skip if you do not use a GitHub project)" skips | valid, applied | Now a sentence of its own: "Skip this step if you do not use a GitHub project." |
| 3 | The first sentence of update step 2 is hard to read in one pass | valid, applied | Rewritten as three sentences; the form of the url is only in install step 3, which update step 2 names |
| 4 | Which row counts when the row is there twice | valid, applied | Install step 3: "it takes the first "GitHub project" row with a project url" |

After applying, the commands were run again: the results at the top of this entry.

### 2026-12-23 08:27 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/163 (987875f).
- ko: https://github.com/timonPark/issue-harness/pull/164, from `origin/ko` (8e539dc) as `issue/162-project-from-setting-ko` in `../issue-workflow-162-project-from-setting-ko` (474d17b).

The Korean edition, checked in its own worktree: its script reads the row name and the word for none of the Korean snippet; its test file has 111 tests (the fields section is left out because that script has no field check; a test with `LC_ALL=C` and two tests that the English row name and `none` are not read are added). Before the change `scripts/tests/work_history.test.sh` 35 passed and `scripts/tests/issue-graph.test.sh` 50 passed there; the new test file on a copy of that script with its two values filled gave 41 passed, 62 failed, every failure a test of the setting, and all 25 tests of the commands and arguments passed. After the last edit: 35, 50 and 111 passed, 0 failed, 111 also with `LC_ALL=C`, `bash -n` exit 0 for the three scripts, the `git grep` for the old names nothing, `wc -l` of `CLAUDE.md` and its import 117. The five tests added after the code review were seen failing there in the same way. The code review and the cold read ran on main's change only.

### 2026-12-23 08:28 after 3. PR review

Both pull request urls given to the user, no screen change. Two true points outside the scope listed for the user to decide whether they become issues: a "GitHub project" row inside a fenced code block or an html comment of `CLAUDE.md` is read like any other row; a repository that does not track `CLAUDE.md` in git has none in an issue worktree, so the script stops there, and the READMEs do not say so.

### 2026-12-23 08:36 after 4. More work or merge

Both pull requests read first: #163 and #164 are OPEN with no review and no comment. The user approved the merge of both in the conversation ("yes, please merge"). The user gave no answer on the two points outside the scope, so neither is registered as an issue.

### 2026-12-23 08:40 after 5. Retrospective

Merged: #163 (40f34d7) and #164 (b60a438), each after reading MERGEABLE.

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- Corrections, complaints or repeated questions by the user: none
- Code review, two filled rows with different projects: Not raised, not valid
- Code review, other spellings of `none`: Not raised, not valid
- Code review, a row inside a code block or a comment: shown at the PR review
- Code review, `CLAUDE.md` not tracked by git: shown at the PR review
- Code review, `<project number>` in the READMEs, first judged not valid: fixed in this issue (applied when the cold read raised it again)
- Cold read, the skip is not repeated in before 5 and after 7: Not raised, not valid
- Cold read, ways of writing the url are not listed: Not raised, not valid
- Cold read, whether the section title matters to the script: Not raised, not valid
- The Category cell was left empty at before 7 and found by the code review: fixed in this issue, mistake book entry 54
- The record and both pull requests said "five tests" were added after the code review; the count of the test file went from 99 to 107, so eight were added, in five cases, and only five had been seen failing: proposal 1, mistake book entry 55. Corrected here: the other three were seen failing now, on main and on the Korean edition (exit code 3 instead of 2, the line with the file and the form removed, `gh` called before the project is read; each made the matching test of the case "the shipped snippet row, then a row with none" fail), the script restored from a copy and compared with `cmp`; both pull request bodies now say eight
- The entries of REFACTOR 1 and 2 were added together after both steps, and the entry of REFACTOR 4 after its findings were already applied: Not raised, already declined by the user; mistake book entry 56
- In the Korean edition's README the setting was first named in a form of my own, found when reading the diff before the commit: fixed in this issue, mistake book entry 57
- A Latin word for "folder" where the README says "file", found by searching the README for its own words before the commit: fixed in this issue
- The Korean edition's script has no check for missing fields and reads only the first page of fields, unlike main's (met in brainstorming): Not raised, it is not about the working environment; written in the pull request of the Korean edition and told to the user
- Commands fixed and run again: none

Search of the mistake book: for 54, "Category", "header cell" and "`set`" found only entry 31 (another issue's number in the command), not an empty cell; for 55, entries 38, 42 and 46, all with a "blocked" line from #156; for 56, entries 4, 20, 28, 34, 40, 43, 47 and 53; for 57, entry 51.

Proposals:
1. Workflow: in "Applying" of `docs/issue-workflow/code-review.md`, say that the number of tests added is the test command's count after applying minus the count before
   - What happened: REFACTOR 5 and both pull requests said "five tests" where the command's count rose by eight; five was the number of cases written
   - Where to fix: `docs/issue-workflow/code-review.md`, "Applying", step 4: "Write the failure seen ... and the number of tests added, which is the test command's count after minus before"
   - Already prevented?: No. The rule in "Record" (#156) says a count is copied from a command's output or counted from the items; it was in force, entries 38, 42 and 46 carry its "blocked" lines, and it did not stop this
   - Caused by the environment?: Yes, in the sense of "A mistake that keeps coming back": the general rule sits far from the step, and the step itself asks for no number
   - Will it recur?: Yes. Mistake book entries 38, 42, 46 and now 55

Not raised:
- The empty Category cell: my mistake. before 7's "Done when" says the code is in the record header.
- Entries written together: it has come back often, but the user already declined a warning for it (retrospective of #127, mistake book entry 50), and nothing new here makes another check better than that one.
- The name of the setting in the Korean README: my mistake; the Korean edition's own lines show its form, and it was read before the commit.

### 2026-12-23 08:40 after 6. Final record

Result: `scripts/project-status.sh` reads the project from the "GitHub project" setting and has no values to fill in; it stops with exit code 2 before any `gh` call when the setting holds no project url. `scripts/tests/project-status.test.sh` tests it (107 tests on main, 111 on the Korean edition) and is part of "Run and check". The READMEs and the snippet's row say where the project is written. Merged as #163 (main) and #164 (ko). No real GitHub project was used in any check.

Correction: REFACTOR 5 and after 2 say that five tests were added after the code review. Eight were added, in five cases; all eight have been seen failing (five in REFACTOR 5, three in after 5).

Mistake book entries 54 to 57 added; no "blocked" line. This was the only sub-issue of epic #161.
