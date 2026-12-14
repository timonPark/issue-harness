# #12 Walk through screen-changing issues in the order they are used

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/12 |
| Branch | issue/12-follow-screen |
| Category | DOCS |
| Started | 2026-12-13 00:31 |
| Finished | 2026-12-13 00:34 |
| PR | https://github.com/timonPark/issue-harness/pull/23 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:31 | after 3. Waiting for PR review | 2026-12-13 00:34 |

## History

### 2026-12-13 00:31 before 1. Receive the issue identifier

#12. Said #12 would be next after #5, and the user answered "Yes, please merge it".

### 2026-12-13 00:31 before 2. Read the issue

Title "Walk through screen-changing issues in the order they are used", label DOCS, no milestone, no blockers, no comments, parent epic #6.

### 2026-12-13 00:31 before 3. Create the branch

Working tree clean. Original branch main. Created issue/12-follow-screen from latest main.

### 2026-12-13 00:31 before 4. Check out

git branch --show-current → issue/12-follow-screen

### 2026-12-13 00:31 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:31 before 6. Brainstorming

Read: docs/issue-workflow/brainstorming.md steps 2 and 4 (including the check #2 added).

Play-back: in issues that change a screen, prevent awkward behaviour from surviving several issues because only the record was looked at. Walk through it in the order the user uses it, and if it is awkward, ask whether it may be changed.

Mismatches: #2 added "do not ask about implementation details" to step 4. Awkward behaviour on a screen is behaviour the user experiences, and changing it changes the issue or an earlier decision, so it is not an implementation detail. No conflict.

Questions: none.

- What to make: in brainstorming.md step 2, walk through the screen in the order it is used, ask in step 4 if it is awkward, skip it if the screen does not change. Outputs: none.
- What not to make: asking about the look and styling mood of new screens (out of scope).
- Done criteria: the two lines in the issue.
- Category: DOCS.

### 2026-12-13 00:31 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:31 before 8. Check past records

0002-check-before-asking.md (same brainstorming.md step 4), 0005-screen-change.md (whether the screen changes). Same procedure.

### 2026-12-13 00:31 before 9. Write the plan

1. brainstorming.md step 2 → check: grep -n "walk through" (originally Korean)
2. Run and check

### 2026-12-13 00:31 DOCS 1. Write the documents

brainstorming.md line 14, step 2: for an issue that changes a screen, walk through it in the order it is used (on arrival, what is pressed, leaving and coming back), ask in step 4 if it is awkward, skip it for issues that do not change a screen (including repositories without a screen). Check: grep -n "walk through" (originally Korean) → line 14.

### 2026-12-13 00:31 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: none. Outputs: none.

### 2026-12-13 00:31 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/23

### 2026-12-13 00:34 after 3. PR review

The user approved with "Yes, please merge it".

### 2026-12-13 00:34 after 4. Merge

pr view 23 → MERGEABLE. After gh pr merge 23 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:34 after 5. Retrospective

None.

### 2026-12-13 00:34 after 6. Final record

PR #23 merged. Walking through the screen in brainstorming step 2 is in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
