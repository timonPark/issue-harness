# #173 Write the nine code principles and point the Code rules setting to them

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/173 |
| Branch | issue/173-code-rules |
| Category | DOCS |
| Started | 2026-12-23 11:05 |
| Finished | |
| PR | https://github.com/timonPark/issue-harness/pull/174 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-23 11:11 | after 3. Waiting for PR review of #174 (main) and #175 (ko) | 2026-12-23 11:36 |

## History

### 2026-12-23 11:06 before 1. Receive the issue identifier

#173, given by the user in the message that opened this session.

### 2026-12-23 11:06 before 2. Read the issue

Read with its parent epic #172. Label DOCS, no milestone, no blockers, no comments, OPEN. It is the epic's only sub-issue.

### 2026-12-23 11:06 before 3. Create the branch

No worktree, branch or record for 173 existed. Branch `issue/173-code-rules` from `origin/main` (4656fd8) in `../issue-workflow-173-code-rules`. Original folder: the repository folder, on main.

### 2026-12-23 11:06 before 4. Go into the worktree

Worktree setup setting: `none`.

### 2026-12-23 11:06 before 5. Create the record · mark in progress

Record created. GitHub project setting: `none`.

### 2026-12-23 11:06 before 6. Brainstorming

- Now: `categories.md` tells steps that write code to follow the "Code rules" setting, and point 6 of the review template in `code-review.md` takes the locations from it. The setting of this repository names only its own section; the snippet only gives that as an example. Read: the workflow `README.md`, `brainstorming.md`, `categories.md`, `code-review.md`, `glossary.md`, `work_history/README.md`, `README.md`, `CLAUDE.md`, the snippet, and on `ko` the parts this change touches. In the translated READMEs only "What's inside" and update step 3 were read.
- What to make: `docs/issue-workflow/code-rules.md` with the nine principles, which code they apply to, a language that lacks something, and a repository's own rules first; the "Code rules" row of the snippet and of `CLAUDE.md`; the TDD step of `FEAT`; "What's inside" and update step 3 in the five READMEs; the same in Korean on `ko`. Outputs: none.
- What not to make: changes to existing code, an automated check or hook, changes to the review instructions, to `scripts/` or to the four rules of this repository.
- Mismatch: principle 2 of the issue names three languages as examples, but the epic says the document names no language. The document describes them instead ("such as a query or a text filter").
- The same problem elsewhere: none found beyond the Korean edition, which is part of the issue.
- Nothing to ask: the user decided the principles, the place and the scope.
- Implementation: a numbered list in the document, so that a review can name a principle by its number. Rejected: one heading per principle (longer, nothing gained). No decision record: easy to undo.
- Done criteria: the twelve in the issue. Means of verification: `git diff --stat` (nothing in `scripts/`), `wc -l`, the "Run and check" commands, a search for language, library and project names in the document, the Mermaid parse of the changed READMEs, and the independent review answering the seven situations of "How to verify" from the text alone.
- Category judged: DOCS, only documents change.

### 2026-12-23 11:06 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-23 11:06 before 8. Check past records

Searched `work_history/` for DOCS records and for "TDD", "code rules", "function", "glossary.md" and "What's inside". Overlapping:

- 0126-glossary-terms.md and 0127-decision-records.md: a new document in `docs/issue-workflow/`, its row in the READMEs, its setting, and the Korean version from `origin/ko` in its own worktree on `issue/<number>-<English name>-ko`.
- 0169-final-review.md: both editions are written before one review reads them, then one pull request each and one stop for both.
- Mistake book entry 59: a record takes no Hangul, while a failing output may have it. The TDD step therefore asks for the failure seen, not for its output word by word.

### 2026-12-23 11:06 before 9. Write the plan

1. `docs/issue-workflow/code-rules.md`. Verify: each bullet of "What to make" has its sentence; the seven situations are answered by the text.
2. The rows in `CLAUDE-snippet.md` and `CLAUDE.md`, the TDD step in `categories.md`. Verify: `wc -l` 200 or fewer together; the four rules unchanged in `git diff`.
3. "What's inside" and update step 3 in the five READMEs. Verify: grep in all five.
4. The same in Korean in `../issue-workflow-173-code-rules-ko` from `origin/ko`. Verify: its checks, reading both side by side.
5. after 1: "Run and check" and the Mermaid parse in both editions, local commits, one independent review of both, applying, the check of later changes.
6. One pull request each; one stop for both.

