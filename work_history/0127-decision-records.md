# #127 Record decisions that are hard to undo

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/127 |
| Branch | issue/127-decision-records |
| Category | DOCS |
| Started | 2026-12-22 16:18 |
| Finished | 2026-12-22 16:26 |
| PR | https://github.com/timonPark/issue-harness/pull/149 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 16:22 | after 3. Waiting for PR review of #149 (main) and #150 (ko) | 2026-12-22 16:25 |

## History

### 2026-12-22 16:18 before 1. Receive the issue identifier

#127, given by the user in a session of its own. #126 runs at the same time in another session.

### 2026-12-22 16:18 before 2. Read the issue

#127, label DOCS, no milestone, one blocker, #124, which is CLOSED (`gh issue view 127 --json blockedBy,milestone,labels`). The body came with the user's message; no comments. Epic #123 read with its comments and "Implementation decisions": this issue handles, in registration.md, the decision records in the step 2 row, the principle "The epic is a record of decisions" and the "Implementation decisions" part of the epic template; its own row in the settings table and in "What's inside" of the five READMEs.

### 2026-12-22 16:18 before 3. Create the branch

No earlier work: no `0127-*` record in `origin/main`, no `issue/127-*` or `explore/127-*` branch, no worktree. Original folder: /Users/2309-n0018/Project/issue-workflow (main, clean). Worktree ../issue-workflow-127-decision-records on issue/127-decision-records from origin/main (4952b92).

### 2026-12-22 16:18 before 4. Go into the worktree

`git branch --show-current` is issue/127-decision-records. "Worktree setup" is `none`.

### 2026-12-22 16:18 before 5. Create the record · mark in progress

This record. "GitHub project" is `none`, so nothing is marked there.

### 2026-12-22 16:19 before 6. Brainstorming

Read: registration.md, README.md and brainstorming.md of docs/issue-workflow, work_history/README.md, README.md, CLAUDE-snippet.md, CLAUDE.md, the registration diagram, the `/issue-new` skill, the mistake book, issues #126 and #128.

**Play back.** A decision that is hard to undo is kept today only in a closed epic or one issue's record, so a later registration questions it again. Registration gets a place and a format for it, reads the earlier ones, and asks before going against one.

