# #30 README: how to update, install by importing the snippet, align where decisions are made and features

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/30 |
| Branch | issue/30-readme-update |
| Category | DOCS |
| Started | 2026-12-13 00:58 |
| Finished | 2026-12-13 01:00 |
| PR | https://github.com/timonPark/issue-harness/pull/31 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:59 | after 3. Waiting for PR review | 2026-12-13 01:00 |

## History

### 2026-12-13 00:58 before 1. Receive the issue identifier

#30. The user accepted the README review suggestions (1 how to update and import install, 2 where decisions are made, 3 features) with "Yes, please fix them". The install method for item 1 is import, "as permitted". Registered as a standalone DOCS issue.

### 2026-12-13 00:58 before 2. Read the issue

Title "README: how to update, install by importing the snippet, align where decisions are made and features", label DOCS, no milestone, no blocker, no comments, no epic.

### 2026-12-13 00:58 before 3. Create the branch

Working tree clean. Original branch main. Created issue/30-readme-update from latest main.

### 2026-12-13 00:58 before 4. Check out

git branch --show-current → issue/30-readme-update

### 2026-12-13 00:58 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new 30 readme-update "<title>" <url> (first use since #28, came out per the format). GitHub project is none, so project-status.sh skipped.

### 2026-12-13 00:58 before 6. Brainstorming

Read: all of README.md, the "Issue workflow settings" section of CLAUDE-snippet.md, this repository's CLAUDE.md (import method), the wording the workflow documents use to point to the settings ("the 'Issue workflow settings' table in CLAUDE.md").

Play-back: let an installed repository safely take template changes, and align the top of the README with the current flow.

Gaps: with import, Claude reads both the snippet's placeholder table and the table in CLAUDE.md. The workflow documents point to "the 'Issue workflow settings' table in CLAUDE.md", so give the section in CLAUDE.md the same title and write on the snippet side "this is a placeholder; the table in CLAUDE.md is used", to make clear which table. That the import is actually read was confirmed in this session: via `@CLAUDE-snippet.md` in CLAUDE.md, the content of CLAUDE-snippet.md came in together as project instructions (the "not confirmed" item from #13).

Questions: none (the user decided on import).

- Will make: README features, where decisions are made, install steps 1 and 2, the update section, the "What's inside" table, guidance in the CLAUDE-snippet.md settings section. Outputs: none.
- Will not make: changes to how project-status.sh is configured, updating other repositories (out of scope).
- Done criteria: the issue's five lines.
- Category: DOCS.

### 2026-12-13 00:58 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:58 before 8. Check past records

0013-claude-settings.md (checked with an empty folder when making the import method and install command), 0025-readme-requirements.md. Follow 0013's how to verify (install command in an empty folder).

### 2026-12-13 00:58 before 9. Write the plan

1. README features, where decisions are made → verify: read
2. Install steps 1 and 2, "What's inside" table, snippet guidance → verify: install command in an empty folder
3. Update section → verify: grep OWNER, new items
4. Run and check

### 2026-12-13 00:59 DOCS 1. Write the documents

- README.md features: added registration (confirming the list and draft) and structure review (choosing candidates) to "People decide only at fixed points", and a new line "Actually runs it" (real check of external dependencies, screen change notice at PR review).
- README.md install step 1: CLAUDE-snippet.md added to what is copied. Step 2: import with `@CLAUDE-snippet.md`, move the "Issue workflow settings" section into CLAUDE.md and fill it in, example block.
- README.md "Update" section: copy again, fill in OWNER and PROJECT_NUMBER again, check new settings items with git diff CLAUDE-snippet.md, repositories installed by pasting switch to import once.
- README.md "What's inside": CLAUDE-snippet.md is the imported rules and the settings table template.
- CLAUDE-snippet.md line 1 guidance comment and settings section guidance: move the section into CLAUDE.md and fill it in; when imported, the table here is a placeholder.
- Verify: ran the install command as is in an empty scratchpad folder → .claude, CLAUDE-snippet.md, docs, scripts, work_history (only README.md). No CLAUDE.md. grep "paste in\|paste and" (originally Korean) → nothing left except the update section's description of the old method.
- Correction: "as permitted" in the before 1 history is not "as permitted" but a typo for "as I recommended (as recommended)".

### 2026-12-13 00:59 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: none. Outputs: none.

### 2026-12-13 00:59 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/31
Correction: the correction sentence in the last line of the DOCS 1 history was written wrong. "as permitted" in the before 1 history is a typo for "as recommended".

### 2026-12-13 01:00 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 01:00 after 4. Merge

pr view 31 → MERGEABLE. After gh pr merge 31 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 01:00 after 5. Retrospective

None.

Not raised:
- Wrote a typo in the history body, then wrote the correcting sentence wrong too, appending twice: my mistake. There is no environmental cause that would make it recur.

### 2026-12-13 01:00 after 6. Final record

PR #31 merged. The README's import install, update section, opening changes, and the CLAUDE-snippet guidance are in main.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
