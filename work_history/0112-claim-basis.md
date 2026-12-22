# #112 Give what each claim to the user is based on

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/112 |
| Branch | issue/112-claim-basis |
| Category | DOCS |
| Started | 2026-12-22 11:30 |
| Finished | 2026-12-22 11:41 |
| PR | https://github.com/timonPark/issue-harness/pull/117 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 11:31 | PR review of #117 (main) and #118 (ko) | 2026-12-22 11:41 |

## History

### 2026-12-22 11:30 before 1-5. Issue read, worktree and record created

#112, label DOCS, parent epic #110, no blockers (`blockedBy` empty), no milestone. No earlier work: no worktree or branch for #112, no record on origin/main. Worktree setup, GitHub project: `none`.

### 2026-12-22 11:30 before 6. Brainstorming

- Now: CLAUDE-snippet.md "Issue processing" has one bullet on telling results (tests, checks, verification). No rule covers other claims. A keyword search of the .md files outside work_history/ on main and ko found that bullet only; the translated READMEs were not read in full.
- What to make: one new bullet right after it, for claims that something was done, exists, does not exist or never happened. The same in Korean on ko. Outputs: none in the issue.
- What not to make: changes to the existing bullet, the commit message and PR body format, a report format, a script or hook. No diagram or README change: no step, stop or flow changes.
- Implementation: a separate bullet, not a longer existing one: the old sentences stay word for word and each bullet stays readable. Cost: one line.
- Other rules checked against the new one: "recommendation and a one-line reason first" (recommendations need no basis) and the one-line messages at the stops (the basis is short). No conflict found.
- Done criteria: the eight in the issue. Means of verification: read the bullet for each criterion and for the 5-of-37-files case, `git diff` for the unchanged bullet, `wc -l`, grading, "Run and check" on both branches.
- Asked the user before the worktree existed (so no pause row): the wording in English and Korean, the separate bullet and the plan. The user approved.
- Category: DOCS, only a document changes.

### 2026-12-22 11:30 before 7-9. Category, past records, plan

- Category: DOCS, same as the label.
- Overlap: 0065-skipped-not-pass.md (added the existing bullet, main then ko), 0114-start-together.md (last change of the same section, main then ko).
- Plan: 1. add the bullet on main -> read it against the done criteria. 2. "Run and check", line count, grading. 3. PR to main. 4. the same bullet in Korean on ko from its own worktree, checks, PR to ko. 5. stop for the review of both.
- Judgement: just right. One bullet in the file every session reads; nothing the issue does not ask for.

### 2026-12-22 11:30 DOCS 1. Write the documents

CLAUDE-snippet.md "Issue processing": one new bullet after the one on telling results. The existing bullet is unchanged (`git diff`: one line added, none removed).

### 2026-12-22 11:30 after 1. Tests and checks pass

- "Run and check" (its commands run one by one): work_history tests 37 passed, 0 failed; issue-graph tests 50 passed, 0 failed; `bash -n` exit 0 for each of the three scripts. No skipped tests.
- CLAUDE.md and CLAUDE-snippet.md together: 112 lines (limit 200). No `.claude/rules/` folder.
- Nothing deleted or renamed. Outputs: none in the issue.
- Read from the text alone: 5 of 37 files searched, nothing found -> "Not found in these 5 files; the other 32 were not checked."
- Not checked: whether a new session follows the rule.

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 18 | Stated "it never happened" after checking only part of the files | CLAUDE-snippet.md "Issue processing" | blocked | The bullet names "it never happened" and asks for the part checked and the part not checked |
| 22 | Wrote in an issue draft what a check misses without trying each case | CLAUDE-snippet.md "Issue processing" | not blocked | The bullet covers what was done, exists or happened; entry 22 is a claim about how a command behaves, in an issue draft |

### 2026-12-22 11:31 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/117
- ko: https://github.com/timonPark/issue-harness/pull/118, from origin/ko as issue/112-claim-basis-ko in worktree ../issue-workflow-112-claim-basis-ko. The same bullet in Korean. "Run and check" on ko: 20 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for each script; 107 lines together.

### 2026-12-22 11:41 after 3. PR review

Said "no screen change", what changed, the results on both branches, entry 22 not blocked and what was not checked. The user asked what the core of the issue is, got an answer, then approved merging both pull requests and finishing. No change to them.

### 2026-12-22 11:41 after 4. Merge

Both pull requests were MERGEABLE, then merged with squash: #117 (main), #118 (ko). State MERGED for both.

### 2026-12-22 11:41 after 5. Retrospective

Proposals: none.

Not raised:
- Read the issue first with `gh issue view 112 --comments`, which printed nothing because the issue has no comments; read it again with `--json`: already prevented by before 2, my mistake. Added as mistake book entry 24.

### 2026-12-22 11:41 after 6. Final record

Result: CLAUDE-snippet.md says on main and ko that a claim that something was done, exists, does not exist or never happened comes with a short basis, and that what was not checked is said. The bullet on test and check results is unchanged. Mistake book entry 18 blocked. Not checked: whether a new session follows the rule.
