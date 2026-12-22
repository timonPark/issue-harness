# #95 Review only this issue's changes and resume from its worktree

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/95 |
| Branch | issue/95-review-resume |
| Category | FIX |
| Started | 2026-12-22 09:43 |
| Finished | 2026-12-22 09:49 |
| PR | https://github.com/timonPark/issue-harness/pull/101 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 09:47 | after 3. Waiting for PR review (main 101, ko 102) | 2026-12-22 09:48 |

## History

### 2026-12-22 09:44 before 1-5. Issue, worktree, record

- Issue #95, label FIX, no milestone, no blockers, no comments. Parent epic #94 (sub-issues #95 to #98). The user confirmed the order and asked to start #95 and #98 at the same time; #98 runs in its own worktree by a subagent.
- Worktree ../issue-workflow-95-review-resume on branch issue/95-review-resume from origin/main (311fc91).
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-22 09:44 before 6. Brainstorming

Play back: since issues run in worktrees (#78), two places still assume one folder. The review diff compares with the local default branch, which may be older than the origin/<default branch> the work started from, so other issues' changes show up. The /issue skill and the resume diagram look for the record in work_history/ of the folder they are called in, where an unmerged record does not exist.

Read: docs/issue-workflow/README.md, code-review.md, categories.md, docs/diagrams/issue-workflow.md, .claude/skills/issue/SKILL.md, README.md, CLAUDE-snippet.md.

Mismatches and missed places:
- Two worktrees can carry the same issue number (this repository's second one for the ko pull request). The order says to take the one that has the record. (implementation side)
- Reading a record in origin/<default branch> without checking it out needs `git ls-tree` and `git show`; neither is in the skill's allowed-tools.

- What to make: the review command `git diff --merge-base origin/<default branch>`; one four-step resume order in the workflow document, the /issue skill and the resume diagram (output: that order, used by #96 and #97); then the same in Korean on ko.
- What not to make: recreating a missing worktree; what counts as an approval (#96); worktree setup (#97).
- Done criteria: the six checkboxes of the issue.
- Means of verification: the issue's reproduction commands in a throwaway repository; reading the three places side by side; "Run and check".
- Category: FIX kept; following the documents gives a wrong result, and commands reproduce it.
- Implementation: the full order is written once in the workflow document; the skill gives the same steps briefly and points to it. Rejected: `git diff origin/<default branch>...HEAD`, which leaves out uncommitted changes.
- Nothing only the user can decide: no stop.

### 2026-12-22 09:44 before 7-9. Category, past records, plan

- Category FIX.
- Past records: 0078-worktree-per-issue.md (introduced the worktrees and the "Continuing" rule; the skill, the resume diagram and the review command were not changed with it), 0079-skill-allowed-tools.md (allowed commands in the narrowest form), 0043-diagram-sync.md (diagram and text together).
- Plan:
  1. Run the reproduction and see both problems. Check: the diff lists "other", and the original folder has no record.
  2. Change code-review.md, README.md "Continuing", the /issue skill and the resume diagram. Check: the reproduction with the new command lists two files; the three places give the same order; grep finds no `git diff <default branch>`.
  3. Run and check, code review, verify, apply; then after, with the ko pull request.
- Size judgement: just right. Four documents, no new file or setting.

### 2026-12-22 09:44 FIX 1. Wait for bug reproduction

Not stopped: the issue has reproduction commands. Run before the fix in a throwaway repository:
- `git diff --stat main` → mine, other, work_history/0001-x.md (3 files; "other" belongs to another change).
- `ls ../a/work_history` from the worktree → "No such file or directory": the record is not in the original folder.

### 2026-12-22 09:44 FIX 2. Fix the code

Cause: #78 moved issues into worktrees, but the review command and the skill's and diagram's record lookup still assumed one folder with an up-to-date default branch.
- docs/issue-workflow/code-review.md: the review uses `git diff --merge-base origin/<default branch>` and says why not the local branch.
- docs/issue-workflow/README.md "Continuing": the four-step order (worktree by folder name, record in it, record in origin/<default branch>, start over only with neither).
- .claude/skills/issue/SKILL.md: the same order; allowed-tools gets `git ls-tree` and `git show`.
- docs/diagrams/issue-workflow.md "Resuming after a stop": the same order.
- No test case added: these are documents, and the test scripts cover only scripts/. The reproduction commands in the issue are the check.

### 2026-12-22 09:44 FIX 3. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed. `bash -n` on the three scripts → exit 0. No skipped tests.
- Reproduction with the new command, `git diff --stat --merge-base origin/main` → mine, work_history/0001-x.md only.
- The order tried from the original folder: `git worktree list` finds the #95 folder; `git ls-tree` and `git show` on origin/main find 0091-issue-graph.md with "Finished" filled; #96 has neither, so it would start from before 1.
- grep for `git diff <default` in docs, .claude, README.md, CLAUDE-snippet.md → none.

### 2026-12-22 09:46 FIX 4. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Opus 5.6 (same as the session) | 67 s |

### 2026-12-22 09:46 FIX 5. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | docs/issue-workflow/README.md:22 | A worktree without a record goes to before 4 without looking in origin's default branch or the issue's branches; a leftover second worktree or an exploration would start the issue over | valid | ../issue-workflow-98-open-order-diagram-ko exists and has no #98 record; categories.md switches the same worktree to explore/ |
| Claude Code | docs/issue-workflow/README.md:22 | Continuing from before 4 skips reading the issue and remembering the original folder, which before 5, after 8 and #97 need | valid | before 2 and before 3 are the only places that do it |
| Claude Code | docs/issue-workflow/README.md:23-24 | Before the merge, a missing worktree reaches "neither" and starts over although the issue's branch exists | valid | the record is only on the work branch until the merge |
| Claude Code | docs/issue-workflow/README.md:23 | A stop between removing the worktree and deleting the branches leaves the branches | valid | "already processed" ended there |

### 2026-12-22 09:46 FIX 6. Apply

The order is still four steps, now by where the record is: a worktree with the record; the record in origin/<default branch>; a branch of the issue; no record anywhere. It starts with fetching, reading the issue again and remembering the original folder, and "already processed" does what is left of after 7-9. Changed together in the workflow document, the /issue skill (allowed-tools also gets `git switch explore/*`) and the diagram.

This differs from the four steps written in the issue body: there, a worktree without a record went straight to before 4. The part #97 uses is the same: with no record anywhere, a worktree continues from before 4.

### 2026-12-22 09:46 after 1. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed. No skipped tests.
- `bash -n` run once per script: work_history.sh, project-status.sh, issue-graph.sh → exit 0 each. Correction to FIX 3: the single command in "Run and check" with three files checks only the first (a broken second file still gives exit 0), so that entry had checked only work_history.sh.
- After the review, tried in the throwaway repository: with the worktree removed before the merge, the record is found on the issue branch; with only a second worktree left after the merge, the record is found in origin/main. Neither is started over.
- No file or function deleted or renamed. Output from brainstorming: the four-step order exists in the three places.
- Not checked: the diagram as GitHub renders it (looked at after the push); a whole `/issue` run in a new session.
- Grading (workflow document rules changed: "Continuing", the review instructions): none. No mistake book entry is about resuming an issue or the review's diff.

### 2026-12-22 09:47 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/101
- PR (ko): https://github.com/timonPark/issue-harness/pull/102, from origin/ko as issue/95-review-resume-ko in worktree ../issue-workflow-95-review-resume-ko. The same four files in Korean. Run now on ko: work_history tests 20 passed, issue-graph tests 50 passed, `bash -n` on each script exit 0.

### 2026-12-22 09:48 after 3. PR review

Said "no screen change", what changed, the difference from the issue body (the order for finding earlier work) and what was not checked. The user said to merge. No change to the PRs.

### 2026-12-22 09:49 after 5. Retrospective

1. Automated checks: make "Run and check" check the syntax of every script
   - What happened: the setting's `bash -n a.sh b.sh c.sh` checks only the first file; the rest are passed as arguments. A broken second file still gave exit 0 (after 1, correction to FIX 3). The subagent on #98 noticed it.
   - Where to fix: CLAUDE.md, the "Run and check" setting: run `bash -n` once per script, for example with a for loop.
   - Already prevented?: No. The command passes whatever the second and third scripts contain.
   - Caused by the environment?: Yes. Running the setting exactly as written gives the wrong result.
   - Will it recur?: Yes. Every issue runs it; 0091-issue-graph.md recorded the same three-file command as passed.

Not raised:
- FIX 1 to 3 were recorded together after the edits: my mistake; "Record" in the workflow document already asks for an entry when each step ends (mistake book 20, recurrence of 4).
- The four steps in the issue body could start a finished issue over: caught by the code review, as that step is meant to.

### 2026-12-22 09:49 after 6. Final record

Result: the code review compares with where the branch left origin/<default branch>, and calling /issue again looks for earlier work in one order (a worktree with the record, origin's default branch, a branch of the issue, nothing) in the workflow document, the /issue skill and the diagram. Merged on main (#101) and ko (#102). Tests at after 1: 37 and 50 passed on main, 20 and 50 on ko. Mistake book entry 20 added.
