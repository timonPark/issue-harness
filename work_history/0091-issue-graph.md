# #91 Draw the sub-issue order as a diagram and confirm it at registration step 10 (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/91 |
| Branch | issue/91-issue-graph |
| Category | FEAT |
| Started | 2026-12-21 14:27 |
| Finished | 2026-12-21 14:45 |
| PR | https://github.com/timonPark/issue-harness/pull/92 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-21 14:43 | after 3. Waiting for PR review (main #92, ko #93) | 2026-12-21 14:44 |

## History

### 2026-12-21 14:29 before 1-5. Issue, worktree, record

- Issue #91, label FEAT, no milestone, no blockers. Parent epic #90 (one sub-issue). The user asked to process it after seeing it was the only open work issue.
- Worktree ../issue-workflow-91-issue-graph on branch issue/91-issue-graph from origin/main (955296c).
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-21 14:29 before 6. Brainstorming

Play back: after registration the user is told which issues can start now, but never sees the order. Blockers live in scattered `blockedBy` fields, so an unneeded chain (12 issues in a row in another project) goes unnoticed. Add a script that draws the epic's sub-issues and blockers as a standalone HTML file, and a stop at registration step 10 where the user confirms the order before being told what to start.

Read: registration.md, docs/diagrams/issue-registration.md, README.md (and the four translations), CLAUDE-snippet.md, CLAUDE.md, .claude/skills/issue-new/SKILL.md, scripts/work_history.sh and its test. `gh issue view <n> --json subIssues` and `--json blockedBy` both work with gh 2.94; blocker nodes carry number, state, title and url.

Mismatches and missed places:
- The /issue-new skill's allowed-tools does not include the new script; without it step 10 asks for permission. Add `Bash(scripts/issue-graph.sh *)`.
- README "People decide only at fixed points" lists the registration stops; it must name the order confirmation too.
- A sub-issue blocked by a waiting-outside issue (transitively) cannot be in a start group either; it goes in the same "waiting outside" group, naming the issue it waits behind. Issues blocked by a cycle but not in it go in a "blocked by the cycle" group. (implementation side)
- Default output path when none is given: `${TMPDIR:-/tmp}/issue-graph-<epic>.html`, so the repository's working tree stays clean. (implementation side)

- What to make: `scripts/issue-graph.sh <epic number> [output file]` (output from "Inputs and outputs"); `scripts/tests/issue-graph.test.sh` with a fake `gh` on PATH serving fixed JSON; the "Diagram tool" row in the snippet's settings table and `none` in CLAUDE.md; "Run and check" in CLAUDE.md runs the new test and `bash -n scripts/issue-graph.sh`; registration step 10 (diagram, stop with two or more sub-issues, fix blockers and redraw); the registration diagram, README registration diagram, "What's inside", "Update" and the stops bullet in all five READMEs; the snippet's registration summary; the /issue-new skill. Then the same in Korean on ko.
- What not to make: drawing at play-back; opening a browser; any JS library or network fetch in the HTML.
- Done criteria: as in the issue's seven checkboxes.
- Means of verification: the test script with fixed JSON (no blockers, closed blocker, outside blocker, cycle, closed sub-issue), seen failing first; a real run on epic #45 (six sub-issues, chained closed blockers) and #6 (a blocker outside the epic); "Run and check" on main and ko.
- Category: FEAT kept; a new command plus a new step.
- Implementation: bash fetches with gh, jq builds the model (boxes, arrows, groups) and renders inline SVG plus a text list; the data is also embedded as JSON in the HTML so a "Diagram tool" can draw from it. Rejected: Mermaid in the HTML (needs a script from the network, not standalone).
- Nothing only the user can decide: no stop.

### 2026-12-21 14:29 before 7-9. Category, past records, plan

