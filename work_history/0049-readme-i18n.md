# #49 Translate README.md to English and add ko/zh/ja/la READMEs

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/49 |
| Branch | issue/49-readme-i18n |
| Category | DOCS |
| Started | 2026-12-14 11:33 |
| Finished | |
| PR | https://github.com/timonPark/issue-harness/pull/55 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 11:38 | after 3. Waiting for PR review | |

## History

### 2026-12-14 11:33 before 1. Receive the issue identifier

#49. The user said "Yes" to continuing with #49. Sub-issue 4 of #45.

### 2026-12-14 11:33 before 2. Read the issue

Title "Translate README.md to English and add ko/zh/ja/la READMEs", label DOCS, no milestone, blocked by #48 (CLOSED), three comments (#47: keep the four old field names verbatim in the update step; #48: settings item names, rename step for installed repositories, "What's inside" heading, README.*.md rule already in CLAUDE.md), epic #45.

### 2026-12-14 11:33 before 3. Create the branch

Working tree clean. Original branch main. Created issue/49-readme-i18n from latest main.

### 2026-12-14 11:33 before 4. Check out

git branch --show-current → issue/49-readme-i18n

### 2026-12-14 11:33 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. No GitHub project, so project-status.sh skipped.

### 2026-12-14 11:33 before 6. Brainstorming

Read: README.md (Korean), the three comments on #49, CLAUDE.md, CLAUDE-snippet.md and the English docs for headings and names.

Play-back: README.md becomes English and follows the English docs (titles, settings item names, field names); four more READMEs say the same in Korean, Simplified Chinese, Japanese and Latin; all five start with the same language switch line and say where the Korean template lives (ko branch) and that docs/ is English.

Decisions (implementation side):
- Switch line: `English | 한국어 | 中文 | 日本語 | Latina`, the current language in bold without a link, the others linked.
- Mermaid blocks, commands, paths, settings item names and field names stay in English in every README (the issue says only prose is translated; the names must match the English docs and scripts).
- Update section: a new step tells installed repositories to rename their CLAUDE.md settings items to the English names (#48 comment); step 2 keeps the four old Korean field names verbatim (#47 comment), the only Korean besides the switch line in README.md.
- "What's inside" is the English heading (CLAUDE.md Structure review scope points to it).
- "What's inside" gets the four translated READMEs.
- Latin: technical terms without a Latin word keep the English term in parentheses.

Gaps: none beyond the comments.
Means of verification: Hangul grep on README.md (expect only the switch line and the old field names line); count of `## ` and ```` ``` ```` blocks per file equal across the five; every switch-line link target exists; ko branch note present in all five (grep "ko"); field names equal to scripts/project-status.sh.
Questions: none.
Will make: README.md (English), README.ko.md, README.zh.md, README.ja.md, README.la.md. Outputs: none.
Will not make: translations of docs/.
Category: DOCS.

### 2026-12-14 11:33 before 7. Confirm the category

DOCS (same as the issue).

### 2026-12-14 11:33 before 8. Check past records

0030-readme-update.md: earlier README restructuring. 0048: English names to follow.

### 2026-12-14 11:33 before 9. Write the plan

1. README.md in English  2. README.ko.md from the current Korean text with the new structure  3. zh, ja, la  4. structure and link checks

### 2026-12-14 11:38 DOCS 1. Write the documents

- README.md: English, following the English docs; switch line; ko branch and English-docs note; "What's inside" lists the four translations; update step 3 tells installed repositories to rename settings items to the English names and use `none`; step 2 keeps the four old Korean field names verbatim.
- README.ko.md: built from the earlier Korean README in the new structure.
- README.zh.md (Simplified), README.ja.md, README.la.md: same sections, commands and Mermaid blocks; prose translated; Latin keeps English terms in parentheses where needed.

### 2026-12-14 11:38 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 21 passed, 0 failed. bash -n both scripts → no errors.
All five READMEs: 7 "## " headings, 3 "### " headings, 12 fence lines, 4 switch links, 1 ko branch link. Every switch link target exists. Mermaid blocks in the four translations are identical to README.md.
Hangul grep on README.md → line 3 (switch line) and line 167 (update step 2, the four old field names) only; both are the agreed exceptions.
Field names: the install loop is the same in all five ("Start date" "Target date" "Actual start" "Actual finish") and matches the four variables in scripts/project-status.sh.
Removed or renamed names: none.
Grading: README.md is not a workflow document or rule; none.

### 2026-12-14 11:38 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/55
