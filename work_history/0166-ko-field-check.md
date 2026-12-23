# #166 Check the project's fields before changing anything in the Korean edition's project-status.sh

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/166 |
| Branch | issue/166-ko-field-check |
| Category | FIX |
| Started | 2026-12-23 09:15 |
| Finished | 2026-12-23 09:32 |
| PR | https://github.com/timonPark/issue-harness/pull/167 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-23 09:23 | after 3. Waiting for PR review of #167 (ko) | 2026-12-23 09:30 |

## History

### 2026-12-23 09:15 before 1. Receive the issue identifier

#166, registered in this conversation as the only sub-issue of epic #165, from a point outside the scope of #162 that the user judged suitable, with the instruction to register it and go on with the work.

### 2026-12-23 09:15 before 2. Read the issue

Read with `gh issue view 166 --json title,labels,milestone,blockedBy,comments,state`: label FIX, parent epic #165, no milestone, no blockers, no comments, OPEN. The body was written in this conversation, so its content is known.

### 2026-12-23 09:15 before 3. Create the branch

No earlier work for 166: no worktree, no branch and no record on `origin/main` with this number. Branch `issue/166-ko-field-check` from `origin/main` (85e6240) in `../issue-workflow-166-ko-field-check`. Original folder: the repository folder, on main.

### 2026-12-23 09:15 before 4. Go into the worktree

Every later command for the record runs in this worktree. Worktree setup setting: `none`.

### 2026-12-23 09:15 before 5. Create the record · mark in progress

Record created. GitHub project setting: `none`, so `scripts/project-status.sh` is not called for #166 or the epic.

### 2026-12-23 09:15 before 6. Brainstorming

Read: `scripts/project-status.sh` and `scripts/tests/project-status.test.sh` on `origin/ko` (b60a438) and on `origin/main`, their difference (`git diff origin/main origin/ko -- scripts/project-status.sh`), the install and update steps of the Korean `README.md`, epic #165, 0047-project-fields.md. `gh project field-list --help`: the default of `--limit` is 30. Glossary and decision records: both settings `none`.

