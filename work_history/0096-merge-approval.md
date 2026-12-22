# #96 Merge only on a clear approval and ask before irreversible data patches

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/96 |
| Branch | issue/96-merge-approval |
| Category | DOCS |
| Started | 2026-12-22 09:51 |
| Finished | 2026-12-22 09:59 |
| PR | https://github.com/timonPark/issue-harness/pull/103 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 09:54 | after 3. Waiting for PR review (main 103, ko 104) | 2026-12-22 09:58 |

## History

### 2026-12-22 09:51 before 1-5. Issue, worktree, record

- Issue #96, label DOCS, no milestone, blocker #95 CLOSED, no comments. Parent epic #94.
- Worktree ../issue-workflow-96-merge-approval on branch issue/96-merge-approval from origin/main (998e616). Original folder: the repository folder, on main.
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-22 09:51 before 6. Brainstorming

Play back: after 4 merges when there is "no other feedback", so calling the issue again without a reply can merge an unreviewed pull request. DATA can run an irreversible patch without asking. The documents count four stops, but FEAT already has a fifth. Only "merge and cleanup" is kept apart, while the same mistake happened with commits and pushes.

Read: docs/issue-workflow/README.md, categories.md, brainstorming.md, docs/diagrams/issue-workflow.md, .claude/skills/issue/SKILL.md, CLAUDE-snippet.md, README.md and its four translations, work_history/mistakes.md.

Mismatches and missed cases:
- "When called again, write the resume time" and the same words in the /issue skill contradict staying stopped with no reply.
- The issue does not say what to do when the pull request was closed without a merge, or when a reply mixes approval and changes.

Asked the user, with the plan:
- Change .claude/skills/issue/SKILL.md too? Yes, as recommended.
- A pull request closed without a merge: say so and stay stopped, as recommended.
- A reply that approves and also asks for changes counts as a request for changes (stated in the plan, accepted).

- What to make: the rules in the issue body, plus the three points above. Output: the list of five places that stop for the user.
- What not to make: stops for abnormal situations, irreversible actions in CHORE, hooks or scripts for the separate-commands rule.
- Done criteria: the seven checkboxes of the issue.
- Means of verification: reading after 4 for each reply; grep for "four places"; comparing the five places in the seven documents; the diagram as GitHub renders it after the push; "Run and check", with bash -n once per script.
- Category: DOCS, as labelled. Only documents and the skill text change.
- Implementation: the pause row stays open while the issue stays stopped, so one wait is one row. Rejected: a new row at every call without a reply.

### 2026-12-22 09:51 before 7-9. Category, past records, plan

- Category DOCS.
- Past records: 0007-merge-wait.md (after 4's mergeable wait), 0008-real-check.md (FEAT's ask-first rule, left out of the four places then), 0032-diagram-waits.md (the REALW box), 0095-review-resume.md (the "Continuing" order), 0043-diagram-sync.md (diagram and text together).
- Plan:
  1. Workflow README (Stops, When stopping, Separate commands, after 3 and 4) and categories.md DATA. Check: after 4 answers every reply from the text alone.
  2. The /issue skill, the diagram, CLAUDE-snippet.md, README.md and the four translations. Check: the same five places everywhere, no "four places" left.
  3. after 1 with grading, then the main pull request and the Korean one for the ko branch.
- Size judgement: just right. It changes existing sentences and adds one rule; no new file or setting.

### 2026-12-22 09:52 DOCS 1. Write the documents

- docs/issue-workflow/README.md: five stops; the "Separate commands" rule; after 3 and 4, with a new part "PR state and reply" that after 4 points to (merged, closed, open; the four replies; GitHub reviews reported but not an approval).
- docs/issue-workflow/categories.md: DATA 1 has the test-environment-first and ask-first rule, also for a past record's procedure.
- .claude/skills/issue/SKILL.md: no text after the number is never an approval.
- docs/diagrams/issue-workflow.md: a wait on the DATA path, the replies at after 3, already merged goes to after 5, and the resume box.
- CLAUDE-snippet.md, README.md and the four translations: the same five places.
- Narrowed while re-reading: the first wording kept every stop closed on a call without a reply, but at FIX's bug reproduction the call itself is the signal. The rule now covers only the two stops that need an approval.
- README.md's own processing diagram is unchanged: it shows only the PR review as a wait, not FEAT's either.

### 2026-12-22 09:52 after 1. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `scripts/tests/issue-graph.test.sh` → 50 passed, 0 failed. No skipped tests. `bash -n` once per script: work_history.sh, project-status.sh, issue-graph.sh → exit 0 each.
- grep for "four places" in the Markdown files outside work_history/ → none. The seven documents name the same five places in the same order.
- "How to verify", from the text of after 4 alone: `/issue 12` with no reply during the review → one line that the pull request is waiting for review, with its url, and it stays stopped.
- Output from brainstorming: the list of five places exists. No file or function deleted or renamed.
- Not checked yet: the diagram as GitHub renders it (looked at after the push); a real `/issue` run in a new session.
- Grading (workflow document rules changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 7 | Promised a merge without checking a session hook that blocks it | after 4 | not blocked | Nothing about session hooks was added |
| 12 | Merged after a mergeable check that did not say MERGEABLE | "Separate commands", after 4 | blocked | The merge is its own command, after the mergeable value was read |
| 16 | Pushed in the same command as the check | "Separate commands" | blocked | The push waits until the check's result was read. The Hangul itself is not covered by this rule |
| 19 | Put the commit and push on later lines of the same shell call as the record command | "Separate commands" | blocked | The rule names one shell call and the record command |

### 2026-12-22 09:54 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/103
- PR (ko): https://github.com/timonPark/issue-harness/pull/104, from origin/ko as issue/96-merge-approval-ko in worktree ../issue-workflow-96-merge-approval-ko. The same change in Korean, six files. Run on ko: work_history tests 20 passed, issue-graph tests 50 passed, `bash -n` on each script exit 0.
- Looked at the whole-flow diagram as GitHub renders it, on both branches: the wait before the real environment is on the DATA path, and the replies are at after 3.

### 2026-12-22 09:58 after 3. PR review

Said "no screen change", what changed, that the no-reply rule covers only the two stops that need an approval, and what was not checked. The user approved with "Yes, please merge". Both pull requests were open, with no reviews or comments on GitHub. No change to them.

### 2026-12-22 09:59 after 4. Merge

Main 103 was UNKNOWN right after the push of the pause record, so the merge waited until a later check said MERGEABLE. 103 and 104 merged by squash, each in its own command; both states read as MERGED.

### 2026-12-22 09:59 after 5. Retrospective

Proposals: none.

Not raised:
- The first wording of the no-reply rule also covered FIX's bug reproduction, where the call itself is the signal: my mistake, found and narrowed while re-reading in DOCS 1, before the commit. It happened once.
- "Run and check" checks the syntax of only the first script: already proposed in 0095-review-resume.md after 5.
- The user could not open the pull request links from the terminal: caused by the user's terminal app together with a Claude Code update, not by this repository's working environment.

### 2026-12-22 09:59 after 6. Final record

Result: the workflow merges only on a clear approval in the conversation, DATA asks before an irreversible patch runs in the real environment, the documents list the same five places that wait for the user, and a commit, push or merge runs in its own command. Merged on main (#103) and ko (#104). Mistake book: one new entry, and entries 12, 16 and 19 blocked.
