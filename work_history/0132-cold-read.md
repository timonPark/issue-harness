# #132 Read a rule change cold and parse changed diagrams before the pull request

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/132 |
| Branch | issue/132-cold-read |
| Category | DOCS |
| Started | 2026-12-22 15:29 |
| Finished | 2026-12-22 15:36 |
| PR | https://github.com/timonPark/issue-harness/pull/135 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 15:33 | after 3. Waiting for PR review of #135 (main) and #136 (ko) | 2026-12-22 15:35 |

## History

### 2026-12-22 15:29 before 1. Receive the issue identifier

#132, registered in this session from the retrospective proposals 1 and 2 of #125 (epic #131). The user said to register and proceed, and that such points are mine to decide without asking.

### 2026-12-22 15:29 before 2. Read the issue

`gh issue view 132 --json title,labels,milestone,blockedBy,comments,state,parent`: OPEN, label DOCS, no milestone, no blockers (`totalCount` 0), no comments, parent epic #131. Body and epic are the drafts written in this session.

### 2026-12-22 15:29 before 3. Create the branch

Earlier work: none (no worktree, branch or record with 132). Original folder `/Users/2309-n0018/Project/issue-workflow` on main, clean. `git fetch origin`, then `issue/132-cold-read` from `origin/main` (59f6da8) in worktree `../issue-workflow-132-cold-read`.

### 2026-12-22 15:29 before 4. Go into the worktree

`git branch --show-current` → issue/132-cold-read. "Worktree setup" is `none`.

### 2026-12-22 15:29 before 5. Create the record · mark in progress

Created this record. "GitHub project" is `none`, so no project status.

### 2026-12-22 15:30 before 6. Brainstorming

Read: `docs/issue-workflow/README.md` (after 1, the rules on the PR body, "Merge conflicts", "Mistake book"), `code-review.md`, the after part of `docs/diagrams/issue-workflow.md`, the feature list of the five READMEs, `CLAUDE.md` "Code rules", the after line of `CLAUDE-snippet.md`, epic #131.

Play-back: an issue that changed workflow documents or rules is read before the PR by a subagent that has only the documents and answers the situations of the issue's "How to verify"; what it gets wrong or guesses is verified and applied like review findings. This repository's `CLAUDE.md` names the way to parse changed Mermaid diagrams. Why: in #125 the author's reading passed while a cold reader could not answer one of the issue's own cases; three records could not find a Mermaid tool.

Mismatches: none. `CLAUDE-snippet.md`'s after line names only the steps and does not name the grading, so it stays, as the issue says to check.

Asked: nothing. Whether the cold read runs once per issue was put to the user at registration; the user answered that such points are mine to decide, so the recommended reading stands: once per issue.

Decided on the implementation side:
- The cold read is a new part "Cold read" under after, and the step 1 row points to it; the row is already long. Rejected: a new numbered step, which would renumber after 2-9 in every document and record.
- The table in the record has the case, the point, the verdict and what was checked or why it is not valid, like the review verification table.
- README: one sentence in the feature "AI reviews are verified too", in the five READMEs.
- The processing diagram gets a second dotted line from after 1 with the same condition as the grading.

- What to make: `docs/issue-workflow/README.md` (step 1 row, "Cold read" part, the "Evidence" rule of the PR body), `docs/diagrams/issue-workflow.md`, the five READMEs, this repository's `CLAUDE.md` "Code rules" line on the Mermaid parse. The same in Korean on `ko`. Outputs in the issue: none.
- What not to make: a script or hook; the Mermaid parse in the template or in "Run and check"; changes to the code review or to "Fresh eyes"; a new stop.
- Done criteria: the issue's fourteen lines.
- Means of verification: all available now. Reading the text against the five cases; `git grep` for "mermaid.parse", "npm" and "jsdom" in the template documents; `wc -l`; a subagent for this issue's own cold read; node and npm for the Mermaid parse (`node` v24 is installed); the "Run and check" commands.
- Category: DOCS.

### 2026-12-22 15:30 before 7. Confirm the category

DOCS, the same as the label on the issue.

### 2026-12-22 15:30 before 8. Check past records

