# #125 Ask in rounds until no question is left

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/125 |
| Branch | issue/125-ask-in-rounds |
| Category | DOCS |
| Started | 2026-12-22 14:37 |
| Finished | 2026-12-22 15:17 |
| PR | https://github.com/timonPark/issue-harness/pull/129 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 14:38 | before 6. Plan confirmation (asked for by the user in this session) and three questions only the user can decide: README and snippet summaries, the README list of fixed points, where an open decision is also written | 2026-12-22 14:52 |
| 2026-12-22 14:59 | after 3. Waiting for PR review of #129 (main) and #130 (ko) | 2026-12-22 15:16 |

## History

### 2026-12-22 14:37 before 1-5. Receive · read · branch · worktree · record

- Issue #125 (DOCS, sub-issue of epic #123), read with `gh issue view 125 --json title,labels,milestone,blockedBy,comments,state`: OPEN, no blockers (`blockedBy.totalCount` 0), no milestone, no comments.
- Epic #123 read with its "Implementation decisions": in `registration.md` this issue handles "Play-back" items 3 to 5 and the step 3 row; in `brainstorming.md` how step 4 asks; in `docs/diagrams/issue-registration.md` the play-back loop.
- Earlier work: none (`git worktree list` had only the original folder, `git branch -a` no `issue/125-...`, `git ls-tree origin/main work_history/` no `0125-...`).
- Worktree `../issue-workflow-125-ask-in-rounds` on `issue/125-ask-in-rounds` from `origin/main` (beba0e9). "Worktree setup" is `none`. "GitHub project" is `none`, so no project status.
- Session instruction from the user: say the plan and wait for confirmation before changing documents; write the result on the epic as a comment at the end.

### 2026-12-22 14:52 before 6. Brainstorming

Read: `docs/issue-workflow/registration.md` (whole), `brainstorming.md` (whole), `docs/diagrams/issue-registration.md`, the registration summaries in `README.md` and `CLAUDE-snippet.md`, `.claude/skills/issue-new/SKILL.md`, epic #123, mistake book entries 1, 21 and 26.

Play-back: registration's play-back asks one question at a time and ends when what, for whom and why are confirmed. The issue makes it ask in rounds (every question that can be asked now, numbered, each with a recommended answer and a one-line reason, "yes" accepts), follow the decisions each answer opens, and end only when no question is left open. The why question stays alone and open. Brainstorming step 4 asks the same way; what it asks about does not change. Why: a guess in an issue is found only after it is built, and most questions can be answered with "yes" in fewer turns.

Mismatches and missed cases:
- The issue names only the detailed registration diagram, but the "Code rules" setting says a flow change also changes the summaries in `README.md` and `CLAUDE-snippet.md` (mistake book entries 1 and 26).
- The README line "People decide only at fixed points" lists, for registration, only the sub-issue list, the drafts and the issue order: the play-back questions were already missing.
- The issue writes a decision left open only in the epic's "Notes", but no step of issue processing tells the session to read the epic (`grep -n -i epic docs/issue-workflow/README.md docs/issue-workflow/brainstorming.md`: no line on reading it). Rule 5 already writes an open conflict into the later issue's body.

Asked (one message, numbered, each with a recommendation; the user answered yes to all three and to the plan):
1. Summaries too: the play-back box of the registration diagram in `README.md` and its four translations, and the flow line of `CLAUDE-snippet.md`. Yes (user).
2. The README line on fixed points names the play-back questions, in all five READMEs. Yes (user).
3. A decision left open is also written in the body of the sub-issue that will ask it. Yes (user).
The user also asked for messages in Korean in this session; records, commits and pull requests stay in English.

