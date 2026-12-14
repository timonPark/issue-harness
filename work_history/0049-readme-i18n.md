# #49 Translate README.md to English and add ko/zh/ja/la READMEs

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/49 |
| Branch | issue/49-readme-i18n |
| Category | DOCS |
| Started | 2026-12-14 11:33 |
| Finished | 2026-12-14 11:48 |
| PR | https://github.com/timonPark/issue-harness/pull/55 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 11:38 | after 3. Waiting for PR review | 2026-12-14 11:48 |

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
- Switch line: the five language names (English, Korean in Hangul, 中文, 日本語, Latina), the current language in bold without a link, the others linked.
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

### 2026-12-14 11:47 after 3. PR review (feedback)

The user asked to have the translations checked by codex and agy. Ran both read-only with the same prompt (README.md as the source; identical code blocks and English names are by design):
- codex exec --sandbox read-only: 55 s, 16 findings. Overall: ko good, zh good, ja acceptable, la needs work.
- agy -p --mode plan: 131 s, 26 findings. Overall: ko good, zh acceptable, ja good, la needs work.
git status after each → no changes.

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| both | README.la.md:5 | "Claudio Code" alters the product name | valid | Line 175 keeps "Claude Code". Undeclined |
| both | README.la.md:8,10,108 | "exemplar" used for model, draft and template | valid | Model → modulus, drafts → adumbrationes, exemplar only for template |
| codex | README.la.md:11,21,25,114,116 | "liber" (book) used for files | valid | Files → fasciculus; "liber erratorum" kept for the mistake book |
| agy | README.la.md:21 | "petitionem" (= PR elsewhere) used for a request | valid | → postulatum |
| agy | README.la.md:22,107 | "ramus" for the category branch next to the git branch | valid | → divisio (branch) |
| both | README.la.md:25 | "creatus et mutatus" agrees with Progressus | valid | → ablative creato et mutato |
| both | README.la.md:124 | "folium" is a sheet, not a folder | valid | → directorium (folder) |
| codex | README.la.md:158 | "aspectus viae" does not say roadmap | valid | → conspectus consilii temporalis (roadmap) |
| both | README.la.md:168 | Reads as if the old value was the Latin word "nihil" | valid | → the earlier Korean word meaning "nihil" |
| both | README.la.md:181 | "by default" missing | valid | → ex more praesto sunt |
| agy | README.zh.md:5,8,10,14 | 框架 for harness collides with framework (line 183) | valid | → 工具集（harness） / harness |
| both | README.zh.md:10,13,74 | PR 确认 vs 评审 | valid | → PR 评审 |
| agy | README.zh.md:13 | 画面 for UI screen | valid | → 界面 |
| agy | README.zh.md:21,108 | 史诗 unnatural for epic | valid | → Epic |
| agy | README.zh.md:22,107 | 分支 for the category step next to git 分支 | valid | → 分类处理 |
| agy | README.zh.md:132 | 从 CLAUDE.md 引入 reads as importing out of it | valid | → 在 CLAUDE.md 中引入 |
| both | README.zh.md:168 | 项目 used for table items | valid | → 条目 |
| both | README.ja.md:11 | 止まっていた時間 is a duration | valid | → 中断した時刻 |
| codex | README.ja.md:14 | 間違い帳に積み unnatural | valid | → 記録し |
| both | README.ja.md:108 | 言い直し means correcting oneself | valid | → 内容の復唱（play-back） |
| codex | README.ja.md:109 | 進めてよいか asks permission | valid | → 書かれた内容のまま実施できるかの確認 |
| agy | README.ja.md:8 | かぶせる unnatural | valid | → 適用する |
| agy | README.ja.md:10,13,74 | PR の確認 vs レビュー; grouping with 、 | valid | → PR レビュー; ； between the three parts |
| agy | README.ja.md:23 | redundant 一緒に | valid | removed |
| agy | README.ja.md:132 | から取り込む reads as importing from CLAUDE.md | valid | → で取り込む |
| agy | README.ko.md:11 | the Korean word for "time" reads as a duration | valid | → the Korean word for "point in time" |
| both | README.ko.md:76,114 | the Korean term for "category code" (literally "common code") → a literal "category code" | not valid | This is the project's own Korean term, from the user's original documents (ko branch). Changing the user's vocabulary is the user's call; raised to the user |
| both | README.ko.md:79,80 | the Korean category names for FIX ("error fix") and REFACTOR ("feature improvement") → "bug fix", "improvement" | not valid | Same: the category names the user defined. Raised to the user |
| agy | README.ko.md:10,13,74 | Korean "PR check" → "PR review"; grouping | not valid | the Korean "PR check" is the user's original term for this stop. Raised to the user |

### 2026-12-14 11:47 after 3. PR review (correction)

The verification table and the brainstorming entry above first quoted Korean words; replaced with English descriptions so the record has no Hangul (Hangul grep → 0). Meaning unchanged. Same mistake as mistake book entry 2.

### 2026-12-14 11:48 after 3. PR review

The user approved with "Yes, please merge". The three Korean category-term findings stay unapplied.

### 2026-12-14 11:48 after 4. Merge

pr view 55 → MERGEABLE. After gh pr merge 55 --squash, state → MERGED.

### 2026-12-14 11:48 after 5. Retrospective

None.

Not raised:
- Hangul written into this English record: my mistake; the Language rule already requires English records. Third occurrence (entries 2 and 5 of the mistake book). An automated Hangul check on work_history would only be possible after #50 and #51 translate the past records; not raised now because the filtering questions reject it (a rule exists, and it was my mistake).

Mistake book: added entry 5.

### 2026-12-14 11:48 after 6. Final record

PR #55 merged. README.md is English with Korean, Chinese, Japanese and Latin versions, reviewed by codex and agy.
