# #25 README requirements: move the gh auth project scope into the list

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/25 |
| Branch | issue/25-readme-requirements |
| Category | DOCS |
| Started | 2026-12-13 00:37 |
| Finished | 2026-12-13 00:39 |
| PR | https://github.com/timonPark/issue-harness/pull/26 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-13 00:38 | after 3. Waiting for PR review | 2026-12-13 00:38 |

## History

### 2026-12-13 00:38 before 1. Receive the issue identifier

#25. With "Yes, go ahead", the user asked both to register and to handle the list problem at README line 155. It is a one-line change, so it was registered as a standalone DOCS issue without an epic.

### 2026-12-13 00:38 before 2. Read the issue

Title "README requirements: move the gh auth project scope into the list", label DOCS, no milestone, no blocker, no comments, no epic.

### 2026-12-13 00:38 before 3. Create the branch

Working tree clean. Original branch main. Created issue/25-readme-requirements from latest main.

### 2026-12-13 00:38 before 4. Check out

git branch --show-current → issue/25-readme-requirements

### 2026-12-13 00:38 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-13 00:38 before 6. Brainstorming

Read: README.md "Requirements" (lines 149–155) and "What you can leave out".

Play-back: move the list item that ended up after the paragraph into the list.

Gaps: none. "What you can leave out" says the GitHub project can be left as none, so add in parentheses that the project scope is not needed in that case, to match.

Questions: none.

- Will make: move the project scope line to after the gh line, with a note in parentheses. Outputs: none.
- Will not make: sentences in other sections (out of scope).
- Done criteria: the issue's two lines.
- Category: DOCS.

### 2026-12-13 00:38 before 7. Confirm the category

DOCS. Same as the one on the issue.

### 2026-12-13 00:38 before 8. Check past records

0013-claude-settings.md (changed the README install section). No overlapping work.

### 2026-12-13 00:38 before 9. Write the plan

1. Move the item → verify: the "Requirements" section ends with the paragraph
2. Run and check

### 2026-12-13 00:38 DOCS 1. Write the documents

README.md "Requirements": moved the `project` scope line for `gh auth` to after the gh line (line 152) and added "not needed if the GitHub project setting is none". The section ends with the paragraph after the three list lines.

### 2026-12-13 00:38 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n on the two scripts → no errors.
Deleted or renamed files and functions: none. Outputs: none.

### 2026-12-13 00:38 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/26

### 2026-12-13 00:38 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-13 00:39 after 4. Merge

pr view 26 → MERGEABLE. After gh pr merge 26 --squash, state → MERGED. Cleanup was run separately.

### 2026-12-13 00:39 after 5. Retrospective

None.

### 2026-12-13 00:39 after 6. Final record

PR #26 merged. The project scope line in README Requirements is now inside the list.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
