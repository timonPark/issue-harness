# #126 Settle terms at registration and write them in the glossary

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/126 |
| Branch | issue/126-glossary-terms |
| Category | DOCS |
| Started | 2026-12-22 16:18 |
| Finished | 2026-12-22 16:29 |
| PR | https://github.com/timonPark/issue-harness/pull/147 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 16:22 | after 3. Waiting for PR review of #147 (main) and #148 (ko) | 2026-12-22 16:25 |
| 2026-12-22 16:27 | after 3. Waiting for the second PR review of #147 and #148 after the conflict with #127 | 2026-12-22 16:28 |

## History

### 2026-12-22 16:18 before 1. Receive the issue identifier

#126, named by the user in the message that started this session.

### 2026-12-22 16:18 before 2. Read the issue

Label DOCS, parent epic #123, no milestone, no comments. Blocker #124 is CLOSED (`blockedBy.nodes`). Epic #123 and its two comments (#124, #125) read. This issue's parts of the shared files, from the epic: in registration.md the "Play-back" item on terms, the glossary in the step 2 row, draft check 5 and "Constraints for all"; the "Glossary" row in CLAUDE-snippet.md; its own row in "What's inside". #127 runs at the same time in its own session and has the decision records parts.

### 2026-12-22 16:18 before 3. Create the branch

No earlier work: no worktree, branch or record for 126. `issue/126-glossary-terms` created from `origin/main` (4952b92) in `../issue-workflow-126-glossary-terms`. Original folder: the repository folder, on main, clean.

### 2026-12-22 16:18 before 4. Go into the worktree

Every later command runs in the worktree. Worktree setup setting: `none`.

### 2026-12-22 16:18 before 5. Create the record · mark in progress

Record created with `scripts/work_history.sh new`. GitHub project setting: `none`, so no status is set.

### 2026-12-22 16:19 before 6. Brainstorming