### 2026-12-23 11:07 DOCS 1. Write the documents

English: `docs/issue-workflow/code-rules.md` ("Where they apply", then the nine principles, numbered); the "Code rules" row of `CLAUDE-snippet.md` and `CLAUDE.md`; the TDD step of `FEAT` in `categories.md`; one row of "What's inside" and the end of update step 3 in the five READMEs. Then the same in Korean in `../issue-workflow-173-code-rules-ko`, branch `issue/173-code-rules-ko` from `origin/ko` (744ed17), which has one README.

Decided while writing: tests count as code the principles apply to (the issue gives test cases and helpers their own line rule); "changing a line that is already there does not mean splitting the function" is said outright.

### 2026-12-23 11:08 after 1. Tests, checks and review

Before the review, both editions: "Run and check" passes, no skipped tests.

| Command | main | ko |
|---|---|---|
| `scripts/tests/work_history.test.sh` | 51 passed, 0 failed | 35 passed, 0 failed |
| `scripts/tests/issue-graph.test.sh` | 50 passed, 0 failed | 50 passed, 0 failed |
| `scripts/tests/project-status.test.sh` | 107 passed, 0 failed | 127 passed, 0 failed |
| `bash -n` on the three scripts | exit 0 | exit 0 |
| Mermaid parse of the READMEs | 15 diagrams, 0 failed | 3 diagrams, 0 failed |
| `CLAUDE.md` with its import | 122 lines | 117 lines |

No diagram was changed; the READMEs that hold them were. A diagram broken on purpose was reported as failed. Nothing in `scripts/` changed. A search of `code-rules.md` for language and tool names finds nothing. In `CLAUDE.md` only the "Code rules" row changed. No file or function was renamed or deleted, and the issue has no outputs.

### 2026-12-23 11:10 after 1. Tests, checks and review

Independent review of both editions (commits 19ca188 and 37eb10b), one Claude Code subagent, Opus 5.6 as it reported, 1 min 23 s. The seven situations were answered as the issue states, in both editions. Four findings and three small guesses: five valid and applied in both editions, two guesses not valid.

| Tool | Place | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | `code-rules.md` principle 5 | A failing test first conflicts with "Applying" in `code-review.md`, where added tests were never seen failing first | valid, applied | Read "Applying"; the principle now points to it |
| Claude Code | `code-rules.md` "When the language lacks it", principle 8 | A language or library that requires a class for every function is not handled | valid, applied | Read both; such a class does not break principle 8 |
| Claude Code | `code-rules.md` "A repository's own rules come first" | A rule an installed repository writes into this document is lost at the next update | valid, applied | Update step 1 of `README.md` replaces `docs` |
| Claude Code | `CLAUDE-snippet.md:64` | Does not say what to write without own rules | valid, applied | "delete this part if there are none" |
| Claude Code | situation 2 | That the old length is not reported is only inferred | valid, applied | Now said outright |
| Claude Code | situation 1 | Whether the caller may read and write itself | not valid | Principle 4 covers it: a function that calls others in order has that order as its one job |
| Claude Code | situation 5 | A shell may have read-only variables | not valid | Intended: a principle is skipped only where the language lacks the thing |

Run again after applying, both editions: 51, 50 and 107 passed on main, 35, 50 and 127 on ko, 0 failed, no skipped tests; `bash -n` passes; 122 and 117 lines. No README changed since the Mermaid parse.

### 2026-12-23 11:11 after 1. Tests, checks and review

Check of later changes (19ca188 to 7dbeb9b on main, 37eb10b to acc7fee on ko), one new Claude Code subagent, Opus 5.6 as it reported: no findings. All five applied findings are fixed in both editions, and it ran "Run and check" in both with the same numbers as above. The time it took was not noted.

### 2026-12-23 11:11 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/174 (branch at e0604fd).
- ko: https://github.com/timonPark/issue-harness/pull/175 (branch at acc7fee).

### 2026-12-23 11:36 after 3. PR review

Both pull request urls given to the user, no screen change, with the points decided on the implementation side. Nothing left open by the review.

### 2026-12-23 11:36 after 4. More work or merge

Both pull requests OPEN. The user approved the merge of both in the conversation.
