# #8 For a FEAT with external dependencies, check it for real before the PR

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/8 |
| Branch | issue/8-real-check |
| Category | DOCS |
| Started | 2026-12-13 00:34 |
| Finished | 2026-12-13 00:36 |
| PR | https://github.com/timonPark/issue-harness/pull/24 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:35 | after 3. Waiting for PR review | 2026-12-13 00:36 |

## History

### 2026-12-13 00:35 before 1. Receive the issue identifier

#8. I said #8 would be the last issue, after #12, and the user answered "Yes, please merge".

### 2026-12-13 00:35 before 2. Read the issue

Title "For a FEAT with external dependencies, check it for real before the PR", label DOCS, no milestone, no blocker, no comments, parent epic #6.

### 2026-12-13 00:35 before 3. Create the branch

Working tree clean. Original branch main. Created issue/8-real-check from latest main.

### 2026-12-13 00:35 before 4. Check out

git branch --show-current → issue/8-real-check

### 2026-12-13 00:35 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:35 before 6. Brainstorming

Read: FEAT in docs/issue-workflow/categories.md, the PR body rules in docs/issue-workflow/README.md, the FEAT box in docs/diagrams/issue-workflow.md, the processing diagram in README.md, splitting rule 7 in registration.md, and "Irreversible actions" in the settings table of CLAUDE-snippet.md.

Play-back: prevent external dependencies from being checked only with fakes and a PR being raised as "could not check", leaving the user to find the defect.

Mismatches: the issue says "test environment, ask first" for irreversible actions, but the current documents have no "ask first" rule (the settings table says "actions to check in a test environment first", and registration rule 7 splits it into a test-environment issue). As the issue says, this step will state "check in a test environment first, and ask before running in the real environment". This stop only happens in that case, so it is not added to the four places. No other document points to the FEAT step numbers (3-5 → 4-6) (grep). The FEAT box in the diagram and the FEAT box in the README processing diagram are aligned.

Questions to ask: none.

- To make: FEAT step 3 "Real check" in categories.md (no substituting fakes, no "could not check", irreversible actions, cleanup, skipped when there are no external dependencies), the exception to "evidence that it works" in the PR body in README.md (docs), the FEAT box in docs/diagrams, the FEAT box in the README.md diagram. Outputs: none.
- Not to make: asking for prerequisites in advance during brainstorming, the same step for FIX and REFACTOR (out of scope).
- Done criteria: the issue's four lines.
- Category: DOCS.

### 2026-12-13 00:35 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:35 before 8. Check past records

0007-merge-wait.md (fixed the diagram and the after rules together), 0009-list-first.md (a flow change, so the README diagram was fixed too). Same procedure.

### 2026-12-13 00:35 before 9. Write the plan

1. Real check as FEAT step 3 in categories.md, later step numbers 4-6 → check: read the section, grep "Aside\|Claude" 0 hits
2. Exception for evidence that it works in the PR body in docs/issue-workflow/README.md → check: grep
3. FEAT box in docs/diagrams, FEAT box in the README.md diagram → check: grep "Real check" (originally Korean)
4. Run and check

### 2026-12-13 00:35 DOCS 1. Write the documents

- categories.md FEAT step 3 "Real check": with the real dependencies, follow how to verify to the end; no substituting fakes and no "could not check"; irreversible actions go to a test environment first and ask before the real one; clean up accounts and data and do not use the user's; if there are no external dependencies, skip and record "no external dependencies". Code review, verification and apply are 4-6.
- docs/issue-workflow/README.md line 114: in the explanation of evidence that it works, "a FEAT's real check cannot be passed off as could not check".
- docs/diagrams/issue-workflow.md line 25: TDD → checks → real check → review → verify → apply. README.md line 50: FEAT TDD → real check.
- Check: grep "Aside\|Claude" categories.md → 0.

### 2026-12-13 00:35 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on both scripts → no errors.
Files and functions deleted or renamed: none (no document points to FEAT step numbers). Outputs: none.

### 2026-12-13 00:35 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/24

### 2026-12-13 00:36 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:36 after 4. Merge

pr view 24 → MERGEABLE. After gh pr merge 24 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:36 after 5. Retrospective

None.

Not raised:
- The issue body stated a rule that is not in the documents ("ask first before irreversible actions") as if it existed: already blocked. It was my mistake not to follow draft check 6, "copy values exactly as they are in the documents", at registration.

### 2026-12-13 00:36 after 6. Final record

PR #24 merged. FEAT step 3 real check, the exception to evidence that it works in the PR body, and the FEAT boxes in the two diagrams are in main.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