- Now: "Glossary" is read only by draft check 5 (grep of the READMEs, `CLAUDE.md`, `CLAUDE-snippet.md`, `docs/` and `.claude/`: besides the settings tables and the READMEs' list of item names, that is the only place). Nothing asks about an unclear word and nothing writes a term down.
- What to make: the new document `docs/issue-workflow/glossary.md`; in registration.md a "Play-back" item on terms, the glossary in the step 2 row, the settled terms in the epic template's "Constraints for all"; the "Glossary" row in `CLAUDE-snippet.md`; the row in "What's inside" of the five READMEs. Because writing a term is a conditional step in the flow (epic "Constraints for all", mistake book entry 1): the registration diagram, the summary diagram in the five READMEs and the flow line in `CLAUDE-snippet.md`. The same on `ko` in its own PR.
- Outputs (copied from the issue): `docs/issue-workflow/glossary.md` with the sections "Entry", "What does not go in", "When to ask" and "When to write"; the default file `GLOSSARY.md` in the repository root.
- What not to make: decision records and their parts of the shared files (#127), reading the glossary in issue processing and the structure review (#128), entries for existing terms, a map file, a `GLOSSARY.md` in this repository.
- Done criteria: the twelve in the issue. Means of verification: reading the text against each criterion, the three cases of "How to verify" in the cold read, `wc -l` for the size, a Mermaid parse of the changed diagrams, the "Run and check" commands. Nothing is missing.
- Mismatch 1: "Play-back" item 4 asks only what falls under "User-only decisions", which would leave most term questions out. The new item says a term is asked about whether or not it is in that setting.
- Mismatch 2: "Rounds" lets the user leave a question open, while the issue says play-back is not done while a term is unsettled. A term the user leaves open is handled as "Rounds" says and gets no entry.
- Mismatch 3: the setting is `none` but a `GLOSSARY.md` is already in the root: it is used, not overwritten.
- Decided on the implementation side: only words that could be an entry are asked about this way, and a word the glossary already settles is not asked about (the epic fails if a small request becomes a long interview); a term that comes up after play-back is asked before the draft goes on; after the first write, the glossary is read in the registration's worktree, because the calling folder does not have the change.
- Nothing for the user to decide, so no stop.
- Category judged: DOCS. Only documents and diagrams change.

### 2026-12-22 16:19 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-22 16:19 before 8. Check past records

Searched `work_history/` for the glossary, "Play-back" and registration.md. Overlapping:
- 0125-ask-in-rounds.md: "Rounds" is the one place that says how to ask; the item on terms points to it.
- 0124-commit-registration-docs.md: where document changes are written, shown and pushed; the ko procedure (own worktree and `issue/<number>-<English name>-ko` from `origin/ko`).
- 0043-diagram-sync.md and mistake book entries 1 and 26: summaries and diagrams change together with a conditional step.
Mistake book entries to keep in mind: 4, 20, 28, 34 and 40 (entries at each step), 12 and 41 (merge in its own command), 21 (a rule wider than the issue asked), 36 (cold read only after the commands pass).

### 2026-12-22 16:19 before 9. Write the plan

1. Write `docs/issue-workflow/glossary.md` with the four sections. Verify: read against done criteria 1, 3, 4 and 7.
2. registration.md: the "Play-back" item, the step 2 row, "Constraints for all". Verify: criteria 2, 5 and 6; `git diff` touches none of #127's parts.
3. The "Glossary" row and the flow line in `CLAUDE-snippet.md`, the registration diagram, the row and the summary diagram in the five READMEs. Verify: grep shows them in every file; the line count stays at 200 or fewer.
4. after 1: "Run and check", Mermaid parse, grading with the mistake book, cold read with the three cases.
5. PR on `main`, then the same in Korean from `origin/ko` in its own worktree with its own checks and PR; one stop for the review of both.

Judgement: just right. Each change is asked for by a done criterion or by the rule that a flow change reaches the diagrams and summaries; no script or setting is added.

### 2026-12-22 16:20 DOCS 1. Write the documents

- `docs/issue-workflow/glossary.md` (new): "Entry" (format, one word per thing, language), "What does not go in", "When to ask" (the three cases, asked as in "Rounds", open terms, terms that come up while drafting, what is not asked again, one example), "When to write" (where, a changed meaning, no glossary yet, several glossaries, shown and committed).
- `docs/issue-workflow/registration.md`: the step 2 row reads the glossary; "Play-back" item 7 "Settle the terms" points to the new document, and the sentence on input that already has everything names item 7; "Constraints for all" in the epic template says which terms were settled and where. Draft check 5 is unchanged: "Terms match the 'Glossary' setting" already says it.
- `CLAUDE-snippet.md`: the "Glossary" row, and the play-back part of the registration flow line.
- `docs/diagrams/issue-registration.md`: a settled term goes into the glossary and back to play-back; an unclear term while drafting goes to the question.
- The five READMEs: a row in "What's inside" and the play-back box of the registration diagram.

### 2026-12-22 16:21 after 1. Tests and checks pass

Run again after the last edit:
- `scripts/tests/work_history.test.sh`: 51 passed, 0 failed, exit 0. `scripts/tests/issue-graph.test.sh`: 50 passed, 0 failed, exit 0. No skipped tests (no "skip" in either output).
- `bash -n` on the three scripts: exit 0 each.
- `mermaid.parse` (npm `mermaid` and `jsdom` in the session's temporary folder) on the registration diagram and the five READMEs: 18 diagrams, 0 failed. A diagram broken on purpose was reported as failed. Not checked: how they look when drawn.
- `CLAUDE.md` with its import: 119 lines (limit 200).
- Outputs exist: `docs/issue-workflow/glossary.md` with "Entry", "What does not go in", "When to ask", "When to write"; the default file `GLOSSARY.md` is named there and is not created in this repository. Nothing was deleted or renamed.

Grading with the mistake book: none. A search for glossary, term, meaning, "two ways" and misread found only entry 32 (a short reply misread), which is not about what a domain word means, so no entry is related to what changed.

Cold read, once, by a new subagent with the three situations of "How to verify" and without the expected results. All three answers match the issue. 9 points came back; 4 applied.

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | "account" may itself be a separate thing | not valid | "Entry" and the example cover it: one entry per thing |
| 1 | Unclear whether a "user" that is a different thing gets an entry now | valid, applied | The example now says it gets one when what it is has been settled too |
| 1 | Not said whether existing documents with the other word are corrected | not valid | Entries for existing terms and code are out of scope; only the drafts must use the term |
| 1 | The word can appear in step 1, asking starts at the survey | not valid | The question comes in the first round, after the survey |
| 2 | A term is settled in the survey, then the request turns out to be implemented already: the worktree stays and stops the next registration | outside the scope, fixed here | Step 1 of "Commit the document changes" stops on a worktree it did not make. The sentence on not registering now drops the change and removes the worktree; the diagram too |
| 2 | Content of a new `GLOSSARY.md` around the entries | valid, applied | "a title and the entries" |
| 2 | The settings table has no "Glossary" row or only the placeholder | not valid | Install step 2 puts the table with this row into `CLAUDE.md` |
| 2 | A term settled by "Fresh eyes" or by step 7's feedback | not valid | "When to write" holds whenever a term is settled, and step 7 shows the drafts again after a fix |
| 3 | "Play-back" item 7 lacks the limit to words that could be an entry | valid, applied | Item 7 now says "a word particular to this project's domain" |

The point that a domain can give "timeout" a meaning of its own was not counted: "particular to this project's domain" already decides it.

### 2026-12-22 16:22 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/147 (commit 4c9e994).
- ko: https://github.com/timonPark/issue-harness/pull/148, from `origin/ko` as `issue/126-glossary-terms-ko` in `../issue-workflow-126-glossary-terms-ko` (commit 44b78a8). The same change in Korean; entries are written in Korean in that edition. Checks there: 35 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for the three scripts; `mermaid.parse` 6 diagrams, 0 failed; `CLAUDE.md` with its import 114 lines. Not checked: cold read of the Korean text.
- Correction to after 1: the cold read returned 10 points, not 9. The tenth is the "timeout" one named below the table; 4 applied.

### 2026-12-22 16:22 after 3. PR review

Both pull request urls given to the user, no screen change. No true point outside the scope was left unfixed.

### 2026-12-22 16:25 after 4. More work or merge

Both pull requests read before merging (`gh pr view --json state,reviews,comments`). The user approved the merge of both in the conversation.

### 2026-12-22 16:26 after 4. More work or merge

Not merged: #147 and #148 read CONFLICTING, because #127 (#149, #150) merged first. Merged `origin/main` and `origin/ko` into the work branches. Conflicts: the survey row of registration.md, the flow line and settings rows of CLAUDE-snippet.md, the survey box of the registration diagram, the "What's inside" row of the READMEs. In each, both changes are kept; no choice was left for the user.
One sentence changed because the two rules meet: decision-records.md adds an end without registration in play-back ("If nothing of the request is left then, do not register"), so removing the registration's worktree now covers that end too, not only the one in step 2.

### 2026-12-22 16:26 after 1. Tests and checks pass

Run again after the conflicts were resolved. main: 51 and 50 tests passed, 0 failed; `mermaid.parse` 18 diagrams, 0 failed; `CLAUDE.md` with its import 121 lines. ko: 35 and 50 passed, 0 failed; 6 diagrams, 0 failed; 116 lines. Both: no skipped tests, `bash -n` exit 0 for the three scripts, no conflict marker left. The grading does not change. The cold read is not run again (once per issue), so the merged text of the two issues was read only by me.

### 2026-12-22 16:27 after 2. Commit · push · PR

Pushed the resolved branches (main 3bdf7c9, ko 997bc85). The bodies of #147 and #148 now say what the conflict was and how it was resolved, with the new results.

### 2026-12-22 16:27 after 3. PR review

Asked for the review again: the content the user approved has changed.

### 2026-12-22 16:28 after 4. More work or merge

Both pull requests OPEN, no reviews and no comments. The user approved the merge of both again, after the conflict was resolved.

### 2026-12-22 16:29 after 5. Retrospective

Merged after the second approval: #147 (7fcb9f3) and #148 (833feeb), each after reading MERGEABLE.

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- Pause at after 3, second PR review after the conflict with #127: Not raised, planned stop ("Merge conflicts" asks for it, and the epic expected the conflict)
- Corrections, complaints or repeated questions by the user: none
- Cold read, "account" may be a separate thing: Not raised, not valid
- Cold read, existing documents that use the other word: Not raised, not valid
- Cold read, the word appears already in step 1: Not raised, not valid
- Cold read, the settings row is missing: Not raised, not valid
- Cold read, a term settled by "Fresh eyes" or step 7: Not raised, not valid
- Cold read, "timeout" with a domain meaning: Not raised, not valid
- A term settled before registration ends without registering left the worktree behind (gap found by the cold read, widened at the conflict): fixed in this issue
- The search for "glossary" stopped on an unquoted pattern in zsh and was run again: Not raised, declined by the user; mistake book entry 49
- Wrote 9 cold-read points where the report has 10: Not raised, declined by the user; mistake book entry 46
- Added the entries of two steps in one shell call, three times: Not raised, declined by the user; mistake book entry 47
- Chained two commits, and two pushes, in one shell call each: Not raised, already registered as #152; mistake book entry 48

Search of the mistake book: for 46, entries 38 and 42; for 47, entries 4, 20, 28, 34, 40 and 43; for 48, entry 44; for 49, entries 3, 29 and 45.

Proposals: none

Not raised:
- The unquoted pattern, the wrong count and the entries written together: the retrospective of #127 proposed a fix for each today, and epic #151 says the user did not accept them. They happened again here, which the mistake book now shows; the same proposals are not brought again.
- Chained commits and pushes: open issue #152 already handles it.

### 2026-12-22 16:29 after 6. Final record

Result: registration reads the glossary in the survey, asks about a domain word that can be read two ways, and writes the settled term into the glossary right then; without a glossary it creates `GLOSSARY.md` and fills the setting. The rules are in `docs/issue-workflow/glossary.md`. Merged as #147 (main) and #148 (ko). Mistake book entries 46 to 49 added; no "blocked" line. #128 reads the glossary in issue processing and the structure review.
