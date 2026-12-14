# #2 Before asking, check whether the documents answer it or it can be checked directly

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/2 |
| Branch | issue/2-check-before-asking |
| Category | DOCS |
| Started | 2026-12-13 00:27 |
| Finished | 2026-12-13 00:29 |
| PR | https://github.com/timonPark/issue-harness/pull/21 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:28 | after 3. Waiting for PR review | 2026-12-13 00:29 |

## History

### 2026-12-13 00:28 before 1. Receive the issue identifier

#2. Said the remaining four issues can go in any order and would proceed in number order starting from #2; the user answered "Yes, merge it".

### 2026-12-13 00:28 before 2. Read the issue

Title "Before asking, check whether the documents answer it or it can be checked directly", label DOCS, no milestone, no blocker, parent epic #1. One comment: the scope merged from #6 (in brainstorming step 4, do not ask about implementation details, only report the result) and one added line of done criteria.

### 2026-12-13 00:28 before 3. Create the branch

Working tree clean. Original branch main. Created issue/2-check-before-asking from latest main.

### 2026-12-13 00:28 before 4. Check out

git branch --show-current → issue/2-check-before-asking

### 2026-12-13 00:28 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:28 before 6. Brainstorming

Read: docs/issue-workflow/brainstorming.md steps 4 and 5, docs/issue-workflow/categories.md RESEARCH, the issue comment.

Play-back: things the documents answer or that can be checked directly, and implementation details, are not handed to the user; only what only the user can do is left to the user.

Gaps: the existing sentence in step 4 "Where the documents or the issue already answer, use that answer" (originally Korean) overlaps the first check. Put the issue into the first check ("Do the documents answer it?") and merge them into one.

Questions: none.

- Will make: in brainstorming.md step 4, three checks before asking (Do the documents answer it? Can it be checked directly? Is it an implementation detail?) and "What is left to the user is what only the user can do". In categories.md RESEARCH 1, look first at whether it can be done directly, and what only the user can do. Outputs: none.
- Will not make: changes to the registration.md play-back, a browser tool item in the settings table (out of scope).
- Done criteria: the issue's three lines + one line from the comment. No specific service or tool names.
- Category: DOCS.

### 2026-12-13 00:28 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:28 before 8. Check past records

0011-follow-outputs.md (changed the same brainstorming.md). Same procedure as 0010 and other workflow document changes.

### 2026-12-13 00:28 before 9. Write the plan

1. brainstorming.md step 4 → verify: the three checks and the sentence about what only the user can do
2. categories.md RESEARCH 1 → verify: two sentences
3. Specific names → verify: grep "Toss\|Aside" (originally Korean) 0 hits
4. Run and check

### 2026-12-13 00:28 DOCS 1. Write the documents

- brainstorming.md step 4: three checks before asking or requesting a check (Do the documents answer it? · Can it be checked directly? · Is it an implementation detail?) and "What is left to the user is what only the user can do". Merged the existing "Where the documents or the issue already answer, use that answer" (originally Korean) into the first check.
- categories.md RESEARCH 1: before requesting a check, see whether it can be done directly; what the user does is what only the user can do.
- Verify: grep "Toss\|Aside" (originally Korean) on the two documents → 0 hits.

### 2026-12-13 00:28 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: none. Outputs: none.

### 2026-12-13 00:28 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/21

### 2026-12-13 00:29 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:29 after 4. Merge

pr view 21 → MERGEABLE. After gh pr merge 21 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:29 after 5. Retrospective

None.

### 2026-12-13 00:29 after 6. Final record

PR #21 merged. The three checks before asking in brainstorming step 4 and the direct check in RESEARCH 1 are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
