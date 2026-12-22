# #111 Set blockers only where an issue really has to wait

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/111 |
| Branch | issue/111-real-blockers |
| Category | DOCS |
| Started | 2026-12-22 11:30 |
| Finished | 2026-12-22 12:48 |
| PR | https://github.com/timonPark/issue-harness/pull/119 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 11:32 | PR review (#119) | 2026-12-22 11:40 |
| 2026-12-22 11:41 | PR review of the ko version | 2026-12-22 12:48 |

## History

### 2026-12-22 11:30 before 1-5. Issue read, worktree and record created

#111, label DOCS, parent epic #110 (read), no blockers, no milestone, no comments. No earlier work. Worktree setup, GitHub project: `none`. The plan was shown to the user before the worktree was created, and the user approved it.

### 2026-12-22 11:30 before 6. Brainstorming

- Now: cutting rule 5 in registration.md also sets a blocker between sub-issues that change the same files (added in #78), and the registration diagram names that reason. Searched the tracked files outside work_history/ for "same file" and "blocker": no other place gives it, README.md and CLAUDE-snippet.md included.
- What to make: rule 5 with the two cases, the question to the user at registration, and the pointer to "Merge conflicts"; a line in the epic template; the diagram label. The Korean version on ko in its own PR. Outputs in the issue: none.
- What not to make: changes to the merge-conflict procedure, issue-graph.sh, the order confirmation, blockers of registered issues, README changes.
- Done criteria: the eight in the issue. Means of verification: reading rule 5 against the issue's three example cases, "Run and check", the user at PR review.
- Decided on the implementation side: the question is asked at the sub-issue list confirmation (blockers are first shown there), or at step 7 if found later, so no new stop. An open question is written in the later issue's body, because whoever processes it did not see the registration. Rejected: a separate stop for the question.
- Nothing left to ask.
- Category: DOCS.

### 2026-12-22 11:30 before 7-9. Category, past records, plan

- Category: DOCS, same as the label.
- Overlap: 0078-worktree-per-issue.md (added the same-file reason and "Merge conflicts"), 0114-start-together.md (registration.md and its diagram, separate ko PR).
- Plan: 1. rule 5, epic template, diagram -> read against the done criteria and the three cases. 2. "Run and check", grading, a review by a new subagent (not required for DOCS). 3. PR, user review, merge. 4. the same on ko in its own PR, user review.
- Judgement: just right. Three places in two files, no new document, setting or stop.

### 2026-12-22 11:30 DOCS 1. Write the documents

- registration.md rule 5: the two cases, when to ask and what follows from each answer, the same file alone is not a reason, pointer to "Merge conflicts".
- registration.md epic template: a line for the part of a shared file each sub-issue handles.
- issue-registration.md diagram: the step 5 label names the two cases.
- The three cases read from rule 5: different sections of one document -> no blocker; a function another issue makes -> blocker; different defaults for one setting -> the user is asked, blocker only if left open.

### 2026-12-22 11:31 DOCS 1. Write the documents (review applied)

Review by a new subagent that did not know the conversation (Claude Code, Opus 5.6). It read the three example cases from rule 5 alone and got all three right.

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | registration.md:249 | "leave file paths out" contradicts naming the shared file in the epic | valid | exception added to that line |
| Claude Code | registration.md:33 | sub-issue bodies may miss a decision written only in the epic | not valid | "Write what cannot be decided alone" already puts what the user decided into the bodies |
| Claude Code | registration.md:61 | the list confirmation bullet does not mention the conflict question | valid | added to the bullet |
| Claude Code | registration.md:31 | blockers outside the epic are not mentioned | not valid | the rule is about sub-issues blocking each other, as the issue asks; outside blockers are unchanged |

### 2026-12-22 11:31 after 1. Tests and checks pass

- "Run and check": work_history tests 37 passed, 0 failed; issue-graph tests 50 passed, 0 failed; `bash -n` passed for the three scripts. No skipped tests.
- CLAUDE.md and CLAUDE-snippet.md together: 111 lines (limit 200), not changed.
- "same files" is no longer in the READMEs, CLAUDE files or docs/. Outputs: none in the issue.
- Grading: none. No mistake book entry is about setting blockers.

### 2026-12-22 11:32 after 2. Commit · push · PR

main: https://github.com/timonPark/issue-harness/pull/119. The ko PR follows after this one is merged.

### 2026-12-22 11:40 after 3. PR review

The user asked what the core of the issue is, got the answer, and then approved the merge. No changes requested. No screen change.

### 2026-12-22 11:41 after 4. Merge

#119 was MERGEABLE and was merged into main with squash (9ad1ee7) after the user's approval.

### 2026-12-22 11:41 after 2. Commit · push · PR (ko)

ko: https://github.com/timonPark/issue-harness/pull/120 ("Run and check" on ko: 20 and 50 tests passed, 0 failed; `bash -n` passed)

### 2026-12-22 12:48 after 3-4. PR review and merge (ko)

The user approved the ko PR. #120 was MERGEABLE and was merged into ko with squash (7c6ef17).

### 2026-12-22 12:48 after 5. Retrospective

Proposals: none.

Not raised:
- Read the issue and the epic with the comments-only option, which printed nothing: already prevented by before 2 in docs/issue-workflow/README.md; my mistake. Same as mistake book entry 24 (#112), added as entry 25.
- The entries for before 1-9 were written together: the user wanted to see the plan before anything was created, so the record did not exist while planning. Caused by that request, not by the documents.

### 2026-12-22 12:48 after 6. Final record

Result: on main (#119) and ko (#120), sub-issues block each other only when a result is needed first or when the user left a conflicting choice open; the same file alone is not a reason. The user is asked about such a conflict at registration, and the epic says who handles which part of a shared file. Not checked: a real registration with the new rule.
