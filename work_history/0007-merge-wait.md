# #7 Merge only after waiting for MERGEABLE, and clean up only after confirming MERGED

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/7 |
| Branch | issue/7-merge-wait |
| Category | DOCS |
| Started | 2026-12-12 21:45 |
| Finished | 2026-12-13 00:15 |
| PR | https://github.com/timonPark/issue-harness/pull/15 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-12 21:46 | after 3. Waiting for PR review | 2026-12-13 00:15 |

## History

### 2026-12-12 21:45 before 1. Receive the issue identifier

#7. Proceeding in the order the user set earlier (#7 after #13).

### 2026-12-12 21:45 before 2. Read the issue

Title "Merge only after waiting for MERGEABLE, and clean up only after confirming MERGED", label DOCS, no milestone, no blocker, parent epic #6.

### 2026-12-12 21:45 before 3. Create the branch

Working tree clean. Original branch main. Created issue/7-merge-wait from latest main.

### 2026-12-12 21:45 before 4. Check out

git branch --show-current → issue/7-merge-wait

### 2026-12-12 21:45 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-12 21:46 before 6. Brainstorming

Read: docs/issue-workflow/README.md after section, docs/diagrams/issue-workflow.md, CLAUDE-snippet.md, README.md. Nothing mentions MERGEABLE or MERGED yet (grep 0 hits).

Play-back: prevent a merge right after a push from failing with "Base branch was modified", and prevent the issue from being closed and the branch deleted when the merge failed.

Mismatches: none. Stopping on `CONFLICTING` is a stop for an abnormal situation, like "a blocker is open" in before 2, so it is not added to the four places that wait for the user. In the diagram it goes in as a dotted line, like the HALT in before. `mergeable` is `UNKNOWN` while GitHub is still computing, so waiting means checking again when it is `UNKNOWN`.

Questions to ask: none.

- To make: in docs/issue-workflow/README.md, the what-to-do and done state of after step 4, one line in the after rules list, and the CONFLICTING stop at A4 in docs/diagrams/issue-workflow.md. Outputs: none.
- Not to make: guidance to rerun the same command when a merge fails (out of scope), scripts.
- Done criteria: the issue's three done-criteria lines. Check with `grep -n "MERGEABLE\|MERGED" docs/issue-workflow/README.md`.
- Category: DOCS.

### 2026-12-12 21:46 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-12 21:46 before 8. Check past records

work_history/0013-claude-settings.md (CHORE). No overlapping DOCS record. In after 4 of 0013, the state after the merge (MERGED) was confirmed and cleanup was run separately, which is the same approach as this rule.

### 2026-12-12 21:46 before 9. Write the plan

1. Fix the what-to-do and done state of after step 4 → check: grep shows the step 4 line
2. Add "steps 7-9 only after confirming MERGED, not chained in one command line" to the after rules list → check: grep shows the rule line
3. Add the CONFLICTING stop at A4 in the diagram → check: there is a dotted line to HALT
4. Run and check

### 2026-12-12 21:46 DOCS 1. Write the documents

- docs/issue-workflow/README.md after step 4: after pushing the pause record, wait until `mergeable` becomes `MERGEABLE` (check again if `UNKNOWN`); if `CONFLICTING`, stop and report. The done state is `state` being `MERGED`.
- After rules list: steps 7-9 only after confirming `MERGED`; merge and cleanup are not chained in one command line.
- docs/diagrams/issue-workflow.md: `A4 -. "CONFLICTING" .-> HALT`.
- Check: grep -n "MERGEABLE\|MERGED" → line 86 (step 4), line 116 (rule). grep CONFLICTING in the diagram → line 43.

### 2026-12-12 21:46 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on both scripts → no errors.

### 2026-12-12 21:46 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/15

### 2026-12-13 00:15 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:15 after 4. Merge

pr view 15 → MERGEABLE (right on the first check). After gh pr merge 15 --squash, state → MERGED. Following the rule this issue created, merge and cleanup were run separately.

### 2026-12-13 00:15 after 5. Retrospective

None.

- The only stop was the one PR review, and no command had to be fixed and rerun.

### 2026-12-13 00:15 after 6. Final record

PR #15 merged. Waiting for MERGEABLE and confirming MERGED in after step 4, the cleanup rule, and the CONFLICTING stop in the diagram are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
