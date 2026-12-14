# #3 Add "No values written before the research?" to the draft check

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/3 |
| Branch | issue/3-draft-check |
| Category | DOCS |
| Started | 2026-12-13 00:18 |
| Finished | 2026-12-13 00:20 |
| PR | https://github.com/timonPark/issue-harness/pull/17 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:18 | after 3. Waiting for PR review | 2026-12-13 00:20 |

## History

### 2026-12-13 00:18 before 1. Receive the issue identifier

#3. The user said "Yes" to doing #3 after #10.

### 2026-12-13 00:18 before 2. Read the issue

Title "Add 'No values written before the research?' to the draft check", label DOCS, no milestone, no blocker, no comments, parent epic #1. Blocks #9.

### 2026-12-13 00:18 before 3. Create the branch

Working tree clean. Original branch main. Created issue/3-draft-check from latest main.

### 2026-12-13 00:18 before 4. Check out

git branch --show-current → issue/3-draft-check

### 2026-12-13 00:18 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:18 before 6. Brainstorming

Read: the cutting rules, the draft check (1–8) and fresh eyes in docs/issue-workflow/registration.md. The body of #9 (it sets the next draft check number after #3's number 9). No place in docs/diagrams or skills states the number of draft checks ("eight" (originally Korean) etc.).

Play-back: stops an issue blocked by RESEARCH from writing in advance the values the research will confirm, which leaves wrong facts in the issue.

Gaps: none. It is a check that follows cutting rule 4 ("An issue that relies on unconfirmed facts is blocked by RESEARCH" (originally Korean)).

Questions: none.

- Will make: draft check 9 "No values written before the research?". Outputs: the number 9 (#9 uses the next number).
- Will not make: changes to "Fresh eyes" (out of scope).
- Done criteria: grep -n "value before the research" (originally Korean) docs/issue-workflow/registration.md shows number 9.
- Category: DOCS.

### 2026-12-13 00:18 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:18 before 8. Check past records

0007, 0010 (DOCS, adding one rule line to a workflow document). Same procedure: change the document → verify with grep → run and check.

### 2026-12-13 00:18 before 9. Write the plan

1. Add number 9 after draft check 8 → verify: grep -n "value before the research" (originally Korean)
2. Run and check

### 2026-12-13 00:18 DOCS 1. Write the documents

Added number 9 "No values written before the research?" after draft check 8 in docs/issue-workflow/registration.md. Verify: grep -n "value before the research" (originally Korean) → line 89.

### 2026-12-13 00:18 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.

### 2026-12-13 00:18 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/17

### 2026-12-13 00:20 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:20 after 4. Merge

pr view 17 → MERGEABLE. After gh pr merge 17 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:20 after 5. Retrospective

None.

### 2026-12-13 00:20 after 6. Final record

PR #17 merged. Draft check 9 "No values written before the research?" is in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
