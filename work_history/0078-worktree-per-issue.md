# #78 One worktree per issue, merge-conflict handling, same-file blockers (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/78 |
| Branch | issue/78-worktree-per-issue |
| Category | |
| Started | 2026-12-19 15:38 |
| Finished | 2026-12-20 17:47 |
| PR | https://github.com/timonPark/issue-harness/pull/80 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-19 15:42 | after 3. Waiting for PR review (main #80, ko #81) | 2026-12-20 17:47 |

## History

### 2026-12-19 15:39 before 1. Receive the issue identifier

#78. Given by the user in this session (sub-issue of epic #75, first of #76–#79).

### 2026-12-19 15:39 before 2. Read the issue

Title as above, label DOCS, no milestone, no blockers, no comments, parent epic #75. #77 is blocked by this issue (same file docs/issue-workflow/README.md).

### 2026-12-19 15:39 before 3. Create the branch

Working tree has only an untracked .claude/issue-briefs/ (the hand-off brief, outside this issue); left untouched. Original branch main. Created issue/78-worktree-per-issue from latest origin/main in this folder: the worktree rule does not exist until this issue is merged.

### 2026-12-19 15:39 before 4. Check out

On issue/78-worktree-per-issue.

### 2026-12-19 15:39 before 5. Create the record · mark in progress

Created this record file. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-19 15:39 before 6. Brainstorming

- Read: docs/issue-workflow/README.md (before, after, rules), registration.md (rules for cutting, rule 5), code-review.md, categories.md (Exploration), docs/diagrams/issue-workflow.md, README.md summaries, CLAUDE-snippet.md, scripts/work_history.sh (the record folder is found from the script's own location, so a script called by a path into another folder writes that folder's records), mistake book, 0007-merge-wait.md.
- Now: before 3–4 switch branches in the one working folder and stop on uncommitted changes; after 4 stops on CONFLICTING; registration rule 5 sets blockers only for issues that must finish first.
- Content: fits. Cases the issue did not name, added to the plan:
  - Continuing: the record of an issue in progress lives in its worktree, so "if the issue already has a record file" must look in that worktree.
  - after 5–6: the default branch is checked out in the original folder, so the worktree cannot check it out. Final record: in the worktree, fetch, `git switch --detach origin/<default branch>`, commit, `git push origin HEAD:<default branch>`.
  - code-review.md tells reviewers to diff "from the repository root"; it must be the worktree root.
  - categories.md exploration: the explore branch is created and switched inside the worktree.
  - after 8 "Back to the original branch" becomes going back to the original folder, which never left its branch.
- Decision asked of the user (worktree location): recommended a sibling folder `../<repository folder name>-<number>-<English name>` (as in the issue; no .gitignore change in installing repositories) over `.claude/worktrees/` inside the repository. The user agreed.
- Decided myself: conflicts are resolved by merging the default branch into the issue branch, not rebasing, so no force push and the reviewed commits stay; the PR is squash-merged anyway.
- Category: DOCS.
- Means of verification: read the changed steps; grep diagrams, the five READMEs and the snippet for worktree and conflict wording; "Run and check" on main and ko.
- Not to make: script changes (scripts already work from any worktree root), launcher commands, shared non-file resources, a new user stop (conflict resolution returns to the existing after 3 wait).
- Done criteria: the eight in the issue.

### 2026-12-19 15:39 before 7. Confirm the category

DOCS, same as the label.

### 2026-12-19 15:39 before 8. Check past records

Overlap: 0007-merge-wait.md (added the CONFLICTING stop in after 4 and its dotted line in the diagram; this issue replaces that stop), 0032-diagram-waits.md (diagram wait boxes), 0072-claude-rules-count.md (main PR then ko PR with branch issue/<n>-<name>-ko, record on main, merge with explicit -R; mistake book 7, 9, 10).

### 2026-12-19 15:39 before 9. Write the plan

DOCS:
1. docs/issue-workflow/README.md: rules (worktree, scripts by relative path from it, continuing), before 3–4, after 4 (conflict), after 5–6 (detached final record), after 8–9 (leave and remove the worktree). Check: read the steps.
2. registration.md rule 5; code-review.md (worktree root); categories.md exploration. Check: grep.
3. docs/diagrams/issue-workflow.md (and registration diagram if rule 5 shows), README.md and README.ja/ko/la/zh.md summaries, CLAUDE-snippet.md summary. Check: grep worktree in each.
4. after 1 with grading; PR to main.
5. ko: branch issue/78-worktree-per-issue-ko from origin/ko, the same in Korean, Run and check, PR to ko.
6. Both PRs to the user's review together.

### 2026-12-19 15:40 DOCS 1. Write the documents

