# #69 Add the CLAUDE.md size rule to the template (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/69 |
| Branch | issue/69-claude-md-size |
| Category | DOCS |
| Started | 2026-12-19 11:52 |
| Finished | 2026-12-19 11:58 |
| PR | https://github.com/timonPark/issue-harness/pull/70 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-19 11:54 | after 3. Waiting for PR review (main #70, ko #71) | 2026-12-19 11:57 |

## History

### 2026-12-19 11:52 before 1. Receive the issue identifier

#69. Given by the user in this session (sub-issue of epic #68).

### 2026-12-19 11:52 before 2. Read the issue

Title as above, label DOCS, no milestone, no blockers, no comments, parent epic #68.

### 2026-12-19 11:52 before 3. Create the branch

Working tree has only an untracked .claude/issue-briefs/ (the hand-off brief, outside this issue); the user agreed to leave it untouched. Original branch main. Created issue/69-claude-md-size from latest main.

### 2026-12-19 11:52 before 4. Check out

On issue/69-claude-md-size.

### 2026-12-19 11:52 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-19 11:52 before 6. Brainstorming

- Read: CLAUDE-snippet.md, CLAUDE.md, README.md install section and the translated READMEs, docs/issue-workflow/README.md, mistake book.
- Now: no document gives a size target. main: CLAUDE.md 41 + CLAUDE-snippet.md 60 = 101 lines. origin/ko: 40 + 56 = 96 lines.
- Content: fits. Placement and wording were left to implementation; proposed to the user and accepted: a new `## CLAUDE.md size` section right after `## Language` (both are global rules, not steps), about 4 lines. Counted as a total with nested imports, as decided in the epic.
- Category: DOCS.
- Means of verification: find the section in the snippet and the note in each README install step 2; `wc -l CLAUDE.md CLAUDE-snippet.md` ≤ 200 on main and ko; the "Run and check" commands on both branches.
- To make: the snippet section; one sentence in install step 2 of README.md, README.ja.md, README.ko.md, README.la.md, README.zh.md; the same in Korean on ko. Outputs: the rule's wording in CLAUDE-snippet.md.
- Not to make: a line-count script or test, shortening existing text, diagrams (no workflow step changes).
- Done criteria: the six in the issue.

### 2026-12-19 11:52 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-19 11:52 before 8. Check past records

Overlap: 0061-port-rules.md and 0065-skipped-not-pass.md (one issue, main PR then ko PR, record on main). Following their procedure.

### 2026-12-19 11:52 before 9. Write the plan

DOCS:
1. main: snippet section after Language; one sentence in install step 2 of README.md and the four translated READMEs. Check: grep "CLAUDE.md size" / "200" in each file; wc -l total ≤ 200.
2. after 1 on main with grading. PR to main.
3. ko: branch from origin/ko, the same in Korean in ko's snippet and README install step 2 (all READMEs on ko), Run and check, wc -l, PR to ko.
4. Both PRs to the user's review together.

### 2026-12-19 11:53 DOCS 1. Write the documents

- CLAUDE-snippet.md: new `## CLAUDE.md size` section after `## Language` (4 lines with heading and blank lines): CLAUDE.md and every `@` import (nested included, the snippet too) together at 200 lines or fewer, fewer is better (HumanLayer aims for 60); when an addition would go over, move the detail into a linked document instead of importing it.
- README.md install step 2: one sentence that the imported snippet's lines count toward the target, pointing to "CLAUDE.md size" in the snippet.
- README.ja.md, README.ko.md, README.la.md, README.zh.md: the same sentence translated at the end of install step 2.

### 2026-12-19 11:53 after 1. Tests and checks pass

Run now: `scripts/tests/work_history.test.sh` → 21 passed, 0 failed, no skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → no output (pass).
- `wc -l CLAUDE.md CLAUDE-snippet.md` → 41 + 64 = 105 (≤ 200; was 101).
- `grep -c "CLAUDE.md size"` → 1 in CLAUDE-snippet.md and in each of the five READMEs.
- No files or functions deleted or renamed. Output copied in brainstorming (the rule's wording in CLAUDE-snippet.md) exists.
- No project-specific values added. HumanLayer is a public reference for the number, not a tool the template requires.
- Diagrams unchanged: no workflow step or flow changes.

Grading (the snippet changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 1–7 | (all) | CLAUDE-snippet.md "CLAUDE.md size", README install step 2 | none | The new rule is about CLAUDE.md length; it neither blocks nor is related to any entry (flow and diagrams, Hangul in records, zsh splitting, late history, narrowing a user decision, merge hooks) |

### 2026-12-19 11:53 after 2. Commit · push · PR

PR (main): https://github.com/timonPark/issue-harness/pull/70

### 2026-12-19 11:54 after 2. Commit · push · PR

PR (ko): https://github.com/timonPark/issue-harness/pull/71. Branched from origin/ko. ko's snippet has no Language section, so "CLAUDE.md 분량" is the first section, before "이슈 처리"; ko has only README.md, which got the Korean sentence in install step 2.
Run now on ko: `scripts/tests/work_history.test.sh` → 20 passed, 0 failed, no skipped; `bash -n ...` → pass; `wc -l CLAUDE.md CLAUDE-snippet.md` → 40 + 60 = 100 (was 96).

### 2026-12-19 11:57 after 3. PR review

PRs: main https://github.com/timonPark/issue-harness/pull/70, ko https://github.com/timonPark/issue-harness/pull/71. Said "no screen change". The user approved merging both.

### 2026-12-19 11:58 after 4. More work or merge

Merged main #70 and ko #71 (squash) with an explicit `-R timonPark/issue-harness` (mistake book 7). No hook blocked.

### 2026-12-19 11:58 after 5. Retrospective

Proposals: none.

Not raised:
- The ko PR title and body were written in English following the epic's language decision, while the earlier ko PR #67 was in Korean. Asked the user at PR review; no change requested. Not a mistake, but the language of ko PRs is not written down anywhere.

### 2026-12-19 11:58 after 6. Final record

Result: the CLAUDE.md size target (200 lines or fewer, counting every @ import) is in CLAUDE-snippet.md and README install step 2 on main (#70, all five READMEs) and ko (#71). CLAUDE.md + CLAUDE-snippet.md: main 105, ko 100.