Decided on the implementation side:
- How to ask goes into a "Rounds" part inside "Play-back", so items that ask (and the term item of #126) point to one place. Rejected: putting everything into item 4, which would repeat it per item.
- The recommendation rule in `CLAUDE-snippet.md` is not changed; "Play-back" item 3 names the why question as its exception, as the issue says.
- In brainstorming, a question that depends on an open one is asked after that answer, at the same stop. A request for something only the user can provide has no recommended answer and goes in the same message.
- The processing diagram is not changed: its brainstorming loop says what is asked, not how, and the stop is the same one.

- What to make: `registration.md` "Play-back" items 3 and 4 rewritten, a "Rounds" part, step 3's "Done when"; `brainstorming.md` step 4; the play-back loop of `docs/diagrams/issue-registration.md`; the play-back box and the fixed-points line in the five READMEs; the registration flow line of `CLAUDE-snippet.md`. The same in Korean on `ko`. Outputs in the issue: none.
- What not to make: what brainstorming asks about; the glossary and decision records; the structure review's shape conversation; the parts of `registration.md` that #124, #126 and #127 handle ("Publish", "What to show at user confirmation", the step 2 and 8 rows, draft check 5, the epic template); the list of five stops.
- Done criteria: the issue's twelve lines, plus the three answers above. Checked by reading the changed text for each line and for the three cases of "How to verify".
- Means of verification: all available now. Reading the text; `git grep` for the removed words; the "Run and check" commands; `wc -l` for the 200-line limit. Rendering of the changed Mermaid diagrams on GitHub is seen at the PR; there is no Mermaid tool on this machine (`which mmdc`: not found).
- Category: DOCS. Only workflow documents and diagrams change.

### 2026-12-22 14:52 before 7. Confirm the category

DOCS, the same as the label on the issue.

### 2026-12-22 14:52 before 8. Check past records

`grep -l -i -E "play-back|one at a time|open question" work_history/*.md` and the DOCS records changed last.
- 0002-check-before-asking.md: added the three checks of brainstorming step 4 that stay unchanged here.
- 0112-claim-basis.md, 0114-start-together.md: the procedure for the Korean edition (main first, then `ko` from its own worktree `../issue-workflow-<number>-<English name>-ko` on `issue/<number>-<English name>-ko`, one pull request each, both reviewed at one stop).
- 0043-diagram-sync.md and mistake book entries 1 and 26: summaries and diagrams change together with the text.

### 2026-12-22 14:52 before 9. Write the plan

1. `registration.md`: step 3 row, "Play-back" items 3 and 4, new "Rounds" part. Verify: read against done criteria 1-7 and the first two cases of "How to verify".
2. `brainstorming.md` step 4. Verify: done criterion 8, the third case, `git grep` for "one at a time" and "rather than a choice".
3. `docs/diagrams/issue-registration.md` play-back loop; README play-back box and fixed-points line in five files; `CLAUDE-snippet.md` flow line. Verify: `git grep` shows the same words in all five READMEs; the five-stops lines unchanged in `git diff`.
4. after 1: "Run and check", line count of `CLAUDE.md` with its import, mistake book grading, a subagent reading the changed text cold against the "How to verify" cases.
5. Pull request to `main`; the same in Korean from `origin/ko` in its own worktree with its own checks and pull request; stop for the review of both.
6. After the merge: comment on epic #123.

Judgement: just right. Each change is a sentence the issue or one of the three answers asks for; the "Rounds" part exists so the rule is written once. No script or check is added (the epic puts enforcing scripts out of scope).

### 2026-12-22 14:53 DOCS 1. Write the documents

- `docs/issue-workflow/registration.md`: step 3 row ("ask in rounds until no question is left open"; "Done when" adds that no question is left open). "Play-back" item 3: the why question is asked alone, open, without options and without a recommended answer, named as the one exception to the recommendation rule in `CLAUDE-snippet.md`. Item 4: "one at a time" removed, points to "Rounds", four sub-points (decisions an answer opens, one concrete case for an unclear boundary, the user's description against the code or documents, facts that can be found). New "Rounds" part at the end of "Play-back": what a round has, numbering with a recommended answer and "yes", when play-back ends, where a decision left open is written (epic "Notes" and the sub-issue's body), one example. Item 5 unchanged.
- `docs/issue-workflow/brainstorming.md` step 4: asks together, numbered, each with a recommended answer and a one-line reason; a dependent question after its answer at the same stop; a request has no recommended answer. The three checks unchanged.
- `docs/diagrams/issue-registration.md`: the play-back loop's three labels.
- `CLAUDE-snippet.md`: the registration flow line, "play back (ask in rounds until no question is left)".
- `README.md`, `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md`: the play-back box of the registration diagram, and the play-back questions in the line on fixed points.

### 2026-12-22 14:58 after 1. Tests and checks pass

Run after the last edit, in this worktree:
- `scripts/tests/work_history.test.sh`: 37 passed, 0 failed, exit 0. `scripts/tests/issue-graph.test.sh`: 50 passed, 0 failed, exit 0. No skipped tests (no "skip" line in either output).
- `bash -n` on `scripts/work_history.sh`, `scripts/project-status.sh`, `scripts/issue-graph.sh`: exit 0 each.
- `CLAUDE.md` with `CLAUDE-snippet.md`: 112 lines (limit 200). No `.claude/rules/` folder.
- `git grep -i -E "one at a time|rather than a choice"` in `registration.md` and `brainstorming.md`: no line. (The two hits left in the template, `CLAUDE-snippet.md` on processing issues and `categories.md` DATA, are about other things.)
- The five stops: `docs/issue-workflow/README.md` is not in the diff; in `CLAUDE-snippet.md` only the registration flow line changed.
- The five READMEs: `git grep -c "ask in rounds until<br/>no question is left"` gives 1 in each; the fixed-points line is changed in each.
- No file or function was deleted or renamed. The issue lists no outputs.

Done criteria, read against the text: 1 item 4 first sub-point; 2 "Rounds" second and third points; 3 item 3; 4 item 4 second sub-point; 5 item 4 third sub-point; 6 step 3 row and "Rounds" fourth point; 7 grep above; 8 `brainstorming.md` step 4 and grep; 9 above; 10 the three labels of the play-back loop; 11 on `ko`, see after 2; 12 above.

Cold read by a subagent that had only the documents (six cases, eight checks). It returned nine findings; verified one by one:

| # | Finding | Verdict | Done |
|---|---|---|---|
| 1 | The typo case does not clearly give "no question": item 3 says to hear the why in the user's words | True; the case is this issue's ("A small request with nothing to ask") | "Rounds" first point: a request that itself says why and leaves no user decision gets no question |
| 2 | Every question but the why needs a recommended answer, also on what only the user knows (what success is) | As the issue and the user decided: rounds carry every question, each with a recommended answer | Not changed |
| 3 | "Fresh eyes" may return a decision the user left open, and it would be asked again at step 7 | Possible, but the conversation answers it ("Already answered"); rule 5 writes open questions into a body the same way today | Not changed; "Fresh eyes" is outside this issue's parts |
| 4 | "Left open" is used for unanswered and for put off by the user | The sentence is the issue's own and the colon defines it | Not changed |
| 5 | Brainstorming "at this same stop": one pause row or two is unclear | True | Now "in this same step"; each wait gets its row by the existing rule |
| 6 | The sub-issue template has no section for an open question | True, and the same as rule 5 today | Not changed |
| 7 | "steps 1 and 2" in the kept sentence, "item 3" in the new text | True, minor; the issue says the existing sentence stays | Not changed |
| 8 | "The one exception", while a request in brainstorming also has no recommended answer | True in wording | Item 3 now says "among the questions of play-back, the only exception" |
| 9 | The example claimed that columns depend on the format | True | The example now follows the issue: the answer opens the columns question |
| - | The diagram showed the why question without its condition | True | Label now says "if not known" |

Not checked: how the changed Mermaid diagrams render (no Mermaid tool here; the subagent read the syntax only); whether a new session follows the rules.

Mistake book grading: none. No entry is about how questions are put to the user. Entries 1 and 26 (summaries left alone on a flow change) are about the "Code rules" setting, which this issue does not change; they were followed here, not graded.

### 2026-12-22 14:59 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/129 (commit d906a17). The body follows the session's PR skill inside the workflow's three sections.
- ko: https://github.com/timonPark/issue-harness/pull/130, from `origin/ko` as `issue/125-ask-in-rounds-ko` in worktree `../issue-workflow-125-ask-in-rounds-ko` (commit 857e5be). The same change in Korean; this branch has one README. "Run and check" on ko: 20 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for each script; 107 lines together. The tests ran before a one-word wording fix in `brainstorming.md`.
- Mermaid parser (npm package, in a temporary folder outside the repository) after the commits: main, the registration diagram and five READMEs, 18 diagrams, 0 failed; ko, the registration diagram and the README, 6 diagrams, 0 failed. A diagram broken on purpose was reported as failed. Not checked: how they look when drawn.
- Session hooks read before asking for the merge (mistake book entry 7): `~/.claude/settings.json` has one command for every hook type, not a merge check; the repository has no `.claude/settings.json`.

### 2026-12-22 15:16 after 3. PR review

Told the user both pull request urls, "no screen change", what was run and what was not checked, and the one sentence added beyond the issue (a request that leaves nothing to ask). The user replied with a clear approval to merge both. `gh pr view --json state,reviews,comments` for #129 and #130: OPEN, no reviews, no comments.

### 2026-12-22 15:17 after 4. More work or merge

The reply approved the merge. After the push of the pause record #129 read UNKNOWN, then MERGEABLE; #130 MERGEABLE. Merged with squash, each in its own command: #129 (main) and #130 (ko). `gh pr view --json state`: MERGED for both.

### 2026-12-22 15:17 after 5. Retrospective

1. Workflow: a DOCS issue that changes workflow rules gets a cold read by a subagent that has only the documents and answers the issue's "How to verify" cases
   - What happened: my own reading against the done criteria passed. A subagent with only the documents could not answer the typo case of "How to verify" from the text, and found three more true points (after 1, the table).
   - Where to fix: `docs/issue-workflow/categories.md` DOCS, or after 1 beside the mistake book grading.
   - Already prevented?: No. DOCS has one step, and the code review covers only FEAT, FIX and REFACTOR.
   - Caused by the environment?: Yes. The author reads the text with the conversation in mind; the documents ask for no reader without it.
   - Will it recur?: Yes. 0111-real-blockers.md ran the same review on its own ("not required for DOCS"), and most issues of this repository change rules.
2. Tools: write the confirmed way to parse Mermaid diagrams where this repository's checks are listed
   - What happened: brainstorming wrote that there is no Mermaid tool here; the way was found only later in 0113's record and rebuilt by hand (after 2).
   - Where to fix: this repository's `CLAUDE.md`, a line under "Code rules" or "Run and check" (not the template: it needs node and npm).
   - Already prevented?: No. No document names the parser.
   - Caused by the environment?: Yes. `which mmdc` finds nothing and the documents say nothing more.
   - Will it recur?: Yes. 0043-diagram-sync.md and 0113-refactor-test-result.md wrote the same "mmdc not found", and every flow change touches a diagram.

Not raised:
- The user asked for messages in Korean while the "Language" rule says English whatever language the user writes in: happened once; no earlier record shows it (`grep -i "in Korean" work_history/0*.md` found only edition work). Followed the user's request for this session.
- Steps 1 to 5 written as one history entry with a title that is not a step name: my mistake; `work_history/README.md` says titles use the step names exactly. Mistake book entry 28.
- A check's exit code read with a bash-only variable in zsh, printed empty and run again: my mistake, caught at once. Mistake book entry 29.
- Session instruction to confirm the plan before starting added one stop: the user's own instruction for this session, not the documents.

### 2026-12-22 15:17 after 6. Final record

Result: registration's play-back asks in rounds until no question is left (every question that can be asked now, numbered, each with a recommended answer; the why question alone and without one), follows the decisions an answer opens, and writes a decision the user leaves open in the epic's "Notes" and the sub-issue's body. Brainstorming step 4 asks its questions together in the same form. The registration diagram, the READMEs and the snippet say the same, on main (#129) and in Korean on ko (#130). The list of five stops is unchanged. Mistake book entries 28 and 29 added; no "blocked" line (no entry was graded). Not checked: how the diagrams look when drawn; whether a new session follows the rules.