- docs/issue-workflow/README.md: new "Worktree" rule (sibling folder `../<repository folder name>-<number>-<English name>`, everything from before 3 to after 8 runs inside it, scripts by relative path from its root, the original folder is not touched); "Continuing" looks in the issue's worktree; before 3 creates the branch with `git worktree add -b`, before 4 renamed "Go into the worktree"; the uncommitted-changes stop replaced (no longer blocks; stops only if the folder is taken by something else); after 4 CONFLICTING now goes to a new "Merge conflicts" section (merge the default branch in, resolve, record in record and PR Changes, back to after 1, review again at after 3); after 5 detaches to origin/<default branch> in the worktree; after 6 pushes with `git push origin HEAD:<default branch>`; after 8 "Back to the original folder"; after 9 removes the worktree too.
- registration.md rule 5: also sub-issues that will change the same files.
- code-review.md: reviewers diff from the worktree root (new `<worktree path>` placeholder).
- categories.md Exploration: the explore branch is created and left inside the issue's worktree.
- docs/diagrams/issue-workflow.md: B3, B4, A8, A9 labels, B3 halt reason, CONFLICTING now loops through a resolve box back to A1, one line on the worktree span. docs/diagrams/issue-registration.md: R5 label names same-file blockers.
- README.md and README.ja/ko/la/zh.md: the `/issue` feature line mentions the worktree; summary diagram B2 "Worktree · branch", A8 "Worktree · branch cleanup", conflict dotted line A4 → A1 (labels are English in every README).
- CLAUDE-snippet.md: before and after summary lines, one new bullet (worktree, conflict handling), "worktree and branch deletion" done without asking.

### 2026-12-19 15:40 after 1. Tests and checks pass

Run now: `scripts/tests/work_history.test.sh` → 21 passed, 0 failed, no skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → no output (pass).
- `wc -l CLAUDE.md CLAUDE-snippet.md` → 41 + 65 = 106 (≤ 200).
- `grep -ci worktree`: README.md, README.ja/ko/la/zh.md 3 each, CLAUDE-snippet.md 4, issue-workflow diagram 4, workflow README 10, categories 2, code-review 1, registration 1.
- Renamed step names (before 4 "Check out", after 8 "Back to the original branch", after 9 "Delete the branch"): grep in CLAUDE.md, the "Read first" documents and .claude/skills → no old name left except earlier work_history records (history, not changed).
- No project-specific values: the folder name pattern uses placeholders; git commands only.
- Outputs: none in the issue.

Grading (workflow documents changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 1 | Flow changed without diagrams and README summaries | Diagrams, five READMEs, snippet | none | Followed here; the change does not touch that rule |
| 9 | Branch name collision, failed checkout overwrote the work tree | before 3–4 worktree | not blocked | Issue branches now get their own folder, but the ko PR branch of a main-and-ko issue is still created by hand and the workflow says nothing about it |
| 2–8, 10 | (others) | — | none | Not related to worktrees, conflicts or blockers |

### 2026-12-19 15:41 after 2. Commit · push · PR

PR (main): https://github.com/timonPark/issue-harness/pull/80 (body starts with "Refs #78").

### 2026-12-19 15:42 after 2. Commit · push · PR

PR (ko): https://github.com/timonPark/issue-harness/pull/81. Branched from origin/ko as issue/78-worktree-per-issue-ko (0072's naming, mistake book 9). The same changes in Korean in ko's workflow README, registration.md, code-review.md, categories.md, both diagrams, README.md and CLAUDE-snippet.md (ko has only README.md; ko's workflow README has no Language rule, so the worktree rule is the first rule there).
Run now on ko: `scripts/tests/work_history.test.sh` → 20 passed, 0 failed, no skipped; `bash -n ...` → pass; `wc -l CLAUDE.md CLAUDE-snippet.md` → 40 + 61 = 101.
First switch to the ko branch was refused because the uncommitted PR-url change in this record would be overwritten; committed it first, nothing lost.

### 2026-12-20 17:47 after 3. PR review

PRs: main https://github.com/timonPark/issue-harness/pull/80, ko https://github.com/timonPark/issue-harness/pull/81. Said "no screen change", that two sessions at once was not tried, and that mistake book 9 is not blocked. Checked session hooks before asking (mistake book 7): only the user-level orca status hooks, none blocks a merge. The user approved merging both.

### 2026-12-20 17:47 after 4. More work or merge

Merged main #80 and ko #81 (squash) with an explicit `-R timonPark/issue-harness` (mistake book 7); both MERGED. The mergeable check was chained with `&&` before the merge and printed UNKNOWN, but `gh pr view` exits 0, so the merge ran without waiting for MERGEABLE; GitHub accepted it (both had shown MERGEABLE a moment earlier).

### 2026-12-20 17:47 after 5. Retrospective

Proposals: none.

Not raised:
- Switching to the ko branch was refused because the PR url was set in the record but not committed yet: my mistake; after 2 says to commit and push the PR url, which would have avoided it. Once, nothing lost.
- Merged right after a mergeable check that printed UNKNOWN, because `&&` does not stop on that output: my mistake; after 4 says to wait until MERGEABLE. Once, no harm.
- No written procedure for the ko PR branch of a main-and-ko issue, now that issues run in worktrees: already prevented in practice; before 8 finds 0072 and 0078, which give the branch name and order, and a worktree can switch to that branch like any folder.

Mistake book: added entries 11–12. Grading had no "blocked", so no blocked lines.

### 2026-12-20 17:47 after 6. Final record

Result: issues now run in their own worktree beside the repository, a CONFLICTING PR is resolved by merging the default branch in, checked again and sent back to review, cleanup removes the worktree, and registration rule 5 also blocks sub-issues that change the same files. Applied on main (#80) and ko (#81), with diagrams, all READMEs and the snippet. This issue itself was processed with the earlier rules (branch in the one folder), since the worktree rule did not exist until the merge.
