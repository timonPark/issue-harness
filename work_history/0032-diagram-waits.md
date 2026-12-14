# #32 Add the real check's stop and the screen question to the processing diagram

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/32 |
| Branch | issue/32-diagram-waits |
| Category | DOCS |
| Started | 2026-12-13 01:02 |
| Finished | 2026-12-13 01:03 |
| PR | https://github.com/timonPark/issue-harness/pull/33 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 01:03 | after 3. Waiting for PR review | 2026-12-13 01:03 |

## History

### 2026-12-13 01:02 before 1. Receive the issue identifier

#32. The user accepted the diagram check results (two places) with "Yes, please fix them". Registered as a standalone DOCS issue.

### 2026-12-13 01:02 before 2. Read the issue

Title "Add the real check's stop and the screen question to the processing diagram", label DOCS, no milestone, no blocker, no comments, no epic.

### 2026-12-13 01:02 before 3. Create the branch

Working tree clean. Original branch main. Created issue/32-diagram-waits from latest main.

### 2026-12-13 01:02 before 4. Check out

git branch --show-current → issue/32-diagram-waits

### 2026-12-13 01:02 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 01:02 before 6. Brainstorming

Read: all three diagrams in docs/diagrams/, FEAT step 3 in categories.md, steps 2 and 4 of brainstorming.md, the summary diagram in the README.

Play-back: put into the diagram the stop (irreversible actions in FEAT's real check) and the reason for asking (awkward spots on screen) that are in the text but missing from the processing diagram.

Mismatches: none. The registration diagram (#9 applied), the structure review diagram, and the other parts of the processing diagram (#7 CONFLICTING applied, restart, code review, project status) match the text. The README summary diagram does not draw the stopping places in detail, so it is left as is.

Questions to ask: none.

- To make: FEAT -. irreversible action .-> REALW (yellow box) --> FEAT, and the label of the B6 → ASK arrow. Outputs: none.
- Not to make: the README summary diagram, other diagrams.
- Done criteria: the issue's two lines.
- Category: DOCS.

### 2026-12-13 01:02 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 01:02 before 8. Check past records

0007-merge-wait.md (added A4's CONFLICTING dotted line to the same diagram). Same approach (dotted line + yellow box class).

### 2026-12-13 01:02 before 9. Write the plan

1. Two places in the diagram → check: grep REALW, "awkward spot on screen" (originally Korean)
2. Run and check

### 2026-12-13 01:02 DOCS 1. Write the documents

docs/diagrams/issue-workflow.md: line 21 B6 → ASK label "user-only decision · awkward spot on screen" (originally Korean), lines 26-27 FEAT -. "irreversible action" (originally Korean) .-> REALW{{Waiting before the real environment}} (originally Korean) --> FEAT, REALW added to class wait. Same syntax as the existing nodes (dotted-line label, {{ }}, class).

### 2026-12-13 01:02 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on both scripts → no errors.
Files and functions deleted or renamed: none. Outputs: none.

### 2026-12-13 01:03 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/33
Correction: the commit message's evidence says line 52, but it is line 51 (the PR body says line 51).

### 2026-12-13 01:03 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 01:03 after 4. Merge

pr view 33 → MERGEABLE. After gh pr merge 33 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 01:03 after 5. Retrospective

None.

Not raised:
- I wrote a line number in the commit message before seeing the grep result, and it was wrong: my mistake. The documents already prevent it (the evidence contains only results actually obtained).

### 2026-12-13 01:03 after 6. Final record

PR #33 merged. The processing diagram's waiting-before-the-real-environment box and the screen question arrow are in main.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
