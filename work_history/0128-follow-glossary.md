# #128 Follow the glossary and the decision records in issue processing and the structure review

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/128 |
| Branch | issue/128-follow-glossary |
| Category | DOCS |
| Started | 2026-12-22 16:42 |
| Finished | 2026-12-22 16:49 |
| PR | https://github.com/timonPark/issue-harness/pull/159 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 16:47 | after 3. Waiting for PR review of #159 (main) and #160 (ko) | 2026-12-22 16:48 |

## History

### 2026-12-22 16:42 before 1. Receive the issue identifier

#128, given by the user in the message that started this session.

### 2026-12-22 16:42 before 2. Read the issue

Label DOCS, parent epic #123, no milestone, no comments. Blockers #126 and #127 are CLOSED (`blockedBy.nodes`). Epic #123 and its comments read. This issue's part of the shared files, from the epic: brainstorming steps 1, 3 and 5 and what step 4 asks about them. #128 is the epic's last open sub-issue (`gh issue list --state open`: 128 and 123).

### 2026-12-22 16:42 before 3. Create the branch

`issue/128-follow-glossary` created from `origin/main` (ee664a3) in `../issue-workflow-128-follow-glossary`. No earlier work: no other worktree, no other `issue/128` or `explore/128` branch, no 0128 record in `origin/main`. Original folder: the repository folder, on main, clean.

### 2026-12-22 16:42 before 4. Go into the worktree

Every later command runs in the worktree. Worktree setup setting: `none`.

### 2026-12-22 16:42 before 5. Create the record · mark in progress

Record created with `scripts/work_history.sh new` at 16:40. The first entries were then passed as text where the script takes a file or `-`, so only the one of before 6 went in; the uncommitted file was created again to keep the order, which changed the start time. GitHub project setting: `none`, so no status is set.

### 2026-12-22 16:42 before 6. Brainstorming

