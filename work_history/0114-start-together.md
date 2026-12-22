# #114 Start all issues that can start now at the same time

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/114 |
| Branch | issue/114-start-together |
| Category | DOCS |
| Started | 2026-12-22 11:22 |
| Finished | 2026-12-22 11:23 |
| PR | https://github.com/timonPark/issue-harness/pull/115 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|

## History

### 2026-12-22 11:22 before 1-5. Issue read, worktree and record created

#114, label DOCS, parent epic #110, no blockers, no milestone. No earlier work. Worktree setup, GitHub project: `none`.

### 2026-12-22 11:22 before 6. Brainstorming

- Now: no document says what to do when several issues can start; the agent picked one of three startable issues on its own.
- What to make: one rule in CLAUDE-snippet.md, the same in registration step 10 and its diagram. The Korean version on ko.
- What not to make: a hook, a command that opens sessions, README changes (the README does not describe how to start several issues).
- Done criteria: the five in the issue. Means of verification: reading the changed text, line count, "Run and check"; the user checks in a new session after the merge.
- Mismatch: a call that names one issue must still process only that one, so the rule says so.
- #112 also changes CLAUDE-snippet.md, in another line; no conflict expected.
- Nothing to ask: the user saw the rule in the conversation and asked for it to be done and merged first.

### 2026-12-22 11:22 before 7-9. Category, past records, plan

- Category: DOCS, same as the label.
- Overlap: 0078-worktree-per-issue.md (worktree bullet in the snippet), 0091-issue-graph.md and 0098-open-order-diagram.md (registration step 10, its diagram, the ko PR).
- Plan: 1. snippet bullet, step 10 and diagram label on main -> read them against the done criteria. 2. "Run and check", line count, grading. 3. PR, merge. 4. the same on ko in its own PR.
- Judgement: just right. One rule in the place every session reads, and the one step that hands over the issues; nothing the issue does not ask for.

### 2026-12-22 11:22 DOCS 1. Write the documents

- CLAUDE-snippet.md: new bullet after the worktree bullet, with the rule, the case without a way to open sessions, one at a time only on request, and a named issue.
- registration.md step 10: two or more startable issues start at the same time, each in its own session, with the command for each.
- issue-registration.md diagram: the notify box says "at the same time".

### 2026-12-22 11:22 after 1. Tests and checks pass

- "Run and check" (its commands run side by side): work_history tests 37 passed, 0 failed; issue-graph tests 50 passed, 0 failed; `bash -n` passed for the three scripts. No skipped tests.
- CLAUDE.md and CLAUDE-snippet.md together: 111 lines (limit 200).
- Nothing deleted or renamed. Outputs: none in the issue.
- Grading: none. No mistake book entry is about how to start several issues.

### 2026-12-22 11:23 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/115
- ko: https://github.com/timonPark/issue-harness/pull/116 ("Run and check" on ko: 20 and 50 tests passed, 0 failed; `bash -n` passed; 106 lines)

### 2026-12-22 11:23 after 3. PR review

No stop: the user saw the rule in the conversation before the work and asked for it to be done and merged, then checked in a new session. No screen change.

### 2026-12-22 11:23 after 4. Merge

Both pull requests were MERGEABLE, then merged with squash: #115 (main), #116 (ko).

### 2026-12-22 11:23 after 5. Retrospective

Proposals: none.

Not raised:
- Picked one issue although three could start: already prevented by this issue's rule. Added as mistake book entry 23.

### 2026-12-22 11:23 after 6. Final record

Result: CLAUDE-snippet.md and registration step 10 say that all issues that can start now start at the same time, each in its own session, on main and ko. Not checked: the behaviour in a new session; the user checks it.
