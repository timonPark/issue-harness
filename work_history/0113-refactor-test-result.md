# #113 Record the test result before and after a refactoring

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/113 |
| Branch | issue/113-refactor-test-result |
| Category | DOCS |
| Started | 2026-12-22 11:41 |
| Finished | 2026-12-22 14:05 |
| PR | https://github.com/timonPark/issue-harness/pull/121 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-22 11:41 | before 6: the README question is asked again, because the first recommendation rested on a wrong precedent | 2026-12-22 12:49 |
| 2026-12-22 12:51 | after 3: waiting for the PR review of #121 and #122 | 2026-12-22 14:04 |

## History

### 2026-12-22 11:41 before 1-5. Issue read, worktree and record created

#113, label DOCS, parent epic #110 (read), no blockers, no milestone, no comments, no earlier work. Worktree branched from origin/main at 8819570, which has #111, #112 and #114 merged. Worktree setup, GitHub project: `none`.

### 2026-12-22 12:49 before 6. Brainstorming

- Now: categories.md REFACTOR step 1 only says to confirm the tests pass; nothing is recorded or compared. The evidence rule of after 2 has no place for a result from before the change.
- What to make: REFACTOR steps 1 and 2 (record before, stop when something already fails, compare after), after 1 (the same comparison again), after 2 (evidence rule and PR Evidence), the processing diagram, the summary in the five root READMEs. The Korean version on ko in its own PR. Outputs in the issue: none.
- What not to make: FEAT and FIX changes, the measuring of numeric goals, a script that compares, a sixth waiting point in the lists.
- Question to the user: whether the root READMEs change too. I first recommended leaving them, with #35 as the precedent, and the user agreed. Mistake book entry 1 records that judgement of #35 as a mistake, fixed in #43. I told the user the reason was wrong and asked again; the answer: all five READMEs.
- CLAUDE-snippet.md stays: it only lists the category codes and does not describe their steps.
- The new stop is of the kind "stop and say so" (like an open blocker): a reply cannot end it, only passing commands.
- Done criteria: the eight in the issue, and the README summaries in all five languages show the rule. Means of verification: reading the changed text for each criterion and the 120 to 118 example, "Run and check".

### 2026-12-22 12:49 before 7-9. Category, past records, plan

- Category: DOCS, same as the label.
- Overlap: 0035-measure-first.md (before and after values, evidence exception), 0043-diagram-sync.md (README summary and dotted lines in the diagram), 0065-skipped-not-pass.md (skipped tests), 0061-port-rules.md (rule in main, five READMEs and ko).
- Plan: 1. categories.md REFACTOR -> read against criteria 1 to 3. 2. workflow README after 1 and after 2 -> criteria 4 and 5. 3. diagram -> criterion 6. 4. five READMEs -> grep each. 5. "Run and check", grading, PR to main. 6. ko in its own PR -> criterion 7.
- Judgement: just right. The rule lives once in categories.md; the other places point to it or summarise it.

### 2026-12-22 12:50 DOCS 1. Write the documents

- categories.md REFACTOR step 1: record the result before changing code, what to write without numbers, the stop when something already fails and that only passing commands end it. Step 2: same commands, compare, restore or explain.
- docs/issue-workflow/README.md: after 1 compares again (what to do and done when), the evidence rule of after 2 has a second exception, the PR Evidence shows both results.
- Processing diagram: the REFACTOR box, a dotted line to "Stop and say so", the comparison in after 1.
- Five root READMEs: one sentence in "It runs things for real" and the REFACTOR box.
- Read against "How to verify": 120 before and 118 after means fewer passed, so step 2 asks for the reason and the two tests are restored or the reason is written; the PR Evidence shows both numbers.

### 2026-12-22 12:50 after 1. Tests and checks pass

- "Run and check" run as one command: exit 0. work_history tests 37 passed, 0 failed; issue-graph tests 50 passed, 0 failed; `bash -n` passed for the three scripts. No skipped tests reported.
- CLAUDE.md and CLAUDE-snippet.md together: 112 lines (limit 200); neither changed here.
- Nothing deleted or renamed. Outputs: none in the issue.
- The REFACTOR box text is in all five root READMEs (grep: 1 each).
- Not checked: Mermaid rendering (mmdc is not installed here); to be seen on the PR page.
- Grading: none. No entry of the mistake book (1 to 25) is about comparing test results around a refactoring.

### 2026-12-22 12:51 after 2. Commit · push · PR

- main: https://github.com/timonPark/issue-harness/pull/121
- ko: https://github.com/timonPark/issue-harness/pull/122 ("Run and check" on ko: 20 and 50 tests passed, 0 failed; `bash -n` passed)

### 2026-12-22 12:51 after 1. Tests and checks pass (addition)

Ran the Mermaid parser (npm package, in a temporary folder outside the repository) over the processing diagram and READMEs of both branches after opening the pull requests: every diagram parses. Not checked: how they look when drawn.

### 2026-12-22 14:04 after 3. PR review

The user approved merging both pull requests ("yes, please merge"). No screen change.

### 2026-12-22 14:05 after 4. Merge

Both pull requests were OPEN without reviews or comments, and MERGEABLE. Merged with squash: #121 (main), #122 (ko); `gh pr view` says MERGED for both.

### 2026-12-22 14:05 after 5. Retrospective

1. Guidance: put the command that reads an issue into the snippet, which every session has loaded from the start
   - What happened: `gh issue view <number> --comments` was run for #113 and #110 and printed nothing, so both were read again with `--json` (before 2; mistake book entry 27)
   - Where to fix: CLAUDE-snippet.md "Issue processing", the first paragraph: read the issue with `gh issue view <number> --json title,body,labels,milestone,blockedBy,comments`
   - Already prevented?: No. before 2 has the command, but the agent reads that document in the same turn as the issue, so the sentence comes too late
   - Caused by the environment?: Yes. The command is only in a document that is opened after the work has begun
   - Will it recur?: Yes. Three sessions in one day: entries 24 (#112), 25 (#111) and 27 (#113)

Not raised:
- Gave #35 as a precedent for leaving the READMEs alone: already prevented by the code rule on diagrams and summaries; my mistake. Added as mistake book entry 26.

### 2026-12-22 14:05 after 6. Final record

Result: on main (#121) and ko (#122), a refactoring records its test result before and after, does not start when something already fails, and explains any difference; the pull request shows both results. Mistake book entries 26 and 27 added. Not checked: a real refactoring with the new rule, and how the diagrams look when drawn.
