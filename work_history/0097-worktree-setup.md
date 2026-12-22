# #97 Prepare each new worktree with a "Worktree setup" setting

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/97 |
| Branch | issue/97-worktree-setup |
| Category | DOCS |
| Started | 2026-12-22 10:00 |
| Finished | 2026-12-22 10:03 |
| PR | https://github.com/timonPark/issue-harness/pull/105 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 10:02 | after 3. Waiting for PR review (main 105, ko 106) | 2026-12-22 10:03 |

## History

### 2026-12-22 10:00 before 1-5. Issue, worktree, record

- Issue #97, label DOCS, no milestone, blocker #96 CLOSED, no comments. Parent epic #94; this is its last open sub-issue.
- Worktree ../issue-workflow-97-worktree-setup on branch issue/97-worktree-setup from origin/main (c9d56c3). Original folder: the repository folder, on main.
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-22 10:00 before 6. Brainstorming

Play back: a new worktree has only tracked files, so packages and ignored local files are missing and checks fail for reasons unrelated to the issue. A setting names the commands that prepare it, and before 4 runs them.

Read: docs/issue-workflow/README.md, docs/diagrams/issue-workflow.md, CLAUDE-snippet.md, CLAUDE.md, README.md and its four translations, 0078-worktree-per-issue.md, 0095-review-resume.md.

Mismatches and missed cases:
- The issue checks only for new files. A setup command can also change a tracked file (a lock file), which would be committed the same way, so `git status --short` must print nothing at all.
- A stop in before 4 comes before the record exists, so there is no pauses table to fill: only tell the user.
- `cp -n` can fail when the file already exists, depending on the version, so the example uses plain `cp`, which is safe to run twice.
- README.md's install text says the "Run and check" commands are not in the skills' allowed-tools; the same is true for the new item, so it is named there too.

- What to make: the points of the issue body plus the above. Output: the settings item name "Worktree setup".
- What not to make: setup commands in allowed-tools, port or database conflicts, a setup script.
- Done criteria: the seven checkboxes of the issue.
- Means of verification: the throwaway repository from "How to verify", also a second run, a failing command and a file git does not ignore; line count; "Run and check" with bash -n once per script; the diagram on GitHub after the push.
- Category: DOCS, as labelled.
- Nothing only the user can decide: no stop.

### 2026-12-22 10:00 before 7-9. Category, past records, plan

- Category DOCS.
- Past records: 0078-worktree-per-issue.md (introduced the worktrees), 0095-review-resume.md (a worktree without a record continues from before 4), 0091-issue-graph.md (added the last settings item, "Diagram tool", and its line in "Update").
- Plan:
  1. The item in CLAUDE-snippet.md and CLAUDE.md; before 4 and its notes in the workflow document. Check: the throwaway repository.
  2. The diagram's before 4 box, "Update" and the install text in README.md and the four translations. Check: grep for the item name in every file.
  3. after 1 with grading, the main pull request and the Korean one for ko.
- Size judgement: just right. One settings row and one step; no script.

### 2026-12-22 10:01 DOCS 1. Write the documents

- CLAUDE-snippet.md: the "Worktree setup" row with its description and example. CLAUDE.md: the row with none.
- docs/issue-workflow/README.md: before 4 runs the commands; a new part "Worktree setup" says what `<original folder>` is, the two stops (a command fails, `git status --short` prints anything), a missing item read as none, and that the commands run again only without a record.
- docs/diagrams/issue-workflow.md: the before 4 box and the stop from it.
- README.md and the four translations: the item in "Update" and in the install text about permissions.

### 2026-12-22 10:01 after 1. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed. No skipped tests. `bash -n` once per script: work_history.sh, project-status.sh, issue-graph.sh → exit 0 each.
- Throwaway repository with `.env` in .gitignore and a space in the original folder's path: the example's copy command from inside the worktree puts `.env` there and `git status --short` prints nothing; a second run gives the same; a missing source file gives exit 1; copying a file git does not ignore shows `?? local.cfg`.
- CLAUDE.md and CLAUDE-snippet.md → 110 lines together.
- The item name "Worktree setup" is in all nine documents that need it. No file or function deleted or renamed.
- Not checked: `npm ci` in the example (this repository has no packages); the diagram as GitHub renders it (looked at after the push); a real `/issue` run in a new session.
- Grading (workflow document rules changed: before 4): none. No mistake book entry is about preparing a worktree.

### 2026-12-22 10:02 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/105
- PR (ko): https://github.com/timonPark/issue-harness/pull/106, from origin/ko as issue/97-worktree-setup-ko in worktree ../issue-workflow-97-worktree-setup-ko. The same change in Korean, five files. Run on ko: work_history tests 20 passed, issue-graph tests 50 passed, `bash -n` on each script exit 0.
- Looked at the whole-flow diagram as GitHub renders it: it draws without an error on both branches. In the part seen, the ko diagram shows the setup in the before 4 box and the main diagram shows the new stop's label.

### 2026-12-22 10:03 after 3. PR review

Said "no screen change", what changed, that the stop also covers changed files, and what was not checked. The user approved with "Yes, merge it". Both pull requests were open, with no reviews or comments on GitHub. No change to them.

### 2026-12-22 10:03 after 4. Merge

Main 105 was UNKNOWN right after the push of the pause record; merged after a later check said MERGEABLE. 105 and 106 merged by squash, each in its own command; both states read as MERGED.

### 2026-12-22 10:03 after 5. Retrospective

Proposals: none new.

Not raised:
- "Run and check" checks the syntax of only the first script: already proposed in 0095-review-resume.md after 5 and not registered yet; the user will be shown a draft after this issue.

### 2026-12-22 10:03 after 6. Final record

Result: a "Worktree setup" setting names the commands that prepare a new worktree, before 4 runs them and stops when one fails or `git status --short` prints anything, and a table without the item is read as none. Merged on main (#105) and ko (#106). No mistake book entry. This was the last open sub-issue of epic #94.
