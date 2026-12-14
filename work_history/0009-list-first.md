# #9 Get the sub-issue list confirmed first, and ask about decisions that narrow the scope

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/9 |
| Branch | issue/9-list-first |
| Category | DOCS |
| Started | 2026-12-13 00:21 |
| Finished | 2026-12-13 00:23 |
| PR | https://github.com/timonPark/issue-harness/pull/18 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:22 | after 3. Waiting for PR review | 2026-12-13 00:23 |

## History

### 2026-12-13 00:21 before 1. Receive the issue identifier

#9. The order agreed on was to move on right after finishing #3 (the user: "Yes, please merge").

### 2026-12-13 00:21 before 2. Read the issue

Title "Get the sub-issue list confirmed first, and ask about decisions that narrow the scope", label DOCS, no milestone, blocker #3 CLOSED, no comments, parent epic #6.

### 2026-12-13 00:21 before 3. Create the branch

Working tree clean. Original branch main. Created issue/9-list-first from latest main.

### 2026-12-13 00:21 before 4. Check out

git branch --show-current → issue/9-list-first

### 2026-12-13 00:21 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:21 before 6. Brainstorming

Read: docs/issue-workflow/registration.md (principles, order, draft check, epic template), docs/diagrams/issue-registration.md, .claude/skills/issue-new/SKILL.md, the registration diagram in README.md, the registration summary in CLAUDE-snippet.md.

Play-back: prevent the user from seeing how things were split only late when there are several sub-issues, the implementing side narrowing the scope or writing the user's examples down as the scope, and rules that also apply outside the epic being buried only in the epic.

Mismatches: the list check is a new place in registration that waits for the user. Following the code rules ("when the flow changes, fix the diagram, README and CLAUDE-snippet summary together"), besides the diagram the issue names, the README registration diagram, the CLAUDE-snippet registration summary and the stop guidance in the issue-new skill are also fixed. The last line of the order section ("what was approved covers only what was shown then") and "does not replace step 7" mean the same thing, so they do not conflict.

Questions to ask: none.

- To make: one rule line in the order section (list first, skip if there is one, does not replace step 7), two principle lines, draft check 10 "is there anywhere narrower than the requirements", the list-check wait in the registration diagram, the README registration diagram, the CLAUDE-snippet summary and the issue-new skill. Inputs: item 9 from #3 (confirmed it is in main).
- Not to make: changes to the content of the step 7 user check (out of scope).
- Done criteria: the issue's four lines. Check with grep -n "the list first\|narrowed" (originally Korean) docs/issue-workflow/registration.md.
- Category: DOCS.

### 2026-12-13 00:21 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:21 before 8. Check past records

0003-draft-check.md (added draft check 9; this time's 10 comes after it). 0007 and 0010 also change workflow documents. Following the same procedure.

### 2026-12-13 00:21 before 9. Write the plan

1. registration.md: two principle lines, one order rule line, draft check 10 → check: grep -n "the list first\|narrowed" (originally Korean)
2. List-check wait in docs/diagrams/issue-registration.md → check: it is in a yellow box
3. README registration diagram, CLAUDE-snippet summary, issue-new skill → check: grep "list" (originally Korean)
4. Run and check

### 2026-12-13 00:22 DOCS 1. Write the documents

- registration.md principle "An epic is a record of decisions": ask about decisions that narrow the scope · the user's examples are not the scope; rules that also apply outside the epic go into Read first or CLAUDE.md when publishing (two lines).
- registration.md order rule: if step 5 has two or more, check the list before the bodies, does not replace step 7, skip if there is one (line 55).
- registration.md draft check 10 "is there anywhere narrower than the requirements" (line 93).
- docs/diagrams/issue-registration.md: R5 → LIST (waiting for list check, yellow box) → sub-issue bodies → R6. If there is one, straight to the body.
- R5L (list check, yellow box) in the README.md registration diagram, the CLAUDE-snippet.md registration summary, and a list-check stop in item 3 of .claude/skills/issue-new/SKILL.md.
- Check: grep -n "the list first\|narrowed" → line 55, line 93.

### 2026-12-13 00:22 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on both scripts → no errors.

### 2026-12-13 00:22 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/18

### 2026-12-13 00:23 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:23 after 4. Merge

pr view 18 → MERGEABLE. After gh pr merge 18 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:23 after 5. Retrospective

None.

Not raised:
- I wrote the record file's title differently from the issue title and then fixed it with sed: my mistake. The issue title had already been read in before 2.

### 2026-12-13 00:23 after 6. Final record

PR #18 merged. Confirming the list first in registration, the two scope-narrowing principle lines, draft check 10, and the diagram, summary and skill changes are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
