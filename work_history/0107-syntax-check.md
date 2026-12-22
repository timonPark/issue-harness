# #107 Check the syntax of every script in "Run and check"

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/107 |
| Branch | issue/107-syntax-check |
| Category | CHORE |
| Started | 2026-12-22 10:08 |
| Finished | 2026-12-22 10:10 |
| PR | https://github.com/timonPark/issue-harness/pull/108 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 10:09 | after 3. Waiting for PR review (main 108, ko 109) | 2026-12-22 10:09 |

## History

### 2026-12-22 10:08 before 1-5. Issue, worktree, record

- Issue #107, label CHORE, no milestone, no blockers, no comments, no parent epic. The user asked for a review of whether it is worth doing, then to register and process it.
- Worktree ../issue-workflow-107-syntax-check on branch issue/107-syntax-check from origin/main (a6e6bc9). Original folder: the repository folder, on main.
- "Worktree setup" and "GitHub project" settings are none: both skipped.

### 2026-12-22 10:08 before 6. Brainstorming

Play back: `bash -n` with three files checks only the first, so a broken project-status.sh, which has no tests, passes "Run and check". The setting must check each script.

Read: CLAUDE.md on main and ko, scripts/tests/, 0095-review-resume.md, 0098-open-order-diagram.md. The command is written only in the two CLAUDE.md files, not in the template documents.

- What to make: one `bash -n` per script, joined with `&&`, in the setting on main and ko. Outputs: none.
- What not to make: changes to the scripts, tests for project-status.sh.
- Done criteria: the three checkboxes of the issue.
- Means of verification: the setting's command, read out of CLAUDE.md, run in throwaway copies with each script broken in turn and with none broken.
- Category: CHORE, as labelled; a settings line, no code.
- Implementation: `&&` like the rest of the line. Rejected: a `for` loop, which needs an extra exit to pass a failure on.
- Nothing only the user can decide: no stop.

### 2026-12-22 10:08 before 7-9. Category, past records, plan

- Category CHORE.
- Past records: 0095-review-resume.md (found and proposed it), 0096-merge-approval.md and 0097-worktree-setup.md (ran the check once per script by hand).
- Plan:
  1. Change the line in CLAUDE.md on main and ko. Check: the throwaway copies.
  2. after 1 with grading, then the two pull requests.
- Size judgement: just right. One line in each edition.

### 2026-12-22 10:08 CHORE 1. Set up the environment

CLAUDE.md, "Run and check": `bash -n` runs once per script, joined with `&&`. The same command on ko. The user had nothing to do, so CHORE 2 does not stop.

### 2026-12-22 10:08 after 1. Tests and checks pass

- The setting's command, read out of CLAUDE.md, on the scripts as they are → exit 0: work_history tests 37 passed, issue-graph tests 50 passed, 0 failed. No skipped tests. On ko → exit 0: 20 and 50 passed.
- In throwaway copies with one script broken (main and ko):

| Broken script | Before (main) | After (main) | After (ko) |
|---|---|---|---|
| work_history.sh | exit 1 | exit 1 | exit 1 |
| project-status.sh | exit 0 | exit 2 | exit 2 |
| issue-graph.sh | exit 1 | exit 1 | exit 1 |

- No file or function deleted or renamed. Outputs: none.
- Grading (CLAUDE.md changed): none. No mistake book entry is about what "Run and check" covers.

### 2026-12-22 10:09 after 2. Commit · push · PR

- PR (main): https://github.com/timonPark/issue-harness/pull/108
- PR (ko): https://github.com/timonPark/issue-harness/pull/109, from origin/ko as issue/107-syntax-check-ko in worktree ../issue-workflow-107-syntax-check-ko.

### 2026-12-22 10:09 after 3. PR review

Said "no screen change", what changed and what was checked. The user approved with "Yes, please merge". Both pull requests were open, with no reviews or comments on GitHub. No change to them.

### 2026-12-22 10:10 after 4. Merge

Main 108 was UNKNOWN right after the push of the pause record; merged after a later check said MERGEABLE. 108 and 109 merged by squash, each in its own command.

### 2026-12-22 10:10 after 5. Retrospective

Proposals: none.

Not raised:
- The first draft shown to the user said a broken issue-graph.sh also passes the check; trying each script showed that its tests catch it. My mistake, corrected before the issue was registered (mistake book 22).

### 2026-12-22 10:10 after 6. Final record

Result: "Run and check" checks the syntax of all three scripts on main (#108) and ko (#109); a broken project-status.sh no longer passes. Mistake book entry 22 added.
