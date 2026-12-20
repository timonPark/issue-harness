# #77 Judge over/under-engineering when writing the plan (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/77 |
| Branch | issue/77-plan-size-judgement |
| Category | |
| Started | 2026-12-20 17:55 |
| Finished | 2026-12-20 17:59 |
| PR | https://github.com/timonPark/issue-harness/pull/82 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-20 17:57 | after 3. Waiting for PR review (main #82, ko #83) | 2026-12-20 17:58 |

## History

### 2026-12-20 17:56 before 1. Receive the issue identifier

#77. Given by the user in this session (sub-issue of epic #75).

### 2026-12-20 17:56 before 2. Read the issue

Title as above, label DOCS, no milestone, no comments, parent epic #75. Blocker #78 is CLOSED.

### 2026-12-20 17:56 before 3. Create the branch

Original folder /Users/2309-n0018/Project/issue-workflow (untracked .claude/issue-briefs/ left as is). Created issue/77-plan-size-judgement from latest origin/main in worktree ../issue-workflow-77-plan-size-judgement.

### 2026-12-20 17:56 before 4. Go into the worktree

In the worktree; git branch --show-current is issue/77-plan-size-judgement.

### 2026-12-20 17:56 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-20 17:56 before 6. Brainstorming

- Read: docs/issue-workflow/README.md before 9, brainstorming.md, docs/diagrams/issue-workflow.md, CLAUDE-snippet.md and README summaries (grep for "plan").
- Now: before 9 asks for ordered work with a way to verify each step; nothing judges the plan's size.
- Content: fits. Only README.md:72 (before 9 row) names the step's content; the diagram box "9. Write the plan" and the summaries do not change.
- Wording proposed to the user and accepted: "What to do" adds "Then judge the plan as over-engineered, under-engineered or just right, with the reason in one or two lines. If it is not just right, change the plan before going on."; "Done when" becomes "A plan with a way to verify each step, and its judgement with the reason, is in the record".
- Not to make: code review judgement, diagrams, snippet and README summaries.
- Done criteria: the four in the issue. Means of verification: read before 9 on main and ko; "Run and check" on both branches.

### 2026-12-20 17:56 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-20 17:56 before 8. Check past records

Overlap: 0072-claude-rules-count.md and 0078-worktree-per-issue.md (main PR then ko PR on branch issue/<n>-<name>-ko from origin/ko, record on main only; mistake book 9-12: avoid colliding branch names, no "Closes" in PR bodies, commit the PR url before switching, merge only on MERGEABLE).

### 2026-12-20 17:56 before 9. Write the plan

DOCS:
1. docs/issue-workflow/README.md row 9: add the judgement to "What to do" and "Done when". Check: read the row.
2. after 1 (Run and check, review); PR to main.
3. ko: worktree on branch issue/77-plan-size-judgement-ko from origin/ko, same row in Korean, Run and check, PR to ko.
4. Both PRs to the user's review together.

Judgement: just right. One table row on each branch, as the issue scopes it; no step, diagram or summary changes are needed because the step box stays the same.

### 2026-12-20 17:56 DOCS 1. Write the documents

docs/issue-workflow/README.md before 9: "What to do" now ends with the judgement (over-engineered, under-engineered or just right, reason in one or two lines; change the plan if not just right); "Done when" includes the judgement with the reason. No other file changed.

### 2026-12-20 17:56 after 1. Tests and checks pass

- scripts/tests/work_history.test.sh -> 21 passed, 0 failed, no skipped
- bash -n scripts/work_history.sh scripts/project-status.sh -> pass
- No file or step renamed, so no old-name search. Outputs: none.
- Hangul check (perl \p{Hangul}) on this record and docs/issue-workflow/README.md -> none.
- Grading (workflow document changed): no mistake book entry (1-12) is about the size of a plan, so none related. Entry 1 (diagrams and summaries) does not apply: the step box and its name are unchanged.

### 2026-12-20 17:56 after 2. Commit · push · PR

Committed and pushed; PR https://github.com/timonPark/issue-harness/pull/82 to main.

### 2026-12-20 17:57 after 2. Commit · push · PR (ko)

ko: worktree ../issue-workflow-77-plan-size-judgement-ko on branch issue/77-plan-size-judgement-ko from origin/ko; same row in Korean; work_history.test.sh 20 passed, 0 failed, no skipped; bash -n pass. PR https://github.com/timonPark/issue-harness/pull/83 to ko.

### 2026-12-20 17:57 after 3. PR review

Both PR urls given to the user; no screen change.

### 2026-12-20 17:58 after 4. More work or merge

User approved both PRs with no other feedback. Merging main #82 and ko #83 after MERGEABLE.

### 2026-12-20 17:59 after 5. Retrospective

Proposals: none.

Not raised:
- My first Hangul check (awk with a [가-힣] range) matched every line because macOS awk compared bytes; caught it from the impossible count and redid it with perl \p{Hangul}, which found none. Already being prevented: epic #75 puts a Hangul-rejecting check into "Run and check" on main (#76), which replaces the hand check.
- One Edit was refused because the file had not been read through the tool first; a tool rule, no effect on the workflow.

Mistake book: no wrong action that reached a commit, PR or record, so no entry. Grading had no related entry, so no blocked lines.

### 2026-12-20 17:59 after 6. Final record

Result: main PR #82 and ko PR #83 squash-merged. before 9 "Write the plan" now asks for an over/under-engineering judgement with a reason and to change the plan when it is not just right; "Done when" includes the judgement. Done criteria: all four met (row on main and ko; Run and check passed on both: main 21 passed, ko 20 passed, no skipped).

### 2026-12-20 17:59 after 6. Final record (correction)

Correction to after 5: the after 5 entry itself contains Hangul (the two syllables of the awk character range it quotes), so this record breaks the English-only rule. Earlier lines are never changed, so it stays. The after 5 line "no wrong action that reached a commit, PR or record" is wrong: it is mistake book entry 13 (recurrence of 2, 5 and 8). The Hangul check run before that commit filtered out exactly that line with `grep -v`, so it reported nothing.

Not raised (added):
- Hangul written into the record while describing the failed check: my mistake; CLAUDE-snippet.md "Language" already says records are in English. Already being prevented: #76 makes work_history.sh refuse Hangul in appended text, which would have refused this entry.