- Category FEAT.
- Past records: 0009-list-first.md (added the step 5 list-confirmation stop to registration: same set of places to change, text, both diagrams, snippet summary), 0043-diagram-sync.md (keeping diagrams and READMEs in line), 0088-history-check.md and 0076-hangul-guard.md (script test style: plain bash test file, check helper, see it fail first), 0079-skill-allowed-tools.md (main then ko PR from origin/ko as issue/<n>-<name>-ko).
- Plan:
  1. Tests first: scripts/tests/issue-graph.test.sh with a fake gh on PATH and five fixtures (no blockers; closed blocker and closed sub-issue; open blocker outside the epic plus one waiting behind it; cycle plus one blocked by it; missing argument). Check: run it before the script exists, every case fails.
  2. scripts/issue-graph.sh until the test passes. Check: test passes, `bash -n`, only bash, awk, date, gh, jq, git used (grep the commands).
  3. Docs: registration.md step 10 and notes, docs/diagrams/issue-registration.md, CLAUDE-snippet.md (row and summary), CLAUDE.md (row, Run and check), README.md and four translations (registration diagram, stops bullet, What's inside, Update), /issue-new skill. Check: read each; grep "Diagram tool" and "issue-graph" in all of them; snippet + CLAUDE.md under 200 lines.
  4. Real check: run on epic #45 and #6, record path, boxes and arrows.
  5. Code review, verify, apply; after; then the ko PR.
- Size judgement: just right. One script with its test and one step change across the documents that must stay in line; no layout engine, no JS, no options beyond the issue's two arguments.

### 2026-12-21 14:36 FEAT 1. TDD

- Test first: scripts/tests/issue-graph.test.sh with a fake gh on PATH serving fixed JSON. Before the script existed: 5 passed, 34 failed (the 5 that passed are "absent" checks: no second start group, no external script, closed issue in no group, non-number epic, cycle exits non-zero).
- scripts/issue-graph.sh: bash reads the epic and each sub-issue (by url) with gh; one jq program builds the model (boxes, arrows, start groups, waiting outside, cycle, blocked by the cycle, columns); a second renders HTML with an inline SVG, a text list of groups and blockers, and the model as JSON in `<script id="graph-data">`. Uses only bash, gh and jq; works on macOS bash 3.2 (no mapfile).
- Looking at a rendered screenshot (headless Chrome, session scratchpad) found a bug the tests missed: with two or more start groups the waiting, cycle and blocked-by-cycle groups were repeated per start group (jq `as $k |` bound over the commas). Added an issue blocked by a free one to case C; seen failing (38 passed, 3 failed), then fixed with parentheses.
- Layout from the screenshots: arrows that skip columns dip under the boxes; arrows within one column (closed issues) bend out of the left edge.
- Docs: registration.md step 10 "Confirm the order · notify" and a new "Order diagram" section (run the script, the Diagram tool instead if set, give the path and stop, fix blockers with gh issue edit --add-blocked-by/--remove-blocked-by and redraw, cycle and waiting-outside handling, skipped for one sub-issue); docs/diagrams/issue-registration.md (order confirmation stop and the redraw loop); CLAUDE-snippet.md (summary line, "Diagram tool" row); CLAUDE.md ("Diagram tool" none, Run and check runs the new test and bash -n on the script); README.md and README.ko/zh/ja/la.md (registration diagram, the fixed-points bullet, What's inside rows, chmod line, Update step 3); .claude/skills/issue-new/SKILL.md (allowed-tools and the step 10 stop).

### 2026-12-21 14:36 FEAT 2. Tests and checks pass

`scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 41 passed, 0 failed. `bash -n scripts/work_history.sh scripts/project-status.sh scripts/issue-graph.sh` → exit 0. No skipped tests. CLAUDE.md + CLAUDE-snippet.md = 108 lines.

### 2026-12-21 14:36 FEAT 3. Real check

Run against real GitHub with the real gh (output files in the session scratchpad, not the repository):
- `scripts/issue-graph.sh 45 <scratchpad>/real-45.html` → exit 0. Boxes: #46-#51, all closed. Arrows (all closed): #46→#47, #46→#48, #47→#48, #48→#49, #48→#50, #46→#50, #46→#51, #48→#51. No start groups ("No open sub-issues."). Matches `blockedBy` read with gh.
- `scripts/issue-graph.sh 6 <scratchpad>/real-6.html` → exit 0. Boxes: #7-#12 closed, #3 closed and marked outside. Arrow #3→#9 (closed).
- `scripts/issue-graph.sh 90 <scratchpad>/real-90.html` → exit 0. Box #91 open, start group 1 = #91, no arrows.
- Opened #45 and a mixed fixture in headless Chrome and looked at the screenshots: boxes, arrows, column names and the cycle warning are visible.

### 2026-12-21 14:40 FEAT 4. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Opus 5.5 (same as the session) | 107 s |

### 2026-12-21 14:40 FEAT 5. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | scripts/issue-graph.sh:53 | A cycle whose member also waits on an open outside issue is put in "waiting outside"; no cycle reported, exit 0 | valid | step placed the outside-blocked issue in wait before cycles were looked for; new case F failed before the fix |
| Claude Code | scripts/issue-graph.sh:170 | graph-data drops the boxes (del(.columns)); closed and outside boxes have no title or state | valid | registration.md says the boxes are in that JSON |
| Claude Code | .claude/skills/issue-new/SKILL.md:12 | The step 10 stop has no reply form; a plain reply loses allowed-tools, and `publish <reply>` would publish again | valid | the skill defines only `publish`; README reply guidance lists only /issue and /issue-new publish |
| Claude Code | scripts/issue-graph.sh:91 | An arrow joining two separate cycles is marked as a cycle | valid | marked when both ends were in $cycle |
| Claude Code | docs/issue-workflow/registration.md:151 | "give the new path" though the redraw overwrites the same file | valid | default path is fixed per epic |
| Claude Code | scripts/tests/issue-graph.test.sh:121 | Missing tests: cycle with an outside blocker, graph-data contents, sub-issue in another repository | valid | none of the three were covered |
| Claude Code | scripts/tests/issue-graph.test.sh:118 | Test name says "with two start groups" but asserts only the count for #21 | valid | name did not say what was asserted |

### 2026-12-21 14:40 FEAT 6. Apply

- Tests added first (cases F cycle with an outside blocker, G two joined cycles, H sub-issue in another repository, I graph-data contents) and the misleading test renamed. Seen failing before the fix: 45 passed, 5 failed ("cycle with an outside blocker: exits non-zero", "... both in the cycle", "joined cycles: joining arrow not marked", "graph data: closed sub-issue box with title and state", "graph data: outside box"). H and the parse/groups checks passed already.
- scripts/issue-graph.sh: cycles are found first over all open in-epic blockers, and cycle members are never placed; an arrow is marked as a cycle only when its target leads back to its source; graph-data keeps the columns with every box.
- .claude/skills/issue-new/SKILL.md: argument `order <reply>` continues step 10 without publishing again, and the step 10 stop asks for it. README.md and README.ko/zh/ja/la.md: the reply guidance lists `/issue-new order <reply>`.
- registration.md: the redraw overwrites the same file and the path is given again.

### 2026-12-21 14:40 after 1. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed. `bash -n scripts/work_history.sh scripts/project-status.sh scripts/issue-graph.sh` → exit 0. No skipped tests.
- No file or function was deleted or renamed. Registration step 10 was renamed "Confirm the order · notify"; grep for "10. Notify" and "Notify" in docs, README*.md and CLAUDE-snippet.md: only the diagrams' final "Notify" node remains, which is right.
- Output from brainstorming: `scripts/issue-graph.sh <epic number> [output file]` exists.
- Grading (workflow documents changed: registration step 10, the /issue-new skill): none. No mistake book entry is about registration step 10 or the order of sub-issues; entry 1 (diagrams not updated) and 15 (allowed-tools listed from backticked commands only) concern how changes are made, and this issue changes no rule about them.
- ko PR not yet made: it follows this PR as the issue asks.

### 2026-12-21 14:43 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/92
- PR (ko): https://github.com/timonPark/issue-harness/pull/93, from origin/ko as issue/91-issue-graph-ko in worktree ../issue-workflow-91-issue-graph-ko. The script's comments, messages and page text, the test names, registration step 10 and its new section, the diagram, the snippet (the new setting row), CLAUDE.md (the setting set to none in Korean, Run and check), README.md and the skill, all in Korean.
- Run now on ko: `scripts/tests/work_history.test.sh` → 20 passed, 0 failed; `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed; `bash -n` on the three scripts → exit 0; real run on epic #6 → Korean page, #3 marked outside, arrow #3→#9 (closed).
- The first try of this entry quoted the Korean names and was refused by the script's Hangul check; nothing was written then. The PR cell and the pause row were committed before this entry (commit "docs: #91 PR urls and review pause").

### 2026-12-21 14:44 after 3. PR review

Said "no screen change" and gave two HTML files to open (real epic #45 and a mixed fixture). Recommended keeping the step 10 stop for two or more sub-issues only. The user said to merge both PRs. No change to the PRs.

### 2026-12-21 14:45 after 5. Retrospective

Proposals: none.

Not raised:
- Quoted Korean names in the ko PR entry (mistake book 19, recurrence of 16): the script refused the entry and the record stayed English, so the current check already prevents the harm; putting the commit on a later line of the same call was my mistake.
- jq reserved word `label` used as a function name, and a jq precedence bug (`as $k |` over commas) that repeated groups: caught by the tests and by looking at a rendered screenshot before review; implementation mistakes, not the environment.
- The code review found seven valid points (a hidden cycle, missing boxes in the embedded data, no reply form for the new stop, test gaps): the review step worked as designed; nothing the documents failed to ask for.

### 2026-12-21 14:45 after 6. Final record

Result: `scripts/issue-graph.sh <epic number> [output file]` draws an epic's sub-issues, blockers and start groups as a standalone HTML file; registration step 10 draws it for epics with two or more sub-issues and stops until the user confirms the order (`/issue-new order <reply>`), fixing blockers and redrawing on change. New "Diagram tool" setting (none here). Applied on main (#92) and ko (#93). Tests at after 1: work_history 37 passed, issue-graph 50 passed on main; on ko 20 and 50 passed. Mistake book entry 19 added.
