# #47 Translate project-status.sh and the project date field names to English

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/47 |
| Branch | issue/47-project-fields |
| Category | REFACTOR |
| Started | 2026-12-14 10:42 |
| Finished | 2026-12-14 10:50 |
| PR | https://github.com/timonPark/issue-harness/pull/53 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 10:45 | after 3. Waiting for PR review | 2026-12-14 10:50 |

## History

### 2026-12-14 10:42 before 1. Receive the issue identifier

#47. The user said "Yes, register the appropriate items first and proceed"; no item was appropriate, so this issue is next. Sub-issue 2 of #45.

### 2026-12-14 10:42 before 2. Read the issue

Title "Translate project-status.sh and the project date field names to English", label REFACTOR, no milestone, blocked by #46 (CLOSED), no comments, epic #45.

### 2026-12-14 10:42 before 3. Create the branch

Working tree clean. Original branch main. Created issue/47-project-fields from latest main.

### 2026-12-14 10:42 before 4. Check out

git branch --show-current → issue/47-project-fields

### 2026-12-14 10:42 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new (English format). No GitHub project, so project-status.sh skipped.

### 2026-12-14 10:42 before 6. Brainstorming

Read: scripts/project-status.sh, README.md install step 3, step 4 and the update section, epic #45.

Play-back: rename the four date fields the script writes to Start date, Target date, Actual start, Actual finish; translate comments, usage and messages; when a needed field is missing, fail before changing anything and list the fields the project actually has. README (still Korean, translated in #49) gets the new names in the install command and one update step for projects made with the old names.

Gaps:
- Today a missing field gives an empty id and a cryptic gh error, possibly after the status was already changed. Check all fields the command needs right after reading the field list, before adding the item.
- gh has no command to rename a project field; the update step says to rename them in the project's settings on GitHub.
- README line "WBS (roadmap: start/target dates)" also names the fields.

Means of verification: no project in this repo. Fake gh on PATH returning a field list with only the Korean names, against a copy of the script with OWNER/PROJECT_NUMBER filled, outside the repo. bash -n. Hangul grep on the script.
Questions: none.
Will make: English script with the field check; README install and update lines. Output: the four field names.
Will not make: a permanent test file for project-status.sh (not asked; the check is recorded here), changing other repositories' projects.
Done criteria: the four in #47.
Category: REFACTOR.

### 2026-12-14 10:42 before 7. Confirm the category

REFACTOR (same as the issue).

### 2026-12-14 10:42 before 8. Check past records

No earlier record changes project-status.sh fields. 0046-history-english.md: same epic, same style.

### 2026-12-14 10:42 before 9. Write the plan

1. Translate the script; add require_fields after the field list
2. README install loop, line 153, update step
3. Fake-gh check outside the repo; bash -n; Hangul grep
4. Code review

### 2026-12-14 10:43 REFACTOR 1. Refactor

Baseline before the change: bash -n scripts/project-status.sh → no errors (no tests exist for this script).
- scripts/project-status.sh: field names moved to four variables (Start date, Target date, Actual start, Actual finish); comments, usage, messages in English; new require_fields runs right after the field list and before item-add, listing missing names and the project's fields.
- README.md: install loop and WBS line use the new names; update step 2 says to rename old Korean-named fields in the project settings on GitHub (gh has no rename command).
- docs/issue-workflow/README.md lines 29–40 and docs/diagrams/issue-workflow.md lines 87–89 named the project fields; switched to the English names (after 1 rule: renamed names in first-read docs). Other mentions there are the general idea of planned dates and are translated in #48.

### 2026-12-14 10:43 REFACTOR 2. Tests and checks pass

Settings check: scripts/tests/work_history.test.sh → 21 passed, 0 failed. bash -n both scripts → no errors.
Fake gh (outside the repo, copy of the script with OWNER/PROJECT_NUMBER filled, /bin/bash 3.2):
- Korean-named fields, todo → "Project field not found: 'Start date' 'Target date'" and "Fields in the project: Status, <the four Korean names>", exit 2; in-progress → "'Actual start'", exit 2. gh calls: only project field-list (nothing changed).
- English-named fields: todo → item-edit F1 (Todo), F2 2026-01-01, F3 2026-01-02, exit 0; in-progress → F1 (In Progress), F4 today; done → F1 (Done), F5 today.
Hangul grep (count) on scripts/project-status.sh → 0.

### 2026-12-14 10:45 REFACTOR 3. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | claude-opus-5-5 | 55 s |

### 2026-12-14 10:45 REFACTOR 4. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason rejected |
|---|---|---|---|---|
| Claude Code | scripts/project-status.sh:96-103 | A missing Status option still adds the item and then fails; README says nothing changes | valid | status_option_id returns empty and item-add runs first. Added require_status_option before item-add; narrowed the README sentence (date field type is not checked) |
| Claude Code | README.md:162 | The old Korean field names must stay, but #49 requires no Korean in README.md | valid | Commented on #49: keep that line verbatim as an exception |
| Claude Code | registration.md:51 and others | Project field mentions still use the old names | valid | registration.md step 9 and docs README line 42 name field values; switched. Snippet left for #48, commented on #48 |
| Claude Code | scripts/project-status.sh:47 | field-list fetches 30 fields by default | valid | `gh project field-list --help` → "--limit … (default 30)". Added --limit 100 |
| Claude Code | scripts/tests/ | No permanent test for project-status.sh; settings check is only bash -n | not appropriate | Out of this issue's scope (brainstorming listed it under "will not make"); adding it also changes this repo's settings. Raised to the user as a possible follow-up |

### 2026-12-14 10:45 REFACTOR 5. Apply

Applied findings 1–4. Fake gh again (/bin/bash 3.2): Status without "In Progress", in-progress → "Status option not found: 'In Progress'", "Status options in the project: Todo, Done", exit 2, only field-list called (with --limit 100). Korean fields, todo → field-not-found message, exit 2, only field-list. English fields, todo → "#7 → Todo", exit 0.
bash -n → no errors. Hangul grep (count) on the script → 0.

### 2026-12-14 10:45 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 21 passed, 0 failed. bash -n both scripts → no errors.
Renamed names (project date fields): searched CLAUDE.md and the first-read documents; the places that name the fields now use the English names (README install and update, docs README GitHub project section, registration step 9, state diagram). Remaining Korean mentions are the general idea of planned dates; #48 translates them (comment on #48).
Output: the four field names → scripts/project-status.sh START_FIELD… and README install loop, identical.
Hangul grep on this record → 0.

### 2026-12-14 10:45 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/53

### 2026-12-14 10:50 after 3. PR review

The user asked why the review verdict table was shown, then approved with "Yes, do that and merge". From now on review verdicts stay in the record; only unapplied findings are mentioned.

### 2026-12-14 10:50 after 4. Merge

pr view 53 → MERGEABLE. After gh pr merge 53 --squash, state → MERGED.

### 2026-12-14 10:50 after 5. Retrospective

None.

Not raised:
- zsh did not split a variable into arguments in my fake-gh loop (and earlier in #45 registration): my tool use, not the harness environment; no workflow document runs these commands. Added to the mistake book as entry 3 so recurrence is visible.
- Showed the review verdict table at PR review; the user asked why. Not a harness rule; the agent's own reporting preference is now stored outside the repository.

Mistake book: added entry 3.

### 2026-12-14 10:50 after 6. Final record

PR #53 merged. Project date fields and project-status.sh are English on main.
