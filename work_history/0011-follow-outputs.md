# #11 Follow outputs from brainstorming through review and after 1

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/11 |
| Branch | issue/11-follow-outputs |
| Category | DOCS |
| Started | 2026-12-13 00:25 |
| Finished | 2026-12-13 00:27 |
| PR | https://github.com/timonPark/issue-harness/pull/20 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:26 | after 3. Waiting for PR review | 2026-12-13 00:27 |

## History

### 2026-12-13 00:25 before 1. Receive the issue identifier

#11. Following the order agreed earlier (#11 after #4), the user approved merging #4.

### 2026-12-13 00:25 before 2. Read the issue

Title "Follow outputs from brainstorming through review and after 1", label DOCS, no milestone, no blockers, no comments, parent epic #6.

### 2026-12-13 00:25 before 3. Create the branch

Working tree clean. Original branch main. Created issue/11-follow-outputs from latest main.

### 2026-12-13 00:25 before 4. Check out

git branch --show-current → issue/11-follow-outputs

### 2026-12-13 00:25 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:25 before 6. Brainstorming

Read: docs/issue-workflow/brainstorming.md step 6, the "Look for" list in the docs/issue-workflow/code-review.md template, docs/issue-workflow/README.md step after 1, the "Inputs and outputs" section of the sub-issue template in registration.md.

Play-back: follow what an issue said it would output through to the end of processing and check it, catch in review where it does not match the open issues that receive it, and stop deleted or renamed names from staying in guide documents.

Mismatches: none. The places to search for old names are `CLAUDE.md` and the "Read first" setting, without naming specific paths. The "four things" in step 6 stay four (copying the outputs goes inside What to make).

Questions: none.

- What to make: in brainstorming.md step 6 "What to make", copy the outputs; "Look for" item 5 in code-review.md; what to do and done state of step after 1 in README.md. Outputs of this issue: none (the issue's "Inputs and outputs").
- What not to make: changes to the "Inputs and outputs" section of the sub-issue template (out of scope).
- Done criteria: the four lines in the issue. Check with grep -n "Outputs" (originally Korean) on the three documents.
- Category: DOCS.

### 2026-12-13 00:25 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:25 before 8. Check past records

0004-review-no-tests.md (changed the same code-review.md template). 0003, 0007, 0009, 0010 also changed workflow documents. Same procedure.

### 2026-12-13 00:25 before 9. Write the plan

1. brainstorming.md step 6 → check: grep
2. code-review.md Look for item 5 → check: grep
3. README.md step after 1 → check: grep, old names and outputs in the done state
4. Run and check

### 2026-12-13 00:25 DOCS 1. Write the documents

- brainstorming.md line 19: in What to make, copy each output from "Inputs and outputs" (step after 1 checks it).
- code-review.md line 26: Look for item 5, whether the outputs do not match how an open issue that receives them (gh issue list) uses them.
- README.md line 83: in step after 1, search for old names in CLAUDE.md and the "Read first" setting and fix them, check the outputs. Done state "everything passed, no old names remain in the documents, and every output exists".
- Check: grep -n "Outputs" (originally Korean) on the three documents → lines 19, 26, 83.

### 2026-12-13 00:25 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: none. Outputs: none (the issue's Inputs and outputs).

### 2026-12-13 00:26 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/20

### 2026-12-13 00:27 after 3. PR review

The user approved with "Yes, merge it".

### 2026-12-13 00:27 after 4. Merge

pr view 20 → MERGEABLE. After gh pr merge 20 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:27 after 5. Retrospective

None.

### 2026-12-13 00:27 after 6. Final record

PR #20 merged. Copying outputs in brainstorming, review Look for item 5, and the old-name and output check in step after 1 are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