`grep -l -i -E "cold read|fresh eyes|mermaid parser|grading" work_history/0*.md`, DOCS records.
- 0125-ask-in-rounds.md: the cold read this issue turns into a rule (after 1: what was handed over, the table), the Mermaid parser built by hand (after 2), and the proposals (after 5).
- 0111-real-blockers.md: an earlier cold read on its own, three cases, no point.
- 0113-refactor-test-result.md: one sentence in the README feature list in five languages, the processing diagram, then `ko`; the Mermaid parser.
- 0038-mistakes.md and 0043-diagram-sync.md: the grading was added to after 1 with a dotted line in the processing diagram.

### 2026-12-22 15:30 before 9. Write the plan

1. `docs/issue-workflow/README.md`: the step 1 row, the "Cold read" part, the "Evidence" rule. Verify: read against done criteria 1-7 and the first four cases.
2. `docs/diagrams/issue-workflow.md` and the feature sentence in the five READMEs. Verify: `git grep` shows the sentence in each README; the stops lines are not in `git diff`.
3. This repository's `CLAUDE.md` "Code rules" line. Verify: the fifth case; `git grep` finds the parser only in `CLAUDE.md`; `wc -l`.
4. after 1: "Run and check"; the Mermaid parse as the new line says, with a diagram broken on purpose; this issue's own cold read as the new text says, with the table; grading.
5. PR to `main`; the same in Korean from `origin/ko` in its own worktree, with its checks and PR; stop for the review of both.

Judgement: just right. One part of text, one diagram line, one README sentence and one line in `CLAUDE.md`; no script, no new step number, no new stop.

### 2026-12-22 15:31 DOCS 1. Write the documents

- `docs/issue-workflow/README.md`: the step 1 row points to "Cold read" and its "Done when" names the cold read's table or "Not checked: cold read"; a new part "Cold read" after "Merge conflicts" (who reads, what is handed over and what is not, the task text, comparing with the issue's result, verifying and applying, the table, once per issue, no stop, a point only the user can settle); the "Evidence" rule of the PR body names the cold read's line.
- `docs/diagrams/issue-workflow.md`: a second dotted line from after 1 on the same condition as the grading.
- The five READMEs: one sentence in the feature "AI reviews are verified too".
- `CLAUDE.md` "Code rules": the line on parsing changed Mermaid diagrams.
- `CLAUDE-snippet.md`: checked, not changed. Its after line names only the steps and not the grading.

### 2026-12-22 15:33 after 1. Tests and checks pass

Run after the last edit, in this worktree:
- `scripts/tests/work_history.test.sh`: 37 passed, 0 failed, exit 0. `scripts/tests/issue-graph.test.sh`: 50 passed, 0 failed, exit 0. No skipped tests.
- `bash -n` on the three scripts: exit 0 each.
- `CLAUDE.md` with `CLAUDE-snippet.md`: 113 lines (limit 200).
- Mermaid parse as the new `CLAUDE.md` line says (npm packages `mermaid` and `jsdom` in a temporary folder outside the repository, `mermaid.parse` on each block) over the processing diagram and the five READMEs: 19 diagrams, 0 failed. A diagram broken on purpose: 1 failed.
- `git grep -i -E "mermaid\.parse|jsdom|npm"` in `docs`, `CLAUDE-snippet.md` and the READMEs: no line. The parser is named only in `CLAUDE.md`.
- The five stops: no changed line of `docs/issue-workflow/README.md` is in "Stops"; `CLAUDE-snippet.md` is not in the diff.
- The feature sentence is in each of the five READMEs (`git diff --stat`: one line changed in each).
- No file or function was deleted or renamed. The issue lists no outputs.

Cold read, as the new text says: one new subagent, pointed to `docs/issue-workflow/README.md` and `CLAUDE.md` in the worktree (other documents they point to allowed, `work_history/` not), given the situations of the five cases of "How to verify" and a sixth from the done criteria (after 1 entered again), without the expected results. All six answers match the results the issue states. Places where it had to guess:

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | "Valid" also needs agreement with the documents, which the situation does not state | Not valid | A gap of the situation handed over, not of the text |
| 1 | "Review verification" says to check in the code; here it is text | Valid | Step 3 now says "against the text" |
| 1 | Whether the grading is done again after a point is applied | Not valid | Out of scope: the grading is not changed by this issue |
| 2 | "Workflow documents" is not listed anywhere | Not valid | Out of scope: the condition is the grading's, unchanged; true, see the retrospective |
| 4 | Verdict wording for a valid point that is not applied, and whether it counts as applied | Valid | The last point now says: in the table as valid and not applied, not counted as applied |
| 4 | Whether the user's answer is a request for changes | Not valid | "PR state and reply" answers it |
| 5 | No exact commands or versions for the parser | Not valid | The issue asks for one line that names the way |
| 5 | Which step the parse belongs to | Valid | The line now says "in after 1, before the PR" |
| 5 | Where the not-checked line goes | Valid | The line now says "in both places" |
| 5 | Whether a diagram change alone brings the grading and the cold read | Not valid | Out of scope: the grading's condition |
| 6 | Whether the grading is done again for rewritten text | Not valid | Out of scope |

