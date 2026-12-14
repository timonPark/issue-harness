# #10 Filter retrospective suggestions with three questions

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/10 |
| Branch | issue/10-retro-questions |
| Category | DOCS |
| Started | 2026-12-13 00:16 |
| Finished | 2026-12-13 00:17 |
| PR | https://github.com/timonPark/issue-harness/pull/16 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:16 | after 3. Waiting for PR review | 2026-12-13 00:17 |

## History

### 2026-12-13 00:16 before 1. Receive the issue identifier

#10. The user instructed "Yes, the next issue right away" (#10 after #7).

### 2026-12-13 00:16 before 2. Read the issue

Title "Filter retrospective suggestions with three questions", label DOCS, no milestone, no blocker, no comments, parent epic #6.

### 2026-12-13 00:16 before 3. Create the branch

Working tree clean. Original branch main. Created issue/10-retro-questions from latest main.

### 2026-12-13 00:16 before 4. Check out

git branch --show-current → issue/10-retro-questions

### 2026-12-13 00:16 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:16 before 6. Brainstorming

Read: the retrospective section and after steps 5 and 9 of docs/issue-workflow/README.md. The other places that mention the retrospective (README.md, CLAUDE-snippet.md, docs/diagrams/issue-workflow.md, structure-review.md) only give the step name, so there is nothing to fix.

Play-back: reduce cases where Claude's own mistakes, things that are already blocked, or one-off events are raised as environment suggestions and the user has to dismiss them.

Mismatches: the done state of after step 5 is "a list of suggestions, or none". Writing the filtered items under "Not raised" does not conflict with the done state. Step 9 reports "retrospective suggestions". There is no need to report the Not raised items too, so it is left as is.

Questions to ask: none.

- To make: "three filtering questions" after "what to look for" in the retrospective section, and three answer lines and a "Not raised" list in the writing template. Outputs: none.
- Not to make: changes to the table of eight places to look (out of scope).
- Done criteria: the issue's two lines.
- Category: DOCS.

### 2026-12-13 00:16 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:16 before 8. Check past records

0007-merge-wait.md (DOCS), 0013-claude-settings.md. The retrospective in both records was "none". No overlapping work.

### 2026-12-13 00:16 before 9. Write the plan

1. Add the three questions to the retrospective section → check: questions 1-3 are visible in the retrospective section
2. Add three answer lines and "Not raised" to the writing template → check: visible in the template block
3. Run and check

### 2026-12-13 00:16 DOCS 1. Write the documents

- docs/issue-workflow/README.md retrospective section: added "three filtering questions" (is it already blocked, is it the environment's fault, does it recur) after the "what to look for" table. If any one applies, write it under "Not raised".
- Writing template: three answer lines per suggestion, and a "Not raised" list at the end of the template. Also added to the explanation sentence that filtered items should be written down.
- Check: grep -n "is it already blocked\|is it the environment's fault\|does it recur\|Not raised" (originally Korean) shows the question lines and the template lines.

### 2026-12-13 00:16 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on both scripts → no errors.

### 2026-12-13 00:16 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/16

### 2026-12-13 00:17 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:17 after 4. Merge

pr view 16 → MERGEABLE. After gh pr merge 16 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:17 after 5. Retrospective

None.

Not raised:
- In the first Bash, zsh expanded `--include=*.md` as a glob and grep failed: my mistake. It is well-known shell syntax and quoting prevents it.

### 2026-12-13 00:17 after 6. Final record

PR #16 merged. The three filtering questions in the retrospective section and the three answer lines and "Not raised" in the template are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
