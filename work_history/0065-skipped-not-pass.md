# #65 Skipped tests are not a pass, say only what was run now (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/65 |
| Branch | issue/65-skipped-not-pass |
| Category | DOCS |
| Started | 2026-12-18 16:05 |
| Finished | 2026-12-18 16:17 |
| PR | https://github.com/timonPark/issue-harness/pull/66 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-18 16:06 | after 3. Waiting for PR review (main #66, ko PR) | 2026-12-18 16:13 |

## History

### 2026-12-18 16:05 before 1. Receive the issue identifier

#65. The user asked to register only the fitting proposal and start right away (registered as epic #64 and sub-issue #65).

### 2026-12-18 16:05 before 2. Read the issue

Title as above, label DOCS, no milestone, no blockers, no comments, parent epic #64.

### 2026-12-18 16:05 before 3. Create the branch

Working tree clean. Original branch main. Created issue/65-skipped-not-pass from latest main.

### 2026-12-18 16:05 before 4. Check out

On issue/65-skipped-not-pass.

### 2026-12-18 16:05 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-18 16:05 before 6. Brainstorming

- Read: CLAUDE-snippet.md, docs/issue-workflow/README.md (after 1, PR body rules), categories.md ("Tests and checks pass" definition), docs/diagrams/issue-workflow.md (after part), mistake book.
- Content: fits. No document says skipped tests are or are not a pass (search for "skipped" finds none). after 1 already has an in-step condition without a diagram box (old names grep), so an in-step reporting rule is not a flow change; the dotted GRADE box is a separate conditional step, which this is not (mistake book 1 checked).
- Scope: one issue, two PRs (main, then ko), as #61.
- Category: DOCS.
- Means of verification: search for "skipped" and the new snippet bullet on both branches; the "Run and check" commands.
- To make: after 1 row (what to do, done when) and a PR "Evidence" bullet in docs/issue-workflow/README.md; one bullet in CLAUDE-snippet.md "Issue processing"; the same in Korean on ko. Outputs: none.
- Not to make: diagrams, README summaries (no step or flow change), the impact checklist.
- Done criteria: the five in the issue.

### 2026-12-18 16:05 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-18 16:05 before 8. Check past records

Overlap: 0008-real-check.md (FEAT real check, "evidence that it works"), 0036-check-means.md (means of verification), 0061-port-rules.md (bringing rules from a copied repository to main and ko). Following 0061's procedure: main PR first, then a ko PR with the meaning in Korean; the record stays on main.

### 2026-12-18 16:05 before 9. Write the plan

DOCS:
1. main: README after 1 row and Evidence bullet; snippet bullet. Check: search "skipped" and "run now".
2. after 1 on main, grading table (mistake book 1). PR to main, review, merge.
3. ko: branch from origin/ko, apply the Korean meaning in the same places, Run and check, PR to ko.

### 2026-12-18 16:06 DOCS 1. Write the documents

- docs/issue-workflow/README.md after 1: "Skipped tests are not a pass" (count and reason in the record; skipped tests covering the change are run again with what they need or listed under "Not checked"); done-when adds "skipped tests written with count and reason".
- docs/issue-workflow/README.md PR body "## Evidence": skipped tests with count and reason; those covering the change and not run again are listed as not checked.
- CLAUDE-snippet.md "Issue processing": one bullet, say only what was run now (separate from earlier recorded results, dated "according to the record", say when not run again, skipped tests are not a pass).

### 2026-12-18 16:06 after 1. Tests and checks pass

Run now: `scripts/tests/work_history.test.sh` → 21 passed, 0 failed, no skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → no output (pass).
- Search for "skipped tests" and "run now": found in README after 1, Evidence bullet, and the snippet. Before this issue the search for "skipped" found no rule about tests.
- No files or functions deleted or renamed. Outputs copied in brainstorming: none.
- No project-specific values added (no tool, database or runner names).
- README.md and diagrams unchanged: no step or flow change (in-step rule like the existing old-names grep).

Grading (the snippet and workflow documents changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 1 | Changed the flow without updating diagrams and README summaries | after 1 text, snippet bullet | blocked | No step box or conditional step was added; checked the after part of the processing diagram and the README summary, neither describes after 1's contents |

Other entries (2–6: Hangul in records, zsh word splitting, late history, narrowing a user decision) are unrelated to what changed.

### 2026-12-18 16:06 after 2. Commit · push · PR

PR (main): https://github.com/timonPark/issue-harness/pull/66

### 2026-12-18 16:13 after 3. PR review

PRs: main https://github.com/timonPark/issue-harness/pull/66, ko https://github.com/timonPark/issue-harness/pull/67. Said "no screen change". The user approved merging both.

### 2026-12-18 16:17 after 4. More work or merge

Merged main #66 and ko #67 (squash). The first attempts were blocked by a merge hook of another repository loaded in this session (krx-screener: requires a `## 회고` section, and looks up a bare PR number in its own repository). Added the retrospective to both PR bodies and merged with an explicit `-R timonPark/issue-harness`.

### 2026-12-18 16:17 after 5. Retrospective

1. Tools: a merge hook from another repository (krx-screener) blocked this repository's merges.
   - What happened: after 4. The hook requires a `## 회고` section and resolves a bare PR number in krx-screener's repository, so it blocked even after the section was added, until `-R` was given.
   - Where to fix: krx-screener's hook (outside this template): apply only to that repository's PRs.
   - Already prevented?: No.
   - Caused by the environment?: Yes. The hook is loaded for the whole session, whatever repository the command works in.
   - Will it recur?: Yes, whenever this template is worked on from a krx-screener session.

Not raised:
- Did not warn the user before merging that the hook would fire: my mistake (mistake book 7).

### 2026-12-18 16:17 after 6. Final record

Result: the skipped-tests rule and the "say only what was run now" rule are on main (#66) and ko (#67). Mistake book 7 added; entry 1 graded blocked (line added).

### 2026-12-18 16:18 after 6. Final record (correction)

Correction: the after 1 grading of entry 1 judged whether this change repeated that mistake, not whether the changed documents block it. The changed rules are unrelated to entry 1, so the right result is "none", and no blocked line is added (the earlier entry's "line added" is wrong; none was added).