- Now: on `ko`, `main()` reads the field list without `--limit`, reads the project id, adds the issue, sets Status and writes the dates; nothing checks that a field or option exists. `main`'s script has `require_fields` and `require_status_option` between the field list and the project id.
- What to make: on `ko`, the same check with this edition's four date field names and Korean messages, `--limit 100`, tests for it in the Korean test file, and one sentence in the install steps of the Korean `README.md`. Outputs in the issue: none.
- What not to make: English field names on `ko`, any change to `main` except this record, other differences between the editions.
- Done criteria: the nine in the issue.
- Means of verification: all on this machine. The Korean test file runs copies of the script with a fake `gh` that logs every call; the new tests are written first and run on the script before the fix, which reproduces the wrong behaviour with a test, so FIX 1 does not stop. No real GitHub project: this repository has none.
- Mismatches: none. The change is on `ko` only, so it is made in a second worktree from `origin/ko` (`../issue-workflow-166-ko-field-check-ko`, branch `issue/166-ko-field-check-ko`) with its pull request into `ko`; this worktree from `main` holds the record, which reaches `main` with the final record, without a pull request on `main` (epic #165, "Implementation decisions").
- Nothing for the user to decide: no stop, question or rule of the template changes.
- Implementation chosen: bring over `main`'s two functions and its `case` in `main()` as they are, with Korean messages and the Korean names held in four variables as on `main`, so the two editions differ only in language here. Rejected: one combined check function (it would differ from `main` for no gain).
- No decision record, no new term.
- Category judged: FIX. The script changes the project before failing; `main` shows the right behaviour.

### 2026-12-23 09:15 before 7. Confirm the category

FIX, same as the label. The Category cell of the header is filled.

### 2026-12-23 09:16 before 8. Check past records

Searched `work_history/` for `require_fields`, "field check" and "missing field". Overlapping: 0047-project-fields.md (added the same check to `main`'s script and checked it with a fake `gh`), 0162-project-from-setting.md (wrote the Korean test file this issue adds to; its brainstorming found this gap). Mistake book: entry 6 is about Korean field names in the English README, not about the Korean edition; entry 55 (the number of tests added) applies to the counts written here.

### 2026-12-23 09:16 before 9. Write the plan

1. FIX 1: in the worktree from `origin/ko`, write the tests of the missing fields and options and of `--limit 100`; run the test file on the script as it is and keep the failing output. Verify: the new tests fail, the others pass.
2. FIX 2: add the two checks and `--limit 100` to the Korean script; one sentence in the install steps of the Korean `README.md`. Verify: the whole test file passes.
3. FIX 3: the Korean edition's "Run and check" commands. FIX 4 to 6: code review by a subagent of the change on the `ko` work branch, verification, applying.
4. after 1: the commands again; no grading and no cold read, because no workflow document or rule changes (a script, its test and a README outside `docs/issue-workflow/`). No Mermaid diagram changes.
5. Pull request into `ko`; the record is pushed with the work branch from `main` and reaches `main` with the final record.

Judgement: just right. The check is the one `main` already has, in the edition's language; nothing new is designed.

### 2026-12-23 09:17 FIX 1. Wait for bug reproduction

No stop: the issue reproduces the wrong behaviour with a test. Second worktree `../issue-workflow-166-ko-field-check-ko`, branch `issue/166-ko-field-check-ko` from `origin/ko` (b60a438).

Before any change there: `scripts/tests/work_history.test.sh` 35 passed, 0 failed; `scripts/tests/issue-graph.test.sh` 50 passed, 0 failed; `scripts/tests/project-status.test.sh` 111 passed, 0 failed; `bash -n` exit 0 for the three scripts.

Tests written first in the Korean test file: 16 new ones in the fields section (the count went from 111 to 127), and the existing test of the field-list call now asserts `--limit 100`. Run on the script as it is: 112 passed, 15 failed. The 15 failures are the changed test of the field-list call and 14 of the new tests: with a needed field or the needed Status option missing, the script exits with 0 and the log of the fake `gh` has `project item-add` and `project item-edit` calls, for `done` without the actual finish field, `todo` without the target date field, `todo` without both planned date fields, `in-progress` without the actual start field, any command without the Status field, and `done` without the Done option. The two new tests that pass already say that a command works when the missing field or option is not one it needs; they are seen failing in FIX 2.

### 2026-12-23 09:18 FIX 2. Fix the code

Cause: `main()` of the Korean script went from the field list straight to adding the issue; an id that `field_id` or `status_option_id` did not find was passed on empty.

Fixed in the `ko` worktree:
- `scripts/project-status.sh`: `require_fields` and `require_status_option`, as on `main`, with Korean messages. Per command the fields it needs (Status and its date fields), then the Status option, both before the project id is read and the issue is added; exit code 2. The message for fields names every missing field, lists the fields the project has and points to the install step of `README.md`; the one for the option names it and lists the options. The four date field names are held in variables as on `main`. The field list is read with `--limit 100`.
- `README.md` (Korean): install step 4 says that the script names what it could not find, lists what the project has, and stops before adding the issue.
- `scripts/tests/project-status.test.sh`: the 16 tests of FIX 1 and the changed test of the field-list call.

After the fix the test file gives 127 passed, 0 failed: the 15 that failed in FIX 1 pass. The two new tests that passed before the fix were each seen failing with one line changed for a moment (`todo` also asking for the actual finish field: "a command that does not need the missing field works" failed, 126 passed, 1 failed; every command asking for the Done option: "a command that does not need the missing option works" failed, 126 passed, 1 failed); the script was restored from a copy and compared with `cmp` each time.

### 2026-12-23 09:18 FIX 3. Tests and checks pass

The Korean edition's "Run and check", run in the `ko` worktree after the last edit: `scripts/tests/work_history.test.sh` 35 passed, 0 failed; `scripts/tests/issue-graph.test.sh` 50 passed, 0 failed; `scripts/tests/project-status.test.sh` 127 passed, 0 failed (also with `LC_ALL=C`); no skipped tests; `bash -n` exit 0 for the three scripts.

### 2026-12-23 09:21 FIX 4. Code review

One review of the whole change on the `ko` work branch (uncommitted, against `origin/ko`), by a new subagent with the instructions of `docs/issue-workflow/code-review.md` (points 1 to 5; both the glossary and the decision records settings are `none`). It read only and ran no test.

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Fable 5.2 (as it reported) | not reported by the tool when this entry was written; this entry is 6 minutes or less after the FIX 3 entry |

Result: no high or medium finding, four low ones.

### 2026-12-23 09:21 FIX 5. Verify the review

The tool reported the review's time after the last entry was written: 2 min 41 s (161065 ms).

Each finding checked against the files in the `ko` worktree.

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | `work_history/0166-ko-field-check.md` FIX 1 | The done criterion says the failing output is in the record; the entry has the counts and a description, not the output | valid, applied | The output's test names are Korean and a record takes no Hangul, so the 15 failing lines are given below in English, in the order printed |
| Claude Code | `scripts/project-status.sh:81` | The message points to the install step of `README.md`, but install step 1 does not copy `README.md` into the repository | true, outside the scope | Read install step 1 of the Korean README: it copies `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` and `work_history/README.md`. The issue asks for this wording and `main`'s script has the same. Shown at the PR review |
| Claude Code | `scripts/tests/project-status.test.sh:139` | The tests do not pin that the check comes before the project id is read and the issue's url is asked | valid, applied | In FIX 6 |
| Claude Code | `scripts/project-status.sh:79` | A space is left at the end of the line that names the missing fields | not valid | Read the line: true, and nothing reads the line by its end; it is the same on `main`, and the two editions differ here only in language |
| Claude Code | `scripts/project-status.sh:96` | A field named Status without options makes jq print an error before the message | true, outside the scope | Read `status_option_id`: `.options[]` has no `?`. The exit code is still 2 and nothing is changed; `main` has the same line. Shown at the PR review |

The 15 lines that failed in FIX 1, test names in English:

```
FAIL: todo: reads up to 100 fields as JSON
FAIL: fields: done without the actual finish field fails with exit code 2 and names the field
FAIL: fields: done without the actual finish field lists the fields the project has
FAIL: fields: done without the actual finish field points to the install step
FAIL: fields: done without the actual finish field neither adds the issue nor writes a value
FAIL: fields: todo without the target date field fails with exit code 2 and names the field
FAIL: fields: todo without the target date field neither adds the issue nor writes a value
FAIL: fields: with two fields missing both are named
FAIL: fields: in-progress without the actual start field fails with exit code 2 and names the field
FAIL: fields: in-progress without the actual start field neither adds the issue nor writes nor reads a value
FAIL: fields: without the Status field it fails with exit code 2 and names Status
FAIL: fields: without the Status field it neither adds the issue nor writes a value
FAIL: fields: without the Status option it fails with exit code 2 and names the option
FAIL: fields: without the Status option it lists the options there are
FAIL: fields: without the Status option it neither adds the issue nor writes a value
112 passed, 15 failed
```

### 2026-12-23 09:22 FIX 6. Apply

Applied: the failing lines of FIX 1 are in the FIX 5 entry; the helper `unchanged` of the Korean test file now passes only when the log of the fake `gh` holds the field-list call and nothing else, so the six tests that use it also say that the check comes before the project id and the issue's url are read. No test was added: the count is still 127.

Seen failing: with a `gh issue view` call put before the field list and a `gh project view` call before the option check, for a moment, the six tests that use `unchanged` failed (`grep -c` of the failing lines of the fields section: 6); the script was restored from a copy and compared with `cmp`.

### 2026-12-23 09:22 after 1. Tests and checks pass

The Korean edition's "Run and check", run in the `ko` worktree after the last edit and the restore: `scripts/tests/work_history.test.sh` 35 passed, 0 failed; `scripts/tests/issue-graph.test.sh` 50 passed, 0 failed; `scripts/tests/project-status.test.sh` 127 passed, 0 failed (also with `LC_ALL=C`); no skipped tests; `bash -n` exit 0 for the three scripts.

- No file or function was deleted or renamed. Outputs of the issue: none. No decision record. No Mermaid diagram changed.
- No grading and no cold read: the change is a script, its test file and the Korean `README.md`, none of them a workflow document or rule.
- `main` is unchanged except this record.

### 2026-12-23 09:23 after 2. Commit · push · PR

- ko: https://github.com/timonPark/issue-harness/pull/167, branch `issue/166-ko-field-check-ko` (262dcd1), into `ko`.
- main: no pull request. This record is committed on `issue/166-ko-field-check` and pushed there; it reaches `main` with the final record.

### 2026-12-23 09:23 after 3. PR review

The pull request url given to the user, no screen change. Two true points outside the scope listed for the user to decide whether they become issues, both in both editions: the script's message points to the install step of `README.md`, which install step 1 does not copy into the repository; a field named Status without options makes jq print an error before the script's own message.

### 2026-12-23 09:30 after 4. More work or merge

The pull request read first: #167 is OPEN with no review and no comment. The user approved the merge in the conversation ("yes, please merge"). The user gave no answer on the two points outside the scope, so neither is registered as an issue.

### 2026-12-23 09:32 after 5. Retrospective

Merged: #167 (88931d3 on `ko`), after reading MERGEABLE. This worktree stays on the work branch instead of moving to `origin/main`: the record is only here, and `origin/main` is still 85e6240, the commit the branch was made from.

User: asked, after the end message of #162 and before this issue existed, to show the retrospective proposal reviewed and marked as suitable or not suitable. (Said in Korean; given here in English.)

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- The user asked for the proposal of #162's retrospective to be marked suitable or not suitable; the end message had recommended accepting it, and on weighing it did not hold up: proposal 1, mistake book entry 58
- Code review, the message points to a README that install does not copy: shown at the PR review
- Code review, a Status field without options: shown at the PR review
- Code review, a space at the end of a line of the message: Not raised, not valid
- The done criterion "the failing output is in the record", written at registration in this conversation, could not be met as written, because the output's test names are Korean and a record takes no Hangul: fixed in this issue (the lines are in the record in English), mistake book entry 59
- The commands of FIX 3 ran in the same call as the last check of FIX 2, and those of after 1 in the same call as FIX 6's check, so each pair of entries was added together: Not raised, already declined by the user; mistake book entry 60
- The code review's time was not yet reported when its entry was written: fixed in this issue (given in the next entry)
- "Fresh eyes" asked where the branch, the pull request and the record of an issue that changes only the Korean edition live: fixed in this issue (decided on the implementation side and written in epic #165)
- Commands fixed and run again: none

Search of the mistake book: for 58, entries 26 and 50 (a recommendation without weighing); for 59, "criterion" and "criteria" in the headings found none; for 60, entries 4, 20, 28, 34, 40, 43, 47, 53 and 56.

Proposals:
1. Workflow: a retrospective proposal is shown to the user with a verdict, suitable or not suitable, and its reason
   - What happened: the end message of #162 recommended accepting its one proposal; when the user asked for a verdict, it was not suitable (a second sentence of a kind that had just failed to stop the mistake, covering one place of four). The user asked for the same marking after #127 (mistake book entry 50)
   - Where to fix: `docs/issue-workflow/README.md`, "Retrospective" → "How to write it": each proposal gets a line "Suitable?: <suitable or not suitable. Would it have stopped what happened, and what does it cost when nothing is wrong>", and after 9's message gives each proposal with that verdict instead of a recommendation to accept
   - Already prevented?: No. The three filtering questions ask whether to raise a thing, not whether the proposed fix would work; entry 50 names the check, and no document has it
   - Caused by the environment?: Yes. The format of a proposal has no place for the weighing, so it is written and recommended without it
   - Will it recur?: Yes. Mistake book entries 50 and 58, and the user asked for it in words twice
   - Suitable?: suitable. With the line in the format, the proposal of #162 would have been marked not suitable before it was shown; the cost is one line per proposal

Not raised:
- The done criterion that could not be met: my mistake at registration. The draft check asks whether each criterion can be met within the issue; the record's rule on Hangul was known.
- Entries added together: it has come back often, but the user already declined a warning for it (retrospective of #127, mistake book entry 50), and nothing new here makes another check better than that one.

### 2026-12-23 09:32 after 6. Final record

Result: on the Korean edition, `scripts/project-status.sh` checks the fields and the Status option a command needs before it changes anything, stops with exit code 2 and says what is missing and what the project has, and reads up to 100 fields. Its test file has 127 tests. Merged as #167 (ko). `main` gets only this record and the mistake book entries. No real GitHub project was used in any check.

Mistake book entries 58 to 60 added; no "blocked" line. This was the only sub-issue of epic #165.
