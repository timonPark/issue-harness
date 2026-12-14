# #37 Explore inside RESEARCH and pull the core back out as small issues

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/37 |
| Branch | issue/37-explore |
| Category | DOCS |
| Started | 2026-12-14 08:45 |
| Finished | 2026-12-14 08:50 |
| PR | https://github.com/timonPark/issue-harness/pull/41 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 08:46 | after 3. Waiting for PR review | 2026-12-14 08:50 |

## History

### 2026-12-14 08:45 before 1. Receive the issue identifier

#37. Received from the user with "Yes, go ahead". A sub-issue of epic #34.

### 2026-12-14 08:45 before 2. Read the issue

Title "Explore inside RESEARCH and pull the core back out as small issues", label DOCS, no milestone, no blocker, no comments, epic #34.

### 2026-12-14 08:45 before 3. Create the branch

Working tree clean. Original branch main. Created issue/37-explore from latest main.

### 2026-12-14 08:45 before 4. Check out

git branch --show-current → issue/37-explore

### 2026-12-14 08:45 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-14 08:45 before 6. Brainstorming

Read: the RESEARCH section of categories.md, brainstorming.md, the after table of docs/issue-workflow/README.md, registration.md (splitting rules, templates), docs/diagrams/issue-workflow.md, the diagram in README.md, CLAUDE-snippet.md.

Play-back: allow large, bold attempts that cannot be merged inside a RESEARCH issue, but leave the exploration code on an explore branch that is not merged, merge only the summary of results, and end with proposals that pull the core back out as small issues. If it touches an irreversible action, do not do it.

Mismatches:
- The issue says "the exploration branch in the reference of the pulled-out issue's body", but the sub-issue template has no "Reference" section. The pulled-out work becomes an epic and sub-issues through issue registration, so it is written in the epic's "Reference" (decided by the implementation side).
- Where the exploration branch is created: from the same latest default branch as the work branch (decided by the implementation side).
- Since the flow changes, also fix the diagram (issue-workflow.md), the README diagram and the CLAUDE-snippet summary (code rules).

How to verify: after reading the documents, can one say what is left on which branch when receiving an exploration issue → check by reading directly. Check with grep "explore/" that the name is the same across documents. Nothing missing.
Questions to ask: none (decided at registration).

How to implement: an "Exploration" subsection in the RESEARCH section of categories.md, and other documents point to it. Rejected alternative: a new category code EXPLORE (removed in the epic decision).

To make: RESEARCH exploration in categories.md, the scope exception and goal question in brainstorming.md, README after 9, how to register an exploration issue and the epic reference in registration.md, the diagram, the README diagram and the snippet summary. Outputs: the exploration branch naming rule explore/<number>-<English name>.
Not to make: when to delete the exploration branch, exploration for FEAT and REFACTOR, a new category code.
Done criteria: the 7 done criteria of issue #37.
Category: DOCS.

### 2026-12-14 08:45 before 7. Confirm the category

DOCS (same as the issue).

### 2026-12-14 08:45 before 8. Check past records

0035, 0036: same epic. 0032-diagram-waits.md: an example of adding nodes to the diagram.

### 2026-12-14 08:45 before 9. Write the plan

1. RESEARCH exploration in categories.md → check: conditions, goal, two branches, proposals in the completion check
2. Scope exception in brainstorming.md → grep exploration (originally Korean)
3. README after 9, registration.md → grep explore/
4. The 3 diagram places → grep exploration (originally Korean)
5. Run and check

### 2026-12-14 08:46 DOCS 1. Write the documents

- categories.md: a proposal list in the RESEARCH completion check, and a "### Exploration" subsection (when, only where it can be reverted, the goal is required, leave it on the explore branch with no merge, PR or deletion, merge only the summary of results, the proposal list, reference points only as reference)
- brainstorming.md: the scope check is not applied to exploration issues
- docs/issue-workflow/README.md: at after 9 the exploration branch is not deleted, and the proposal list is reported
- registration.md: how to register an exploration issue, and the exploration branch in the "Reference" of the pulled-out work's epic
- docs/diagrams/issue-workflow.md: RES "Research · exploration", an EXPL dotted node, the exploration proposal list in FINISH
- README.md diagram: RESEARCH "Research · exploration → completion check". CLAUDE-snippet.md: one line on exploration
- While writing, I added "an exploration issue may also be bigger than done-in-one-go" to registration.md and then removed it: it is a rule not in the issue.

### 2026-12-14 08:46 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on both scripts → no errors.
grep "explore/" → CLAUDE-snippet.md:16, docs/issue-workflow/README.md:91, registration.md:35, categories.md:78 (the naming rule is the same everywhere).
Files or functions deleted or renamed: none. Outputs: the exploration branch naming rule explore/<number>-<English name> → categories.md:78.

### 2026-12-14 08:46 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/41

### 2026-12-14 08:50 after 3. PR review

The user approved with "Yes, merge it".

### 2026-12-14 08:50 after 4. Merge

pr view 41 → MERGEABLE. After gh pr merge 41 --squash, state → MERGED.

### 2026-12-14 08:50 after 5. Retrospective

1. Guide documents: have the numbers in the evidence copied exactly from the command's output
   - What happened: "Before: grep exploration (originally Korean) → 0 results" in the PR body was written before running it, and was checked with git grep after creating the PR (it was right). History "after 2".
   - Where to fix: to "The evidence contains only results actually obtained in after 1" in docs/issue-workflow/README.md, add "Numbers and counts copy the command and its output exactly. Do not write them before seeing the output".
   - Already prevented?: No. The same thing happened three times even with the current sentence. The sentence did not change the behavior.
   - Caused by the environment?: Yes. The current sentence only says "actual results" and does not set the order of summarizing (output → write), so the way to write in advance is open.
   - Will it recur?: Yes. 0032-diagram-waits.md (wrote line numbers before seeing them), 0036-check-means.md (wrote the grep line count before seeing it), and this one.

Not raised:
- Added a rule not in the issue (the size of an exploration issue) to registration.md and then removed it: my mistake. Following the To make list of brainstorming would have avoided it.

### 2026-12-14 08:50 after 6. Final record

PR #41 merged. RESEARCH exploration (an explore branch, merging only the summary of results, proposals to pull out small issues again) is in main.

### 2026-12-14 09:18 after 5. Retrospective (correction)

At the user's request, re-evaluated retrospective proposal 1 (guide documents: numbers in the evidence copy the output exactly). Conclusion: not appropriate. Not registered.

| Criterion | Assessment | Verdict |
|---|---|---|
| Already prevented? | Yes. "The evidence contains only results actually obtained" exists | not appropriate |
| Caused by the environment? | No. Following the documents would have avoided it. My mistake | not appropriate |
| Will it recur? | Yes. 0032, 0036, 0037 | appropriate |
| Does the remedy match the retrospective table? | No. The remedy for "the sentence did not change the behavior" is removing or consolidating, but it proposed adding a sentence | not appropriate |
| A better place | Yes. Mistakes that are filtered out but recur belong in the #38 mistake book | not appropriate |

If the same mistake happens next time, add it to work_history/mistakes.md in that issue's retrospective.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