- Now: brainstorming, the code review instructions and the structure review name neither the glossary nor the decision records (grep of all markdown files outside `work_history/`).
- What to make: the changes under "What to make" of the issue in `brainstorming.md`, `code-review.md`, `structure-review.md` and the workflow `README.md` (after 1, "Merge conflicts"); the `/structure` skill; both diagrams, the summaries in `CLAUDE-snippet.md` and in the five READMEs. The same on `ko` in its own pull request. Outputs: none.
- What not to make: other rules of the glossary and the decision records, registration's own flow, entries for what already exists.
- Done criteria: the twelve in the issue. Means of verification: reading the text against each, the three cases of "How to verify" in the cold read, a Mermaid parse, the line count, the "Run and check" commands. Nothing is missing.
- Mismatch 1: the changes of a structure review are handed to registration, and registration removes its worktree when it ends without registering (added by #126). A rejection the user said yes to would be lost. The structure review keeps it and commits it alone; registration.md gets one clause that points there.
- Mismatch 2: a skill's `allowed-tools` ends with the user's next message, and the structure review commits after the user's reply. Without more, the new rules would never be used. `/structure <reply>` continues at the stop, as the other two skills do; the READMEs' paragraph on `allowed-tools` says so.
- Mismatch 3: the introductions of `glossary.md` and `decision-records.md` and the two settings rows say only registration writes them. They now name the other two processes; the rules stay.
- Mismatch 4: another record can take the number after after 1, while the pull request waits, and git reports no conflict. after 4 makes the same check again before the merge.
- Mismatch 5: brainstorming step 4 asks only about "User-only decisions" and answers from the documents first, which would settle a conflict with a record without asking. The two questions of step 3 are named as exceptions.
- Limit: the `/structure` rules take the forms of `/issue-new`, as the issue says. The push has no wildcard. The folder wildcard in the `git -C` rules can be filled by a command built on purpose, as the record of #124 says, so they are not a boundary.
- Decided on the implementation side: a term or decision that first comes up later in the branch is written the same way; a candidate the user agrees not to do counts as rejected; a term settled for a shape that is then not made is dropped.
- Nothing for the user to decide, so no stop.
- Category judged: DOCS. Documents, diagrams and one skill's text change.

### 2026-12-22 16:42 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-22 16:42 before 8. Check past records

Searched `work_history/` for brainstorming.md, structure-review.md, code-review.md, allowed-tools, glossary and decision records. Overlapping:
- 0126-glossary-terms.md, 0127-decision-records.md: the rules this issue points to, and the ko procedure (own worktree and `issue/<number>-<English name>-ko` from `origin/ko`).
- 0124-commit-registration-docs.md: "Commit the document changes" and why the push rule has no wildcard.
- 0079-skill-allowed-tools.md: the READMEs' paragraph on `allowed-tools`.
- 0043-diagram-sync.md and mistake book entry 1: a conditional step changes the diagrams and summaries too.
Mistake book entries to keep in mind: 21 (a rule wider than asked), 33 (claims about a rule's wildcards), 36 (cold read after the commands pass), 43 and 47 (one entry per call), 51 (the Korean edition's own terms).

### 2026-12-22 16:42 before 9. Write the plan

1. `brainstorming.md` steps 1, 3, 4 and 5; the workflow `README.md` rows after 1 and after 4 and "Merge conflicts". Verify: criteria 1, 2, 3 and 7; the list of five stops has no diff.
2. `code-review.md`: the two locations, the two points, what is left out. Verify: criterion 4.
3. `structure-review.md`, the clause in `registration.md`, the `/structure` skill. Verify: criteria 5, 6 and 8; each command of "Commit the document changes" that runs under the grant has a rule, equal to `/issue-new`'s.
4. The introductions of `glossary.md` and `decision-records.md`, `CLAUDE-snippet.md`, both diagrams, the five READMEs. Verify: criterion 9; 200 lines or fewer.
5. after 1: "Run and check", Mermaid parse, grading, cold read with the three cases.
6. Pull request on `main`, then the Korean one from `origin/ko` in its own worktree with its own checks; one stop for the review of both.

Judgement: just right. Each change is asked for by a done criterion or closes a gap that would make one ineffective (mismatches 1, 2 and 4); no script or setting is added.

### 2026-12-22 16:43 DOCS 1. Write the documents

- `brainstorming.md`: step 1 reads both; step 3 names the two mismatches and which one is asked; step 4 has the two exceptions and "Reopening a decision"; step 5 writes the record and the entry.
- Workflow `README.md`: the number check in after 1, again before the merge in after 4; glossary entries in "Merge conflicts". The list of five stops is unchanged.
- `code-review.md`: the two locations, points 6 and 7, both left out when the setting is `none`.
- `structure-review.md`: steps 1, 4, 5, 6 and 7, "Not candidates", the report line "Goes against", and the new parts "A rejected candidate" and "Document changes". `registration.md`: one sentence that points to the latter.
- `/structure` skill: the `git` rules of `/issue-new`, copied by script, and `/structure <reply>`.
- `glossary.md`, `decision-records.md`: the introductions name the other two processes. `CLAUDE-snippet.md`: one bullet, one sentence on the structure review, the two settings rows.
- Both diagrams; in the five READMEs the two summary diagrams, the bullet on records and the paragraph on `allowed-tools`.

### 2026-12-22 16:45 after 1. Tests and checks pass

Run again after the cold read's points were applied:
- "Run and check": exit 0. `work_history.test.sh` 51 passed, 0 failed; `issue-graph.test.sh` 50 passed, 0 failed; no skipped tests (no "skip" in the output); `bash -n` on the three scripts passes.
- `CLAUDE.md` with its import: 122 lines (limit 200).

Run before the points were applied, which changed no diagram and no skill:
- `mermaid.parse` on both diagram files and the five READMEs: 20 diagrams, 0 failed. A diagram broken on purpose was reported as failed. Not checked: how they look when drawn.
- The `git` rules of `/structure` are equal to those of `/issue-new` (`diff`); a grep for `--force`, `--delete`, `branch -d`/`-D`, `Bash(git *)` and `push *` finds nothing. The push rule has no wildcard. Not checked: a run of `/structure` with these rules.
- Outputs: none listed. Nothing was deleted or renamed.

Grading with the mistake book (searched for term, glossary, decision, reject):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 6 | Narrowed the user's decision on my own | Going against a decision record is asked in brainstorming and is a point of the code review | not blocked | The exception came up during a review, after brainstorming, and the decision was only in an epic |
| 51 | Used a term of my own where the edition already has one | The glossary is followed in the plan and checked in the code review | not blocked | This repository has no glossary, and a DOCS issue gets no code review |

Cold read, once, by a new subagent with the three situations of "How to verify" and without the expected results. All three answers match the issue. 16 points came back; 7 applied.

| Case | Point | Verdict | Checked / reason not valid |
|---|---|---|---|
| 1 | Categories without a code review have no check for the word | not valid | The issue puts the check into the code review; brainstorming step 3 holds for every category |
| 1 | The listed word can be used for another thing (an HTTP client) | valid, applied | Point 6 now says "used for that entry's thing" |
| 1 | Existing names in the code | not valid | Point 6 is about names in the change; existing code is out of scope |
| 1 | The rename is not stated outright | not valid | A valid finding is applied |
| 1 | Branch and record names made before brainstorming | not valid | They repeat the issue title and are not what the issue makes |
| 2 | Does "yes, reopen" already choose the new decision? | valid, applied | The question says what would be decided instead, so "yes" settles both |
| 2 | What follows when nothing of the issue is left | valid, applied | If the user ends the issue there, the change is only the record, and after follows |
| 2 | A call without an answer at this stop | not valid | True of every question in step 4: without an answer it is not finished |
| 2 | "The drafts follow it" is registration's wording | not valid | Brainstorming says "the plan follows the record" |
| 2 | When the replacing record is written, since the conditions do not apply to it | valid, applied | Step 5 names it |
| 3 | "Real enough to reopen" has no measure | valid, applied | New or larger than what the record's reason already weighed |
| 3 | The offer to record may be an extra stop | not valid | The issue puts it inside step 5's wait, and the text says so |
| 3 | What a rejection record looks like | not valid | The format of records is out of scope; it is the same format |
| 3 | The commit title when candidates were chosen | not valid | Registration commits it with its own title |
| 3 | The first record of a project in a review | valid, applied | "Document changes" points to the rule |
| 3 | The calling folder when a review runs at the end of an issue | valid, applied | The issue's original folder |

### 2026-12-22 16:47 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/159 (commit 5b2322e).
- ko: https://github.com/timonPark/issue-harness/pull/160, from `origin/ko` as `issue/128-follow-glossary-ko` in `../issue-workflow-128-follow-glossary-ko` (commit 707fedd). The same change in Korean. Checks there: 35 and 50 tests passed, 0 failed, no skipped tests; `bash -n` exit 0 for the three scripts; `mermaid.parse` 8 diagrams, 0 failed; `CLAUDE.md` with its import 117 lines; the `allowed-tools` line of `/structure` equal to main's. Not checked: cold read of the Korean text.

### 2026-12-22 16:47 after 3. PR review

Both pull request urls given to the user, no screen change. No true point outside the scope was left unfixed.

### 2026-12-22 16:48 after 4. More work or merge

Both pull requests read (`gh pr view --json state,reviews,comments`). The user approved the merge of both in the conversation. This issue adds no decision record, so there is no number to check.

### 2026-12-22 16:48 after 5. Retrospective

Merged: #159 (418d62a) and #160 (8e539dc), each after reading MERGEABLE.

What happened:
- Pause at after 3, PR review: Not raised, planned stop
- Corrections, complaints or repeated questions by the user: none
- Cold read, categories without a code review: Not raised, not valid
- Cold read, existing names in the code: Not raised, not valid
- Cold read, the rename is not stated outright: Not raised, not valid
- Cold read, branch and record names made before brainstorming: Not raised, not valid
- Cold read, a call without an answer at the brainstorming stop: Not raised, not valid
- Cold read, "the drafts follow it": Not raised, not valid
- Cold read, the offer to record may be an extra stop: Not raised, not valid
- Cold read, what a rejection record looks like: Not raised, not valid
- Cold read, the commit title when candidates were chosen: Not raised, not valid
- Record entries passed as an argument failed and were run again, and the uncommitted record was created again: Not raised, my mistake; mistake book entry 52
- The script for the Korean text stopped on one pattern and was run again: Not raised, my mistake; it checks each pattern before writing, so no file was changed
- The entries of before 1 to 9 were written together: Not raised, already declined by the user; mistake book entry 53
- Registration's cleanup would have dropped a recorded rejection, the skill's rules would not have lasted until the commit, and a number could be taken while the pull request waits (gaps found while working): fixed in this issue

Search of the mistake book: for 52, "append", "body file", "standard input" and "usage" found no such mistake; for 53, entries 4, 20, 28, 34, 40, 43 and 47. For the pattern, no search beyond the headings; none names it.

Proposals: none

Not raised:
- Entries passed as an argument: caused by me. work_history/README.md shows the form with `-`, and the script refused the wrong one.
- Entries written together: it has come back often, but the user already declined a warning for it (retrospective of #127, mistake book entry 50), and nothing new here makes another check better than that one.

### 2026-12-22 16:49 after 6. Final record

Result: brainstorming, the code review and the structure review follow the glossary and the decision records. A different word is replaced without asking, going against a record is asked at the existing brainstorming stop, and new terms and lasting decisions are written in the issue's own change. The structure review does not propose again what a record decided and records a rejection when the user says yes. Merged as #159 (main) and #160 (ko). Mistake book entries 52 and 53 added; no "blocked" line. This was the last sub-issue of epic #123.
