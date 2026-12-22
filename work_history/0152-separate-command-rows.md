# #152 Say in after 2 and after 4 that each command runs on its own

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/152 |
| Branch | issue/152-separate-command-rows |
| Category | DOCS |
| Started | 2026-12-22 16:29 |
| Finished | 2026-12-22 16:32 |
| PR | https://github.com/timonPark/issue-harness/pull/153 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 16:31 | after 3. Waiting for PR review of #153 (main) and #154 (ko) | 2026-12-22 16:31 |

## History

### 2026-12-22 16:29 before 1. Receive the issue identifier

#152, registered in this session from proposal 3 of the retrospective of #127, narrowed and accepted by the user, who said to register it and start at once.

### 2026-12-22 16:29 before 2. Read the issue

#152, OPEN, label DOCS, parent #151, no blockers, no milestone, no comments (`gh issue view 152 --json ...`).

### 2026-12-22 16:29 before 3. Create the branch

No earlier branch, worktree or record. Original folder: /Users/2309-n0018/Project/issue-workflow (main). Worktree ../issue-workflow-152-separate-command-rows on issue/152-separate-command-rows from origin/main (7fcb9f3, with #126 merged).

### 2026-12-22 16:29 before 4. Go into the worktree

`git branch --show-current` is issue/152-separate-command-rows. "Worktree setup" is `none`.

### 2026-12-22 16:29 before 5. Create the record · mark in progress

This record. "GitHub project" is `none`.

### 2026-12-22 16:29 before 6. Brainstorming

The rule "Separate commands" exists but is not read at the moment the commands are run; the two rows where they are run get it. The text can be written as the issue says.

- Mismatch: the rule says "the result of the check or record command before it", which leaves out a commit before a push. It becomes "the command before it", so the rows can point to the rule. Nothing to ask the user.
- What to make: the after 2 row, the after 4 row and the rule in `docs/issue-workflow/README.md`; the same in Korean on `ko`. Outputs in the issue: none.
- What not to make: other rows, a script or hook, diagrams and README summaries (no step, order or condition changes, so the flow is the same).
- Done criteria: the five of the issue. Means of verification: reading the rows, "Run and check", the cold read with the two cases.
- Category: DOCS.

### 2026-12-22 16:29 before 7. Confirm the category

DOCS, the same as the label.

### 2026-12-22 16:29 before 8. Check past records

`grep -l "Separate commands" work_history/0*.md`: 0096-merge-approval.md (made the rule), 0124-commit-registration-docs.md and 0127-decision-records.md (procedure for main then ko, and the proposal this issue comes from).

### 2026-12-22 16:29 before 9. Write the plan

1. Change the rule and the two rows. Verify: `git diff` shows three changed lines in one file.
2. after 1: "Run and check", grading, cold read with the two cases.
3. Pull requests on main and ko, one review stop.

Judgement: just right. Three sentences; the rows point to the rule and do not repeat its reason.

### 2026-12-22 16:29 DOCS 1. Write the documents

`docs/issue-workflow/README.md`: "Separate commands" names creating a PR and says "the command before it"; the after 2 and after 4 rows each end with one sentence that names their commands and points to the rule.

### 2026-12-22 16:30 after 1. Tests and checks pass

Run after the last edit:
- main worktree: `work_history.test.sh` 51 passed, 0 failed; `issue-graph.test.sh` 50 passed, 0 failed; `bash -n` on the three scripts exit 0.
- ko worktree: 35 and 50 passed, 0 failed; `bash -n` exit 0.
- No skipped tests. No diagram changed. `CLAUDE.md` and the snippet did not change.

**Cold read** by a subagent with only the documents: both cases answered as the issue expects. Nine points, two applied:

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | Whether `git add` may go with the commit | Valid | Now in "Separate commands" |
| 1 | Whether `set` and `append` may share a call | Not valid | The rule is about commits, pushes, PRs and merges |
| 1 | No literal commands for commit, push, PR | Not valid | Not needed to follow the rule |
| 1 | PR url in the header or in the history | Not valid | work_history/README.md names the header cell, after 2 the history |
| 1 | Reading a bad result does not say to fix it first | Valid | Now "and fixed any problem it shows" |
| 2 | Whether a polling loop is allowed | Not valid | "each `mergeable` check" in its own command answers it |
| 2 | How long to wait on `UNKNOWN` | Not valid | True, but it has not been a problem; "check again shortly" stands |
| 2 | The `MERGED` check is not in the list | Not valid | It is a check; the merge is alone either way |
| 2 | Filling the resume time is not repeated here | Not valid | "When stopping" says it |

**Grading with the mistake book:**

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 12 | Merged after a check that did not say MERGEABLE | after 4 row | blocked | The row itself separates the check and the merge |
| 16 | Pushed in the same command as the check | "Separate commands", after 2 row | blocked | The result is read and problems fixed first |
| 19 | Put the commit and push after a refused record command | the same | blocked | The same |
| 41 | Ran a merge in the same call as the check | after 4 row | blocked | The same as 12 |
| 44 | Ran a commit and a push in one call | after 2 and after 4 rows | blocked | Both rows name them |

### 2026-12-22 16:31 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/153 (commit 25baf29).
- ko: https://github.com/timonPark/issue-harness/pull/154, from `origin/ko` as `issue/152-separate-command-rows-ko` in worktree `../issue-workflow-152-separate-command-rows-ko` (commit 6007d97).

### 2026-12-22 16:31 after 3. PR review

Told the user both pull request urls, what changed and what was not checked, and stopped. No screen change. The user's reply in the conversation approved the merge of both.

### 2026-12-22 16:32 after 4. More work or merge

Both OPEN with no reviews and no comments on GitHub; the approval is the user's reply in the conversation. #153 read UNKNOWN after the push of the approval record, then MERGEABLE; merged with squash, then #154 (MERGEABLE) the same way, each commit, push, check and merge in its own command. `gh pr view --json state`: MERGED for both.

### 2026-12-22 16:32 after 5. Retrospective

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- User: review the retrospective proposals and mark each as suitable or not. Three of the four of #127 that I had recommended did not hold up (before 1): Not raised, retrospective issue; mistake book entry 50
- Seven cold-read points not applied: Not raised, not valid
- Commands fixed and run again: none
- "Separate commands" said only "check or record command before it", which left out a commit before a push (gap met in before 6): fixed in this issue

Search of the mistake book for "recommend": entries 23, 26 and 30 have the word; 26 is related (a recommendation given without checking its grounds).

Proposals: none

Not raised:
- Proposals recommended without weighing whether they would work: retrospective issue

### 2026-12-22 16:32 after 6. Final record

Result: the after 2 and after 4 rows say that each commit, push, PR creation, `mergeable` check and merge runs in its own command, and point to "Separate commands". Merged as #153 (main) and #154 (ko). Mistake book: entry 50, and entries 12, 16, 19, 41 and 44 marked blocked.
