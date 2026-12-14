# #28 Add a new command to work_history.sh that creates a record

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/28 |
| Branch | issue/28-history-new |
| Category | REFACTOR |
| Started | 2026-12-13 00:43 |
| Finished | 2026-12-13 00:56 |
| PR | https://github.com/timonPark/issue-harness/pull/29 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:48 | after 3. Waiting for PR review | 2026-12-13 00:56 |

## History

### 2026-12-13 00:44 before 1. Receive the issue identifier

#28. The user asked for structure review candidate 1 with "Please register and handle it". Registered epic #27 and sub-issue #28 (the REFACTOR label did not exist, so it was created).

### 2026-12-13 00:44 before 2. Read the issue

Title "Add a new command to work_history.sh that creates a record", label REFACTOR, no milestone, no blocker, no comments, parent epic #27.

### 2026-12-13 00:44 before 3. Create the branch

Working tree clean. Original branch main. Created issue/28-history-new from latest main.

### 2026-12-13 00:44 before 4. Check out

git branch --show-current → issue/28-history-new

### 2026-12-13 00:44 before 5. Create the record · mark in progress

Created this record file by hand (this issue is what makes the new command). The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:44 before 6. Brainstorming

Read: all of scripts/work_history.sh, all of scripts/tests/work_history.test.sh, work_history/README.md (format, editing commands), before step 5 in docs/issue-workflow/README.md, epic #27.

Play-back: gather the knowledge of the record format into one place, the script, so that before step 5 creates the record with one `new` line.

Gaps: find_record and new use the same "find a record by its 4-digit number prefix". Put this in one function (records_for) so the two places do not each know it separately. When writing the file, block once more with noclobber (set -C), so that even if a file appears between the check and the write, it is not overwritten.

Questions: none (the user accepted the interface in structure review step 6).

How to implement: write the format line by line with printf '%s\n'. The title is not passed to awk or sed, so special characters are written as is. Rejected alternative: reading the format from work_history/README.md (it would depend on the document's shape).

- Will make: work_history.sh new command, records_for function, usage at the top, tests (create new and set succeeds, fails if it already exists with the file unchanged, name check, special characters in the title, missing arguments), editing commands in work_history/README.md, before step 5 in docs/issue-workflow/README.md. Outputs: `work_history.sh new <number> <English name> "<issue title>" <issue url>` (used by before step 5).
- Will not make: fetching the title and url with gh, changing existing records, structure review item 2.
- Done criteria: the issue's five lines.
- Category: REFACTOR.

### 2026-12-13 00:44 before 7. Confirm the category

REFACTOR. Same as the one on the issue.

### 2026-12-13 00:44 before 8. Check past records

No REFACTOR records. Follow the test approach (WORK_HISTORY_DIR temporary folder, check function) of commit 5a0eae3 (moved work_history to bash), which dealt with the same script.

### 2026-12-13 00:44 before 9. Write the plan

1. Confirm tests pass before starting → 12 passed (run right after creating the branch)
2. Add tests first (five cases for new) → verify: the new tests fail
3. records_for, new_record, usage, command dispatch → verify: all tests pass
4. work_history/README.md, before 5 in docs/issue-workflow/README.md → verify: grep "work_history.sh new"
5. Run and check, code review (subagent), verify, apply

### 2026-12-13 00:45 REFACTOR 1. Refactor

- Before starting: scripts/tests/work_history.test.sh → 12 passed, 0 failed.
- Tests first: added five cases for new (create per the format; set, pause, resume, append on the created record; fails if it already exists with the file unchanged; English name check; missing arguments) → 12 passed, 5 failed. At first the name check test was chained with `;` and passed falsely, so it was changed to `&&`.
- scripts/work_history.sh: find_record and new_record share records_for (find a record by its 4-digit number prefix). new_record does name and argument checks → checks for a record with the same number → writes the format with printf '%s\n' under set -C. In the command dispatch, new comes before find_record. new added to the usage at the top.
- Documents: before step 5 and the "Record" principle in docs/issue-workflow/README.md, the editing commands, rules and format description in work_history/README.md, the summary in CLAUDE-snippet.md, README.md line 20 and the "What's inside" table.
- Result: 17 passed, 0 failed.

### 2026-12-13 00:45 REFACTOR 2. Tests and checks pass

scripts/tests/work_history.test.sh → 17 passed, 0 failed. bash -n on the two scripts → no errors.

### 2026-12-13 00:47 REFACTOR 3. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Opus 5.5 (claude-opus-5-5) | 58s |

No high or medium. Five low.

### 2026-12-13 00:47 REFACTOR 4. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | scripts/work_history.sh:2 | The description at the top says only "edits" | valid | Checked line 2. README and CLAUDE-snippet changed to "creates and edits", so they disagree |
| Claude Code | work_history/README.md:30-32 | The section title "Editing commands" and "finds the file by number" do not fit new | valid | Checked lines 30 and 32. No links point to this title (grep) |
| Claude Code | scripts/work_history.sh:38-40 | A newline in the title, or `|` or a newline in the url, breaks the format | valid | printf '%s' writes newlines as is, so the header table breaks. Rejected with two check lines |
| Claude Code | scripts/tests/work_history.test.sh:104-120 | No tests for a non-numeric number or empty title or url; exit code not checked | valid | Confirmed those tests are missing. Changed only new's failure tests to check the exit code (existing tests left as is, out of scope) |
| Claude Code | scripts/tests/work_history.test.sh:107 | The HH:MM shape of the start time is not checked | valid | Confirmed the `"$TODAY "*` wildcard. Added a shape check with grep |

### 2026-12-13 00:47 REFACTOR 5. Apply

- work_history.sh line 2 "creates and edits". Added checks in new_record: title is one line, url has no spaces and no `|`.
- work_history/README.md section title "Creating and editing commands", the line 32 sentence, new's input constraints.
- Tests: new_fails helper (non-zero exit + message + no record 13), non-numeric number, empty title and url, multi-line title and spaces and `|` in the url, start time HH:MM. → 20 passed, 0 failed.
- Checked that they can fail (copied work_history.sh to the scratchpad and changed one line at a time; cmp identical at the end):
  - Removed the number check → "new does not accept a non-numeric number" fails
  - Removed the empty title and url check → "new does not accept an empty title or empty url" fails
  - Removed the one-line check, removed the url check → each fails "new does not accept a multi-line title or a url containing spaces or |"
  - Changed the start time to "date x" → "new creates the record per the format" fails
  - Made the already-exists case exit with code 0 → "if the record already exists, new fails and leaves the file as is" fails

### 2026-12-13 00:47 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: the section title "Editing commands" in work_history/README.md → "Creating and editing commands". grep -rn "Editing commands" (originally Korean) over CLAUDE.md and the Read first documents (README.md, CLAUDE-snippet.md, docs/issue-workflow/, work_history/README.md) → only the one changed title.
Outputs: `work_history.sh new <number> <English name> "<issue title>" <issue url>` exists (before step 5 points to it).

### 2026-12-13 00:48 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/29

### 2026-12-13 00:56 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:56 after 4. Merge

pr view 29 → MERGEABLE. After gh pr merge 29 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:56 after 5. Retrospective

None.

Not raised:
- At registration the REFACTOR label did not exist, so creating the sub-issue failed once: already prevented. Command 2 in registration.md says "create the label if it does not exist". It was my mistake to skip that step.
- The name check test was chained with `;` and passed falsely: my mistake. It was caught right away at the step of running the tests first to see them fail.

### 2026-12-13 00:56 after 6. Final record

PR #29 merged. The work_history.sh new command, 20 tests, and the before step 5 and document changes are in main.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