Cases answered 6 of 6; 11 points; 4 applied. "Run and check" run again after applying (the results above). The cold read is not run again.

Mistake book grading:

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 21 | Wrote a rule wider than the issue asked, which would have broken another stop | `docs/issue-workflow/README.md` "Cold read" | Not blocked | The cold read answers only the issue's own cases; a stop the issue does not mention is not among them |

Not checked: how the diagrams look when drawn; whether a new session follows the rule.

### 2026-12-22 15:33 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/135 (commit 46d400f).
- ko: https://github.com/timonPark/issue-harness/pull/136, from `origin/ko` as `issue/132-cold-read-ko` in worktree `../issue-workflow-132-cold-read-ko` (commit 1259214). The same change in Korean; this branch has one README. "Run and check" on ko after its last edit: 20 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for each script; 108 lines together; Mermaid parse 7 diagrams, 0 failed. The cold read ran on the English text only.

### 2026-12-22 15:35 after 3. PR review

Told the user both pull request urls, "no screen change", what was run and what was not checked. The user replied with a clear approval to merge both. `gh pr view --json state,reviews,comments` for #135 and #136: OPEN, no reviews, no comments.

### 2026-12-22 15:36 after 4. More work or merge

The reply approved the merge. After the push of the pause record #135 read MERGEABLE and was merged with squash; #136 read UNKNOWN, then MERGEABLE, and was merged with squash. Each merge in its own command. `gh pr view --json state`: MERGED for both.

### 2026-12-22 15:36 after 5. Retrospective

1. Workflow: registration of work the user has already ordered should not stop again at the user confirmation (step 7)
   - What happened: the user said to register the two accepted proposals and proceed. Registration stopped at step 7 with the drafts and one minor question; the user asked three times what the point was and then said such things are mine to decide (registration, before 1).
   - Where to fix: `docs/issue-workflow/registration.md` step 7 and "What to show at user confirmation": when the user already said to register and proceed, show the core in a few lines and go on; in every case put what is made in the first two lines.
   - Already prevented?: No. Step 7 says to stop, and "What the user said good to is only what was shown at that time".
   - Caused by the environment?: Partly. The stop is the documents'; the length of the message was mine (mistake book entry 30).
   - Will it recur?: Yes. The retrospective says accepted proposals are registered as new issues, so this happens after every accepted proposal.
2. Guidance: say which files "workflow documents or rules" means in the condition of the grading and the cold read
   - What happened: the cold reader could not tell whether a README, a diagram or `CLAUDE-snippet.md` counts (after 1, cases 2 and 5).
   - Where to fix: `docs/issue-workflow/README.md` after 1 and "Mistake book" → "Grading".
   - Already prevented?: No. The words are used and not defined.
   - Caused by the environment?: Yes.
   - Will it recur?: Yes. Every issue that changes a document has to decide it, and the cold read now costs a subagent run on the same condition.

Not raised:
- A record command typed with another issue's number (`set 125` instead of `set 132`): my mistake; the script refused because the cell was filled. Mistake book entry 31.
- Pull request numbers 133 and 134 were taken by another session while this one worked: nothing to fix.

### 2026-12-22 15:36 after 6. Final record

Result: an issue that changed workflow documents or rules is read once in after 1 by a new subagent that has only the documents; its points are verified and applied like review findings, with a table in the record and one line in the PR's "Evidence"; no stop is added. This repository's `CLAUDE.md` names the way to parse changed Mermaid diagrams. On main (#135) and in Korean on ko (#136). Mistake book entries 30 and 31 added; entry 21 graded not blocked, so no "blocked" line. Not checked: how the diagrams look when drawn; whether a new session follows the rule.
