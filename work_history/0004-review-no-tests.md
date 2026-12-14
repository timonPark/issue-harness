# #4 Tell review tools not to run tests

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/4 |
| Branch | issue/4-review-no-tests |
| Category | DOCS |
| Started | 2026-12-13 00:23 |
| Finished | 2026-12-13 00:25 |
| PR | https://github.com/timonPark/issue-harness/pull/19 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:24 | after 3. Waiting for PR review | 2026-12-13 00:25 |

## History

### 2026-12-13 00:24 before 1. Receive the issue identifier

#4. Following the order set earlier (#4 after #9), the user approved merging #9.

### 2026-12-13 00:24 before 2. Read the issue

Title "Tell review tools not to run tests", label DOCS, no milestone, no blocker, no comments, parent epic #1.

### 2026-12-13 00:24 before 3. Create the branch

Working tree clean. Original branch main. Created issue/4-review-no-tests from latest main.

### 2026-12-13 00:24 before 4. Check out

git branch --show-current → issue/4-review-no-tests

### 2026-12-13 00:24 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:24 before 6. Brainstorming

Read: the code review section and the template in docs/issue-workflow/code-review.md, the stage order of FEAT, FIX and REFACTOR in docs/issue-workflow/categories.md.

Play-back: stops review tools running at the same time from breaking the same test resources, reporting failures that do not exist and taking long. The results are already in the record.

Gaps: none. In all three categories in categories.md, "Code review" comes after "Tests and checks pass", so the results are in the record at review time. The template's "4. Missing tests" (originally Korean) is checked by reading, so it stays as is.

Questions: none.

- Will make: replace the parenthesised sentence in the template's first paragraph with "Do not run tests or checks either" + two reasons. The default setting (one subagent) uses the same template, so nothing else to write. Outputs: none.
- Will not make: example run commands per tool (out of scope), changes to categories.md.
- Done criteria: the issue's three lines.
- Category: DOCS.

### 2026-12-13 00:24 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:24 before 8. Check past records

0003, 0007, 0009, 0010 (workflow document changes). Follow the same procedure.

### 2026-12-13 00:24 before 9. Write the plan

1. Change the sentence in the code-review.md template → verify: grep "fine to run" (originally Korean) 0 hits, grep "do not run" (originally Korean) 1 hit
2. Check the order in categories.md → verify: in all three categories, code review comes after checks pass
3. Run and check

### 2026-12-13 00:24 DOCS 1. Write the documents

- docs/issue-workflow/code-review.md template line 15: replaced "(it is fine to run the tests)" (originally Korean) with "Do not run tests or checks either" (originally Korean) and the reasons (reviews running at once break each other; the results are in the record's "Tests and checks pass" history entry).
- Verify: grep -c "fine to run" (originally Korean) → 0. grep -n "do not run" (originally Korean) → line 15. categories.md lines 13–14, 24–25, 32–33: in all three categories, code review comes after checks pass (not changed).

### 2026-12-13 00:24 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.

### 2026-12-13 00:24 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/19

### 2026-12-13 00:25 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:25 after 4. Merge

pr view 19 → MERGEABLE. After gh pr merge 19 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:25 after 5. Retrospective

None.

### 2026-12-13 00:25 after 6. Final record

PR #19 merged. The no-tests sentence in the review instruction template is in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
