# #13 Put harness settings (CLAUDE.md) in this repository

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/13 |
| Branch | issue/13-claude-settings |
| Category | CHORE |
| Started | 2026-12-12 12:27 |
| Finished | 2026-12-12 21:45 |
| PR | https://github.com/timonPark/issue-harness/pull/14 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-12 12:28 | after 3. Waiting for PR review | 2026-12-12 21:45 |

## History

### 2026-12-12 12:27 before 1. Receive the issue identifier

#13. The user instructed registration and processing together with "Please go ahead that way".

### 2026-12-12 12:27 before 2. Read the issue

Title "Put harness settings (CLAUDE.md) in this repository", label CHORE, no milestone, no blockers, not an epic (standalone issue).

### 2026-12-12 12:27 before 3. Create the branch

Working tree clean. Original branch main. Created issue/13-claude-settings from latest main.

### 2026-12-12 12:27 before 4. Check out

git branch --show-current → issue/13-claude-settings

### 2026-12-12 12:27 before 5. Create the record · mark in progress

Created this record file. There is no GitHub project, so project-status.sh is skipped (the settings table is created by this issue, and it is set to "none").

### 2026-12-12 12:28 before 6. Brainstorming

Read: README.md (install, what's inside), CLAUDE-snippet.md, docs/issue-workflow/README.md, work_history/README.md. The install command `cp -R <this folder>/{docs,work_history,scripts,.claude}` (placeholder originally Korean) copies work_history whole.

Play-back: to process #2–#12 in this repository with /issue, a settings table is needed. This repository is the template itself, so its CLAUDE.md and work_history records must not be copied out.

Mismatches: if the body of CLAUDE-snippet.md is copied as is into CLAUDE.md, the two places drift apart when #2–#12 change the workflow (riskiest failure).

Questions: none. The settings values follow the proposal the user accepted in the earlier conversation.

Implementation: CLAUDE.md reads the snippet body with Claude Code's import (`@CLAUDE-snippet.md`), puts this repository's settings table below it, and says "use this table instead of the snippet's table". Rejected alternatives: copying the snippet body (the two places drift apart), filling in the snippet's table (the template's placeholders disappear).

- What to make: CLAUDE.md (note that this is the template repository, snippet import, settings table); in the README install command, copy only README.md from work_history; a CLAUDE.md row in the "What's inside" table. Outputs: the "Issue workflow settings" table in CLAUDE.md.
- What not to make: changes to workflow document content (the job of #2–#12), a GitHub project.
- Done criteria: no `<...>` in the settings table, "Run and check" passes, copying into an empty folder with the install command leaves only README.md in work_history and no CLAUDE.md.
- Category: CHORE. It sets up repository settings and there is nothing for the user to do directly.

### 2026-12-12 12:28 before 7. Confirm the category

CHORE. Same as the one on the issue.

### 2026-12-12 12:28 before 8. Check past records

No records in work_history/ besides README.md. No overlapping records.

### 2026-12-12 12:28 before 9. Write the plan

1. Write CLAUDE.md (note, @CLAUDE-snippet.md, settings table) → check: `grep -c '<' CLAUDE.md` shows no placeholders left
2. Fix the README install command and the "What's inside" table → check: run the install command as is into an empty temporary folder and look at the resulting folder
3. Run and check → check: the commands in the settings pass

### 2026-12-12 12:28 CHORE 1. Set up the environment

- CLAUDE.md: note that this is the template repository, `@CLAUDE-snippet.md` import, "Settings for this repository" table, Code rules section.
- README.md: changed the install command to copy only `{docs,scripts,.claude}` and `work_history/README.md`. Wrote in the step 1 description and the "What's inside" table that CLAUDE.md and issue records are not copied.
- Check: ran the install command as is into an empty folder in the scratchpad → work_history has one README.md, no CLAUDE.md. Count of `<` in the settings table 0.

### 2026-12-12 12:28 CHORE 2. Completion check

The user did nothing directly, so no stop. The result is looked at in PR review.

### 2026-12-12 12:28 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n scripts/work_history.sh scripts/project-status.sh → no errors.

### 2026-12-12 12:28 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/14

### 2026-12-12 21:45 after 3. PR review

The user approved with "Yes, please merge it".

### 2026-12-12 21:45 after 4. Merge

gh pr view 14 → confirmed MERGEABLE, then gh pr merge 14 --squash. State MERGED.

### 2026-12-12 21:45 after 5. Retrospective

None.

- This issue stopped only once, at PR review, and no command was rerun and no step repeated.
- Not confirmed: whether the `@CLAUDE-snippet.md` import in CLAUDE.md is read in a new session will be seen at the next /issue. If it is not read, propose a fix then.

### 2026-12-12 21:45 after 6. Final record

PR #14 merged. CLAUDE.md and the README install command change are in main. Filled in the finished time.

### 2026-12-14 11:51 Translation

Translated from Korean (#50). Original: ko branch.
