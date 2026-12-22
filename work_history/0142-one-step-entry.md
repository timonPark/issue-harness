# #142 Refuse a history entry that names more than one step

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/142 |
| Branch | issue/142-one-step-entry |
| Category | FEAT |
| Started | 2026-12-22 15:56 |
| Finished | 2026-12-22 16:14 |
| PR | https://github.com/timonPark/issue-harness/pull/143 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 16:01 | The user stopped the session that started this issue; handed over to a new session (row written at the hand-over, the exact stop time is not known) | 2026-12-22 16:01 |
| 2026-12-22 16:06 | after 3. Waiting for PR review (main #143, ko #144) | 2026-12-22 16:13 |

## History

### 2026-12-22 15:56 before 1. Receive the issue identifier

#142, one number, given by the coordinator session that opened this session for the issue. Sub-issue of epic #140; #141 (the other sub-issue) is processed at the same time in its own worktree.

### 2026-12-22 15:56 before 2. Read the issue

Read with `gh issue view 142 --json title,body,labels,milestone,blockedBy,comments`: label FEAT, no milestone, `blockedBy.totalCount` 0, no comments. Not an epic; its epic #140 was read with `gh issue view 140 --json title,body`. "Gates" is `none`.

### 2026-12-22 15:56 before 3. Create the branch

No earlier work: after `git fetch origin`, `git worktree list` had no folder for 142, `git ls-tree --name-only origin/main work_history/` had no 0142 record, and `git branch -a` had no `issue/142-...` or `explore/142-...`. Original folder: /Users/2309-n0018/Project/issue-workflow (main, clean). Worktree ../issue-workflow-142-one-step-entry on issue/142-one-step-entry from origin/main (cfc9a05), listed by `git worktree list`.

### 2026-12-22 15:56 before 4. Go into the worktree

`git branch --show-current` inside the worktree → issue/142-one-step-entry; `git status --short` printed nothing. "Worktree setup" is `none`.

### 2026-12-22 15:56 before 5. Create the record · mark in progress

Record created with `scripts/work_history.sh new 142 one-step-entry ...`. "GitHub project" is `none`, so no status change for the issue or the epic. Entries 1 to 4 were added at this step, one command each, because the record did not exist before it.

### 2026-12-22 16:01 before 6. Brainstorming

Continued by a new session from the uncommitted record; origin/main is still cfc9a05, the commit this branch starts from. Read: scripts/work_history.sh, its tests, work_history/README.md, the mistake book, epic #140, the titles used so far in `work_history/`, and the script on `origin/ko`.

How it is now: `append` refuses only Hangul. 28 entry titles in earlier records join two step numbers before the first full stop; #142 stops new ones and leaves those alone.

What to make:
- `append` refuses a title that names more than one step, prints the title and one line on one entry per step, and leaves the file as it was.
- `work_history/README.md`, "Commands that create and edit": what `append` refuses.
- The same on `ko`, in a separate PR, with the Korean joining words and a Korean message.
- Outputs listed in the issue: none.

What not to make: a check that the title is a real step name, a check on when entries are added, changes to earlier records, the document rules of #141.

Done criteria: those of the issue. Means of verification: `scripts/tests/work_history.test.sh` in a temporary folder for each accepted and refused title, each new refusal test seen failing first; the issue's "How to verify" run by hand in a temporary folder. Nothing is missing.

Implementation (decided here, nothing to ask the user):
- A step number is a one or two digit number after a part name (before, after or a category code, any case). The second number may have its own part name ("DOCS 1 · after 1") or not ("before 1-5"). Rejected: any two joined numbers, because a title without a step number such as "Correction of 2026-12-22" would be refused.
- Matched by awk under LC_ALL=C with the non-ASCII joiners as UTF-8 bytes, as the Hangul check does. Rejected: bash `=~`, whose result on those characters depends on the locale.

Category: FEAT, as labelled. The script gets a new behaviour.

### 2026-12-22 16:01 before 6. Brainstorming (correction)

The number of earlier titles that join two step numbers before the first full stop is 29, not 28: the sum of the counts printed by `grep -hE "^### " work_history/0*.md` filtered for two numbers before the first full stop.

### 2026-12-22 16:01 before 7. Confirm the category

FEAT, the same as the label of the issue.

### 2026-12-22 16:02 before 8. Check past records

Searched `work_history/` for `work_history.sh` and read these:
- 0076-hangul-guard.md (FEAT): the closest one. `append` refusing a text: check before any write, awk under LC_ALL=C on UTF-8 bytes, refusal tests that compare the record with the original, and no early exit from awk. No grading there, because a script and its description are not a workflow rule.
- 0091-issue-graph.md and 0124-commit-registration-docs.md: the ko PR is made from `origin/ko` on `issue/<number>-<name>-ko` in its own worktree.
Mistake book entries to keep in mind: 4, 20, 28 and 34 (one entry for several steps), 16 and 19 (Korean quoted in this record), 11 (commit the PR url before going on).

### 2026-12-22 16:02 before 9. Write the plan

1. FEAT 1: add the tests to scripts/tests/work_history.test.sh and see the refusals fail; add `reject_joined_steps` to scripts/work_history.sh, called by `append` before any write; describe it in the script's header and in work_history/README.md. Verify: the test output before and after.
2. FEAT 2: the "Run and check" commands. Verify: exit codes.
3. FEAT 3: no external dependency; the issue's "How to verify" is run by hand anyway.
4. FEAT 4 to 6: one review by a new subagent, verified and applied.
5. after 1 and after 2: PR to main, then the Korean version from `origin/ko` in its own worktree and PR, with the Korean joining words, tests and message. Verify: the same tests and "Run and check" there.

Judgement: just right. One function and one regular expression in the place where the Hangul check already is; no option to turn it off and no list of step names.

### 2026-12-22 16:02 FEAT 1. TDD

- Tests first: 13 new checks in scripts/tests/work_history.test.sh. Before the change: 41 passed, 9 failed. The 9 are all the refusals (`-`, en dash, `~`, comma, "and", middle dot with a second part name, no full stop, the group `&` `/` "to", the group two digits, other spacing, other case, lists). The other 4 check what stays accepted, so they passed before too: one step number, no step number, hyphens and numbers after the first full stop, and a record that already has a "before 7-9." entry.
- Implementation: `reject_joined_steps` in scripts/work_history.sh, called by `append` before any write. After: 50 passed, 0 failed, exit 0.
- work_history/README.md, "Commands that create and edit": one bullet on what `append` refuses; one line in the script's header.
- Every distinct entry title in `work_history/0*.md` (59) run through `append` in a temporary folder: 10 refused, all of them titles for several steps; the other 49 accepted.
- Not checked: awk on Linux (gawk, mawk, busybox). Docker was not running, and it was not started. The expression uses only POSIX syntax and the same byte escapes as the Hangul check, which 0076 ran on all three.

### 2026-12-22 16:02 FEAT 2. Tests and checks pass

Run now, exit code read for each: `scripts/tests/work_history.test.sh` → 50 passed, 0 failed; `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed; `bash -n` on work_history.sh, project-status.sh and issue-graph.sh → exit 0 each. No skipped tests.

### 2026-12-22 16:03 FEAT 3. Real check

No external dependency. The issue's "How to verify" was run by hand in a temporary folder: "before 1-5. Receive and read" → exit 1, prints "The title names more than one step: before 1-5. Receive and read" and "Each step gets its own entry, added when that step ends.", and `cmp` with a copy taken before finds no difference; "before 6. Brainstorming" → exit 0, the entry is at the end of the record.

### 2026-12-22 16:04 FEAT 4. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | claude-opus-5-6 (inherited from this session) | about 45 s |

No high or medium findings, three low.

### 2026-12-22 16:04 FEAT 5. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | scripts/work_history.sh:46-48 | Joined numbers without a part name directly before the first one ("1-5. Receive") are accepted | not valid | Decided in before 6 and written in the README: without a part name a number is not known to be a step number, and a title without a step number has to stay accepted |
| Claude Code | scripts/work_history.sh:48 | A one-step title without a full stop is refused when a joiner and a short number follow ("after 3 - 2 findings fixed") | not valid | The issue's own rule: the whole title is read if it has no full stop. Titles in the documented format have one |
| Claude Code | scripts/tests/work_history.test.sh:216-221 | No test for a step number followed by a longer number before any full stop ("after 2 - 2026-12-22 retry") | valid | None of the accepted titles in the tests has this form |

### 2026-12-22 16:04 FEAT 6. Apply

Added the check "append accepts one step number joined to a longer number" ("after 2 - 2026-12-22 retry"). Seen failing: with the end guard removed from the expression, that check failed (50 passed, 1 failed); restored from the copy, `cmp` identical, 51 passed, 0 failed.

### 2026-12-22 16:04 after 1. Tests and checks pass

Run now, the whole "Run and check" command: exit 0; work_history.test.sh 51 passed, 0 failed; issue-graph.test.sh 50 passed, 0 failed; no skipped tests.
- Nothing deleted or renamed; the issue lists no outputs.
- No workflow document or rule changed (a script and its description in work_history/README.md), so no grading and no cold read. No step or flow changed, so the diagrams, the READMEs and the snippet stay.

### 2026-12-22 16:05 after 2. Commit · push · PR

Committed as da037aa and pushed. PR to main: https://github.com/timonPark/issue-harness/pull/143. The Korean version follows in its own PR from `origin/ko`.

### 2026-12-22 16:05 after 2. Commit · push · PR (ko)

PR to ko: https://github.com/timonPark/issue-harness/pull/144, from `origin/ko` as issue/142-one-step-entry-ko in worktree ../issue-workflow-142-one-step-entry-ko. The same check with the three Korean joining words of the issue, the message, tests and README bullet in Korean.
Run there: before the change work_history.test.sh 25 passed, 10 failed (the refusals); after, the whole "Run and check" command → exit 0, 35 and 50 passed, 0 failed. By hand in a temporary folder: a "before 1-5." title → exit 1, record unchanged.

### 2026-12-22 16:13 after 3. PR review

Gave both PR urls, said "no screen change" and that a title without a full stop such as "after 3 - 2 findings" is refused too. The user approved the merge of both.

### 2026-12-22 16:14 after 4. More work or merge

Both PRs were MERGEABLE, read before and in a separate command from each merge. #143 merged to main (squash, 0bbc3fc), #144 merged to ko (squash, 38a7600).

### 2026-12-22 16:14 after 5. Retrospective

What happened, each with its outcome:
- Pause 16:01: the user stopped the first session and this one took over. Not raised: the record let the new session continue from before 6.
- Pause at after 3, PR review. Not raised: a planned stop.
- The user asked four times about Docker, which nobody had asked for, and then said to tell only what is needed. Mistake book entry 37.
- A count in the before 6 entry was wrong (28 for 29). Mistake book entry 38; corrected in the next entry.
- Review point not applied: joined numbers without a part name are accepted. Not raised: decided in before 6 and described in the README.
- Review point not applied: a title without a full stop is refused when a short number follows. Not raised: the issue's own rule; told to the user at the PR review.
- Review point applied: a missing test. Fixed in this issue.
- Commands run again: the long outputs of the workflow document and of earlier records were cut off and read a second time in parts. Not raised: nothing was lost.

Proposals: none (this issue comes from a retrospective, so it raises none).

Not raised:
- Telling the user more than needed: mistake book entries 30 and 32 are related (long messages, explaining instead of answering). Handled in #141, which changes how messages at a stop are written.
- awk on Linux was not run: written as not checked in both PRs.

### 2026-12-22 16:14 after 6. Final record

Result: `scripts/work_history.sh append` refuses a title that names more than one step, on main (#143) and on ko (#144). Tests at after 1: 51 and 50 passed on main; 35 and 50 on ko. Mistake book entries 37 and 38 added.
