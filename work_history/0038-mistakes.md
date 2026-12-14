# #38 Keep the AI's mistakes in a mistake book and use it for grading

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/38 |
| Branch | issue/38-mistakes |
| Category | DOCS |
| Started | 2026-12-14 08:53 |
| Finished | 2026-12-14 09:01 |
| PR | https://github.com/timonPark/issue-harness/pull/42 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 08:54 | after 3. Waiting for PR review | 2026-12-14 09:01 |

## History

### 2026-12-14 08:53 before 1. Receive the issue identifier

#38. Received from the user with "Yes, go ahead". The last sub-issue of epic #34.

### 2026-12-14 08:53 before 2. Read the issue

Title "Keep the AI's mistakes in a mistake book and use it for grading", label DOCS, no milestone, no blocker, no comments, epic #34.

### 2026-12-14 08:53 before 3. Create the branch

Working tree clean. Original branch main. Created issue/38-mistakes from latest main.

### 2026-12-14 08:53 before 4. Check out

git branch --show-current → issue/38-mistakes

### 2026-12-14 08:53 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-14 08:53 before 6. Brainstorming

Read: docs/issue-workflow/README.md (after table, PR body rules, retrospective section), work_history/README.md, README.md (what's inside, installation, updating).

Play-back: keep the agent's wrong actions handled in the retrospective, including those filtered out as "my mistake", in work_history/mistakes.md, and have them read in the retrospective's "Will it recur?" and "Already prevented?", and in the grading of issues that change documents or rules. Grounds: in 0032, 0036 and 0037 the same mistake (writing evidence before seeing the output) was filtered out as "my mistake" and recurred three times.

Mismatches:
- The detailed template of the grading table is kept in one place, the mistake book explanation in the retrospective section, and the after 1 row and work_history/README.md point to it (not writing the same content in two places).
- The updating section of README.md (line 161) also says "issue records are not touched", so mistakes.md is written there too.

How to verify: after reading the documents, can one say when entries are added, their shape, and when they are read → check by reading directly. Check with grep "mistakes.md" that every place pointing to it uses the same path. Nothing missing.
Questions to ask: none (decided at registration).

To make: the mistake book section in work_history/README.md, the adding, reading and blocked lines in the retrospective section, grading in after 1, not blocked in the PR risk, what's inside, installation and updating in README.md. Outputs: work_history/mistakes.md and its entry template.
Not to make: script commands, adding not valid review verification findings, moving over past records, the diagram (step boxes unchanged).
Done criteria: the 7 done criteria of issue #38.
Category: DOCS.

### 2026-12-14 08:53 before 7. Confirm the category

DOCS (same as the issue).

### 2026-12-14 08:53 before 8. Check past records

0035, 0036, 0037: same epic. The same mistake filtered out in the retrospective is in 0032, 0036 and 0037 (the grounds for this issue).

### 2026-12-14 08:53 before 9. Write the plan

1. Mistake book section in work_history/README.md → grep "## Mistake book" (originally Korean)
2. Mistake book in the retrospective section (adding, recurring, blocked, grading table) → check by reading
3. after 1 row, PR risk → grep grading (originally Korean)
4. The three places in README.md → grep mistakes.md
5. Run and check

### 2026-12-14 08:53 DOCS 1. Write the documents

- docs/issue-workflow/README.md: grading in the after 1 row, "not blocked" numbers in the PR risk, reading the mistake book in filtering questions 1 and 3 of the retrospective, and "### Mistake book" (adding, reading, grading table, blocked lines)
- work_history/README.md: "## Mistake book" (role, not copied, created at the first entry, earlier entries not changed, entry template, blocked lines)
- README.md: what's inside, installation step 1, and updating step 1 say mistakes.md is not copied

### 2026-12-14 08:54 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on both scripts → no errors.
grep "mistakes.md" → README.md:115·119·161, docs/issue-workflow/README.md:148, work_history/README.md:32 (all work_history/mistakes.md).
Files or functions deleted or renamed: none. Outputs: work_history/mistakes.md and its entry template → "Mistake book" in work_history/README.md.
Grading: none (ls work_history/mistakes.md → No such file or directory. The mistake book does not exist yet).

### 2026-12-14 08:54 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/42

### 2026-12-14 09:01 after 3. PR review

The user approved with "Yes, please merge it".

### 2026-12-14 09:01 after 4. Merge

pr view 42 → MERGEABLE. After gh pr merge 42 --squash, state → MERGED.

### 2026-12-14 09:01 after 5. Retrospective

None.

Mistake book: no wrong action by the agent was handled in this issue, so nothing was added. mistakes.md does not exist yet. The recurring mistake of 0032, 0036 and 0037 is outside the issue's scope ("moving past mistakes over from existing issue records"), so it was not moved over.
Correction: at PR review I told the user "after merging, the mistakes recurring so far go in as the first entry in the retrospective", but that falls outside the scope above, so it was not done. Corrected in the final report.

### 2026-12-14 09:01 after 6. Final record

PR #42 merged. The mistake book (adding, reading in the retrospective, grading, blocked lines) is in main. The last sub-issue of epic #34.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
