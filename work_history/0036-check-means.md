# #36 Check in brainstorming whether there are means to verify it yourself

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/36 |
| Branch | issue/36-check-means |
| Category | DOCS |
| Started | 2026-12-14 08:42 |
| Finished | 2026-12-14 08:45 |
| PR | https://github.com/timonPark/issue-harness/pull/40 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 08:43 | after 3. Waiting for PR review | 2026-12-14 08:44 |

## History

### 2026-12-14 08:42 before 1. Receive the issue identifier

#36. Received from the user with "Yes, go ahead". A sub-issue of epic #34.

### 2026-12-14 08:42 before 2. Read the issue

Title "Check in brainstorming whether there are means to verify it yourself", label DOCS, no milestone, no blocker, no comments, epic #34.

### 2026-12-14 08:42 before 3. Create the branch

Working tree clean. Original branch main. Created issue/36-check-means from latest main.

### 2026-12-14 08:42 before 4. Check out

git branch --show-current → issue/36-check-means

### 2026-12-14 08:42 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-14 08:42 before 6. Brainstorming

Read: brainstorming.md (after #35 was merged), the before 6 row and the retrospective section of docs/issue-workflow/README.md.

Play-back: before starting, check whether the agent has the means (commands, data, screen access) to run and check the done criteria itself, and if something is missing, get it or ask the user. Where it touches: brainstorming.md What to check and step 6, the README before 6 done state.

Mismatches:
- The issue's inputs: #35 was merged first, so the "way to measure" item exists → the means of verification points to it.
- Done criterion "does not overlap with the retrospective": the retrospective section is not changed (outside the issue's scope); on the brainstorming side, write "the retrospective's information is what could not be known before starting" to separate them.
- Add the means of verification to the README before 6 done state (aligned with the record list).

Questions to ask: none.
Implementation: one item in What to check, a fifth item in the step 6 list. The two branches for when something is missing go inside the What to check item. Rejected alternative: a new numbered step in the order (the numbers shift and break "step 4" references in other documents).

To make: brainstorming.md What to check "Means of verification", step 6 "Means of verification" item, README before 6 done state. Outputs: the "Means of verification" item in the brainstorming record.
Not to make: changes to the retrospective section, scripts, diagrams (step boxes unchanged).
Done criteria: the 5 done criteria of issue #36.
Category: DOCS. Only documents change.

### 2026-12-14 08:42 before 7. Confirm the category

DOCS (same as the issue).

### 2026-12-14 08:42 before 8. Check past records

0035-measure-first.md: the immediately preceding issue, which edited the same brainstorming.md step 6. Same approach (one sentence in a step 6 item, pointing to another document).

### 2026-12-14 08:42 before 9. Write the plan

1. brainstorming.md What to check and step 6 → check: grep "means of verification" (originally Korean)
2. README before 6 done state → check: grep
3. Run and check

### 2026-12-14 08:43 DOCS 1. Write the documents

- brainstorming.md: "Means of verification" in What to check (have it yourself → plan, only the user → step 4 question, separation from the retrospective's "information"), step 6 now has five items, the "Means of verification" item (points to the way to measure)
- docs/issue-workflow/README.md: means of verification in the before 6 done state

### 2026-12-14 08:43 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on both scripts → no errors.
Files and functions deleted or renamed: none. Outputs: the "Means of verification" item in the brainstorming record → it is in brainstorming.md step 6.
The step boxes did not change, so the diagram, README and snippet summaries stay as they are. No specific tool names.

### 2026-12-14 08:43 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/40

### 2026-12-14 08:44 after 3. PR review

The user approved with "Yes, merge it".

### 2026-12-14 08:45 after 4. Merge

pr view 40 → MERGEABLE. After gh pr merge 40 --squash, state → MERGED.

### 2026-12-14 08:45 after 5. Retrospective

None.

Not raised:
- In the PR body's "Evidence" I wrote a line count (4 lines) before seeing the grep result, and it was wrong; after seeing the output (2 lines) I fixed the PR body: my mistake. The documents already prevent it (the evidence contains only results actually obtained). However, the 0032-diagram-waits.md retrospective has the same mistake (writing line numbers before seeing the result), so it is recurring. Collecting mistakes that are filtered out like this is covered by open issue #38 (mistake book).

### 2026-12-14 08:45 after 6. Final record

PR #40 merged. The check for means of verification in brainstorming is in main.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