**Mismatches found, and what was chosen** (nothing here is the user's to decide, so nothing was asked):

- Two records with the same number but different names do not conflict in git, so bringing the default branch in shows nothing by itself. The rebase in "Commit the document changes" gets one sentence that points to the number check. That part was #124's, which is closed; no open issue handles it.
- Writing a record and asking to reopen one are conditional steps, and the epic counts those as flow changes. So the registration diagram, the registration summary in CLAUDE-snippet.md and one README sentence (five languages) change too. Rejected: leaving them alone because no step box is added (mistake book entry 1).
- "Say in one line that it can be recorded" for a rejected proposal could become a stop of its own. It goes with the next message the user answers anyway, with the text of the record, and without a yes nothing is written.
- When the user removes a record at step 7, what was written because of it (the setting's value, the status line in a replaced record) goes too, and the reason goes back into the epic.
- A repository updated from an older template has no "Decision records" row: read as `none`; the first record adds the row.

**What to make** (outputs of the issue):

- `docs/issue-workflow/decision-records.md` with the sections "When to write", "A rejected proposal" and "Format"
- The settings item "Decision records" (CLAUDE-snippet.md; `none` in this repository's CLAUDE.md; named in the update section of the READMEs)
- The default folder `docs/adr/`, named in the document as the folder the first record creates (not created here)
- registration.md: step 2 row, the principle "The epic is a record of decisions", the epic template's "Implementation decisions"; "What's inside" in five READMEs; the Korean version on `ko`

**What not to make.** Records for earlier decisions, reading the records in issue processing and the structure review (#128), the glossary (#126), "Play-back" and draft check 5 of registration.md (#126).

**Done criteria.** The ten of the issue, as written.

**Means of verification.** grep and reading for the document criteria, `wc -l` for the 200 lines, the "Run and check" commands, a Mermaid parse of the changed diagram, the cold read with the issue's three cases. All can be run here.

**Category.** DOCS: only documents change.

### 2026-12-22 16:19 before 7. Confirm the category

DOCS, the same as the issue's label.

### 2026-12-22 16:19 before 8. Check past records

`grep -l` over work_history/ for the registration document, the settings table and "decision", and the DOCS records:
- 0124-commit-registration-docs.md: the step "Commit the document changes" this issue writes into; the main-then-ko procedure (ko from `origin/ko` on `issue/<number>-<name>-ko` in its own worktree, one pull request each, both reviewed at one stop).
- 0125-ask-in-rounds.md: "Rounds", which the question on reopening a decision points to; the summaries changed with the text.
- 0097-worktree-setup.md: a DOCS issue that is also about a settings item (its item is named in the update section of the READMEs, which this issue follows).

### 2026-12-22 16:19 before 9. Write the plan

1. `docs/issue-workflow/decision-records.md`. Verify: each bullet of "What to make" has its sentence; the sections #128 relies on have the exact names.
2. `registration.md`: step 2 row, the principle, the epic template, one sentence at the rebase of "Commit the document changes". Verify: `git diff` touches no part of #126 other than the shared step 2 row.
3. The settings row (CLAUDE-snippet.md, CLAUDE.md), the registration summary of the snippet, the registration diagram, the READMEs (own row, update section, one sentence). Verify: grep in all five READMEs; `wc -l` 200 or fewer; Mermaid parse.
4. after 1: "Run and check", grading, cold read with the three cases of the issue.
5. Pull request on main, then the same in Korean from `origin/ko` in its own worktree and pull request.

Judgement: just right. One document holds the rules, the others point to it; no script checks numbers or conditions (out of scope in the epic).

### 2026-12-22 16:20 DOCS 1. Write the documents

- New `docs/issue-workflow/decision-records.md`: "When to write" (three conditions, what qualifies, at registration), "A rejected proposal", "Format" (file name, language, number, two records with the same number), "Earlier records" (a request against a record, how a replaced one is marked).
- `registration.md`: step 2 row, one bullet under "The epic is a record of decisions", one line in the epic template's "Implementation decisions", one sentence at the rebase of "Commit the document changes".
- Settings row "Decision records" in `CLAUDE-snippet.md`, and as `none` in `CLAUDE.md`; the registration summary of the snippet.
- `docs/diagrams/issue-registration.md`: survey box, a dotted line for reopening, a dotted line to a decision record box.
- Five READMEs: the row in "What's inside", the item in the update section, one sentence under "Every step is recorded".

### 2026-12-22 16:21 after 1. Tests and checks pass

Run after the last edit of the template documents, in this worktree:
- `scripts/tests/work_history.test.sh`: 51 passed, 0 failed, exit 0. `scripts/tests/issue-graph.test.sh`: 50 passed, 0 failed, exit 0. No skipped tests.
- `bash -n` on the three scripts: exit 0 each.

Run before the cold read; the files they cover did not change after it:
- Mermaid parse (`mermaid` and `jsdom` in a temporary folder outside the repository): the registration diagram and the five READMEs, 18 diagrams, 0 failed. A diagram broken on purpose failed.
- `CLAUDE.md` with `CLAUDE-snippet.md`: 121 lines. No `.claude/rules/` folder.
- The new row and the settings item are in all five READMEs (`grep -c`, 1 each).

Nothing was deleted or renamed. Outputs: `decision-records.md` with "When to write", "A rejected proposal" and "Format", the settings item "Decision records", and the default folder `docs/adr/` named in the document.

**Cold read** by a subagent with only the documents, three cases of "How to verify". All three answers match the results the issue states. Nine points:

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | Condition 3 needs a stated reason; whether to ask for one is not said | Not valid | Condition 3 answers it: without a stated reason there is no record |
| 1 | "Names the record" does not say by what | Valid | Now "the file name of the record" |
| 1 | The first record is removed at step 7 but others stay: is the setting undone? | Valid | Now undone only if no record is left |
| 2 | A variable's name and its reason would go into the epic | Valid | Now "a decision that belongs in the epic stays there" |
| 3 | Which copy of the setting and the records the survey reads | Valid | Now the remote default branch, with the commands |
| 3 | Not reopened, and the request was only that | Valid | Now: do not register, say so |
| 3 | The user removes a new record that replaced an earlier one | Valid | Now asks at step 7 whether to keep the new record or go back to the earlier decision |

**Grading with the mistake book**: none. No entry is about where a decision is kept or about two files with one number. Entries 1 and 26 are about the "Code rules" setting, which did not change; they were followed here.

### 2026-12-22 16:21 after 1. Tests and checks pass (correction)

The cold read gave seven points, not nine: six valid and applied, one not valid (the rows of the table above).

### 2026-12-22 16:22 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/149 (commit b41afac).
- ko: https://github.com/timonPark/issue-harness/pull/150, from `origin/ko` as `issue/127-decision-records-ko` in worktree `../issue-workflow-127-decision-records-ko` (commit 47f1e0f). The same change in Korean; this branch has one README. On ko: 35 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for the three scripts; Mermaid parse 6 diagrams, 0 failed; 116 lines together.

### 2026-12-22 16:25 after 3. PR review

Told the user both pull request urls, what was decided on the implementation side and what was not checked, and stopped. No screen change. The user's reply in the conversation approved the merge of both.

### 2026-12-22 16:26 after 4. More work or merge

Both pull requests OPEN with no reviews and no comments on GitHub; the approval is the user's reply in the conversation. #149 read UNKNOWN after the push of the approval record, then MERGEABLE, and was merged with squash (2fce7b9). #150 read MERGEABLE and was merged with squash (a3dffc6). `gh pr view --json state`: MERGED for both.

### 2026-12-22 16:26 after 5. Retrospective

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- Corrections, complaints or repeated questions by the user: none
- One cold-read point not applied (condition 3 and asking for the reason): Not raised, not valid
- Commands fixed and run again: none
- Wrote nine cold-read points where the table has seven (after 1): proposal 1, mistake book entry 42
- Added the entries of before 6 and before 7 in one shell call: proposal 2, mistake book entry 43
- Committed and pushed in one shell call twice, and pushed and opened #150 in one: proposal 3, mistake book entry 44
- A search with an unquoted `--include=*.md` failed in zsh and was not run again (before 5): proposal 4, mistake book entry 45
- Two records with the same number give no git conflict (gap met in before 6): fixed in this issue

Search of the mistake book: for 42, entry 38; for 43, entries 4, 20, 28, 34 and 40; for 44, entries 12, 16, 19 and 41; for 45, entries 3 and 29.

Proposals:
1. Guidance: a count written into a record, commit message or PR is copied from a command's output or counted from the rows it sums up
   - What happened: "Nine points" above a table of seven (after 1, corrected in the next entry)
   - Where to fix: docs/issue-workflow/README.md, "Record" in "Rules for the whole workflow"
   - Already prevented?: No. No document says how a count is obtained
   - Caused by the environment?: Yes. Following the documents does not avoid it
   - Will it recur?: Yes. Mistake book entry 38 is the same mistake, in #142
2. Automated checks: `scripts/work_history.sh append` prints a warning, without refusing, when the record's last entry has the same minute, except among before 1 to before 5
   - What happened: before 6 and before 7 were added in one call
   - Where to fix: `scripts/work_history.sh` and its test
   - Already prevented?: No. The sentence in "Record" has not stopped it, and the title check of #142 sees only titles
   - Caused by the environment?: Yes. The rule is far from the moment the entries are written
   - Will it recur?: Yes. Mistake book entries 4, 20, 28, 34 and 40
3. Workflow: the row of after 2 says that the commit, the push and creating the PR each run in their own command
   - What happened: commit and push were chained in after 2 and after 4, and push and `gh pr create` in after 2
   - Where to fix: docs/issue-workflow/README.md, the after 2 row
   - Already prevented?: No. "Separate commands" is in the general rules and did not stop it
   - Caused by the environment?: Yes. The row where the commands are run does not say it
   - Will it recur?: Yes. Mistake book entries 12, 16, 19 and 41
4. Guidance: "Shell" also names a pattern that matches no file, which stops the command in zsh
   - What happened: the search printed "no matches found" and did not run
   - Where to fix: docs/issue-workflow/README.md, "Shell" in "Rules for the whole workflow"
   - Already prevented?: No. The sentence lists word splitting, array indexes and `PIPESTATUS`
   - Caused by the environment?: Yes. The listed cases do not cover it
   - Will it recur?: Yes. Mistake book entries 3 and 29 are the same kind

### 2026-12-22 16:26 after 6. Final record

Result: registration writes a decision record for a decision that is hard to undo, reads the earlier ones in the survey, and asks before going against one. The rules are in `docs/issue-workflow/decision-records.md`; the setting is "Decision records". Merged as #149 (main) and #150 (ko). Mistake book entries 42 to 45 added; no "blocked" line. #128 reads the records in issue processing and the structure review.
