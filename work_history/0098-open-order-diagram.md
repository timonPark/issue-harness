# #98 Open the order diagram in the browser at registration

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/98 |
| Branch | issue/98-open-order-diagram |
| Category | DOCS |
| Started | 2026-12-22 09:44 |
| Finished | 2026-12-22 09:49 |
| PR | https://github.com/timonPark/issue-harness/pull/99 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 09:45 | after 3. Waiting for PR review (main #99, ko #100) | 2026-12-22 09:48 |

## History

### 2026-12-22 09:44 before 1-5. Issue, worktree, record

- Issue #98, label DOCS, open, no milestone, no blockers, no comments. Parent epic #94. The user asked to start #95 and #98 at the same time; #95 is processed in its own worktree by the parent session.
- Worktree ../issue-workflow-98-open-order-diagram on branch issue/98-open-order-diagram from origin/main (311fc91).
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-22 09:44 before 6. Brainstorming

Play back: at registration step 10 the user gets only a file path and must find and open the file before confirming the order. The user wants it opened in the browser. "Do not open a browser" was an implementation-side decision of #91, now replaced by the user's request.

- Mismatches: none. README.md (and translations) and CLAUDE-snippet.md mention the order confirmation without saying how the file is opened, so they stay true and need no change.
- What to make: registration.md (step 10 of the table, "Order diagram"), docs/diagrams/issue-registration.md, .claude/skills/issue-new/SKILL.md (step 10 and allowed-tools); then the same in Korean on ko. Outputs listed in the issue: none.
- What not to make: changes to scripts/issue-graph.sh or the diagram's look; opening a browser at other steps; Windows without a Linux shell.
- Done criteria: the issue's six checkboxes.
- Means of verification: read the changed step for each case (opening fails, drawn again, cycle, Diagram tool); draw epic #94 and open it with the documented command; "Run and check". xdg-open cannot be run on this macOS machine: listed as not checked.
- Category: DOCS kept; only workflow text, a diagram and a skill change.
- Implementation: the agent runs `open` or `xdg-open`, as the issue decides. The allowed patterns are `open */issue-graph-*` and `xdg-open */issue-graph-*`: they need a path whose file name starts with issue-graph- and match with or without quotes. Rejected: `open *`, which allows any file or url.
- Nothing only the user can decide: no stop.

### 2026-12-22 09:44 before 7-9. Category, past records, plan

- Category DOCS.
- Past records: 0091-issue-graph.md (made step 10 and the order diagram; places to change, ko PR from origin/ko in a sibling worktree), 0079-skill-allowed-tools.md (narrow allowed-tools forms), 0043-diagram-sync.md (diagram kept in line with the text).
- Plan: 1. registration.md, the diagram and the skill (check: read each case, grep the old sentence). 2. Real run of the changed step on epic #94. 3. after 1, main PR. 4. ko worktree and PR, checks there.
- Size judgement: just right. Three files, no script; the failure, redraw, cycle and Diagram tool cases are one sentence each.

### 2026-12-22 09:44 DOCS 1. Write the documents

- docs/issue-workflow/registration.md: step 10 opens the drawn order; "Order diagram" has a new step 3 (`open` on macOS, `xdg-open` on Linux; if it fails, say so in one line and go on; a "Diagram tool" file may ask for permission), and opens the file again after a redraw and on a blocker cycle. The sentence that said not to open a browser is gone.
- docs/diagrams/issue-registration.md: the order diagram box says it is opened in the browser.
- .claude/skills/issue-new/SKILL.md: step 10 and `order <reply>` open the diagram; allowed-tools has `open */issue-graph-*` and `xdg-open */issue-graph-*`.
- README.md, its translations and CLAUDE-snippet.md: unchanged; they do not say how the file is shown.
- Followed the changed step on epic #94 (four sub-issues): `scripts/issue-graph.sh 94` printed the path, `open <path>` → exit 0.
- Failure path: `xdg-open` does not exist on this macOS machine and `open` on a missing file fails; both exit non-zero, so the "could not be opened" case can be seen from the exit status.
- Not checked: `xdg-open` on Linux; whether the allowed-tools patterns skip the permission prompt in a new `/issue-new` run.

### 2026-12-22 09:44 after 1. Tests and checks pass

- Run now: `scripts/tests/work_history.test.sh` → 37 passed, 0 failed; `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed (run at the same time); `bash -n` on each of the three scripts → exit 0. No skipped tests. CLAUDE.md + CLAUDE-snippet.md = 108 lines.
- Nothing deleted or renamed. Outputs listed in brainstorming: none.
- Grading (registration step 10 and the /issue-new skill changed): none. No mistake book entry is about showing the order diagram.

### 2026-12-22 09:45 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/99 (d69352c)
- PR (ko): https://github.com/timonPark/issue-harness/pull/100, from origin/ko as issue/98-open-order-diagram-ko in worktree ../issue-workflow-98-open-order-diagram-ko. The same three files in Korean.
- Run now on ko: `scripts/tests/work_history.test.sh` → 20 passed, 0 failed; `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed; `bash -n` on each of the three scripts → exit 0; `scripts/issue-graph.sh 94` → exit 0.

### 2026-12-22 09:48 after 3. PR review

Said "no screen change", what changed and what was not checked (xdg-open on Linux, the permission prompt in a new /issue-new run). The user said to merge. No change to the PRs.

### 2026-12-22 09:49 after 5. Retrospective

Proposals: none here. The "Run and check" command that checks only the first script was found in this issue and is proposed in 0095-review-resume.md after 5.

Not raised: none.

### 2026-12-22 09:49 after 6. Final record

Result: registration step 10 opens the order diagram in the default browser (`open` or `xdg-open`) and still gives the path; if it cannot be opened, it says so and goes on. Merged on main (#99) and ko (#100). Tests at after 1: 37 and 50 passed on main, 20 and 50 on ko. Not checked: `xdg-open` on Linux, the permission prompt in a new /issue-new run.
