# Issue workflow

When the user gives an issue identifier, process it in this order. The order for registering new issues is in [registration.md](registration.md). Every issue goes through **before → branch → after**. before and after apply the same way to every issue; the branch goes through one issue category only.

Diagram: [docs/diagrams/issue-workflow.md](../diagrams/issue-workflow.md)

In this document, **settings** means the "Issue workflow settings" table in `CLAUDE.md`. Every value that differs per project is read from that table.

## Rules for the whole workflow

- **Language**: issues, PRs, commit messages and records are written in English, whatever language the user writes in or asks for. Messages to the user are in English too, unless the user asks for another language: then messages are written in that language for the rest of the conversation, or until the user says otherwise. Writing in another language is not a request for it.
- **Worktree**: each issue runs in its own git worktree, so two sessions processing issues at once do not switch branches under each other. The worktree is a sibling folder of the repository, `../<repository folder name>-<number>-<English name>`, created in before 3. From before 3 to after 8, every command, edit and script runs inside that folder: run scripts by relative path from its root (`scripts/work_history.sh`, not a path into the original folder), because a script writes to the folder it is in. The folder the issue was started from is the "original folder"; it stays on its branch and is not touched.
- **Record**: when a step ends, add a history entry to the issue's `work_history` record, then go to the next step. The format is in [work_history/README.md](../../work_history/README.md). Creating and editing records (adding history, pause rows, resume times, header cells) is done with `scripts/work_history.sh`. Do not edit them with one-off code. Before every commit that includes the record or `work_history/mistakes.md`, run `scripts/work_history.sh check <record> work_history/mistakes.md` (leave out the mistake book if it does not exist yet) and fix what it reports; text written by hand does not pass through the script's own check. A count written into the record, the mistake book, a commit message or a pull request is copied from a command's output, or counted from the items themselves right before it is written, never written from memory; the same count is the same number everywhere it is written.
- **What the user says about the work**: when the user corrects you, complains, asks the same thing again or asks for a different way of working, write it into the record when it happens, as a line `User: <what they said, in English>` in the history entry of the step it happened in. If the step has not ended yet, add an entry for it now with that line and end it with "Step not finished."; if its entry is already written, add another entry for the same step. The retrospective is made from these lines, also in a later session.
- **Stops**: stop and wait for the user at these five places. Everything else continues without stopping.
  - When brainstorming finds something only the user can decide
  - `FIX`: waiting for bug reproduction (does not stop when the issue reproduces the bug with a test)
  - Before an irreversible action runs in the real environment (`FEAT`'s real check, `DATA`'s patch)
  - The completion check of `DATA` and `RESEARCH`, and of `CHORE` when the user did something themselves
  - after: PR review
- **When stopping**: write the pause time and reason in the record's pauses table, and tell the user in one line what you are waiting for. When called again, write the resume time and continue from the step where you stopped. At the two stops that need an approval (before an irreversible action, PR review), a call without a reply is not an approval: stay stopped, leave the pause row open and say again in one line what you are waiting for. At the PR review, read the PR's state first (after 4).
- **Separate commands**: a commit, a push, creating a PR and a merge each run in their own command, after you have read the result of the command before it (a check, a record command, or another of these) and fixed any problem it shows. `git add` may go with its commit. Do not put them in one command line or one shell call: a check can print a problem and still exit 0, and the commands on the next lines run even when it fails.
- **Shell**: the agent's shell may not be bash. Read an exit code with `$?` right after the command, and run a snippet that relies on bash behaviour (splitting an unquoted variable into words, array indexes, `PIPESTATUS`) with `bash -c`. Quote a file pattern meant for the command and not for the shell, for example `--include='*.md'`: unquoted, zsh stops the command with "no matches found" when the pattern matches no file, and any shell replaces the pattern with file names when it does match. A search stopped this way has searched nothing; run it again with the pattern quoted before concluding anything from it.
- **Continuing**: before starting an issue, look for earlier work and do not start over when there is any. First run `git fetch origin`, read the issue again (before 2), and remember the original folder: the folder the call came from, or the first one in `git worktree list` when the call came from inside the issue's worktree. Then go through this order and stop at the first that applies.
  1. **A worktree with the record**: look in `git worktree list` for folders named `<repository folder name>-<number>-...` with this issue's number, by folder name and not by branch (during an exploration the branch is another one, and after the merge the worktree is detached). If one has the issue's record file, go into it and continue from the step after the record's last history entry. If that entry ends with "Step not finished.", continue with that same step.
  2. **The record in `origin/<default branch>`**: look with `git ls-tree --name-only origin/<default branch> work_history/` and `git show origin/<default branch>:<record file>`, not in the original folder's files, which may be old. If its "Finished" cell is filled, say that the issue is already processed, do only what is left of after 7–9 (the issue still open, a worktree or work branch left), and stop. If not, say that the worktree is missing and stop.
  3. **A branch of the issue**: look in `git branch -a` for `issue/<number>-...` and `explore/<number>-...`, and for the record on them in the same way as in 2. If a branch has the record and the issue's worktree exists, switch to that branch in the worktree and continue as in 1. If there is a branch but no worktree, say that the worktree is missing, name the branch, and stop.
  4. **No record anywhere**: with a worktree, the work stopped before the record was created, so go into it and continue from before 4. Without one, start from before 1.

## GitHub project

If the "GitHub project" setting is `none`, skip this section and every step that calls `scripts/project-status.sh`.

Issue progress is seen in the GitHub project from the settings. There are three views, and all three are drawn from the same values. So nothing is entered per view; only the values below are kept right.

| View | What it shows | Values it reads |
|---|---|---|
| Board | Which column an issue is in now | Status |
| WBS | Sub-issues under an epic and their schedule | parent issue, sub-issue progress, Status, `Start date`, `Target date`, `Actual start`, `Actual finish` |
| Dashboard | How much is left and done, and whether it is behind plan | Status, label (category code), `Target date`, `Actual finish` |

Dates come in two pairs. **`Start date` and `Target date`** are the plan set at registration; **`Actual start` and `Actual finish`** are the results filled in during processing.

Values are entered at three moments, always with `scripts/project-status.sh`.

| When | Arguments | What changes |
|---|---|---|
| The issue is registered (registration step 9) | `<number> todo <start date> <target date>` | Added to the project as Todo. `Start date` and `Target date` are filled |
| Processing starts (before 5) | `<number> in-progress` | Status becomes In Progress, and `Actual start` is filled with today if empty |
| The issue is closed (after 7) | `<number> done` | Status becomes Done and `Actual finish` is filled with today |

Parent issue and labels are set when the issue is created, so they are not entered separately. `Start date` and `Target date` are changed after registration only when the user says so. While waiting for the user, the status stays In Progress. The reason and time of a stop are in the `work_history` pauses table.

## Milestones

If the "Milestones" setting is `none`, skip this section and do not attach milestones to issues.

Milestones show how far the whole program has come. The list is in the "Milestones" setting.

- **When to attach**: when registering, choose one milestone for the epic; sub-issues get the same milestone as the epic. If an epic spans two milestones, split the epic.
- **What not to attach**: work outside the milestone list (fixing workflow documents, proposals from retrospectives and so on) has no milestone.
- **Due dates**: milestones have no due date. Dates are on the issues' `Start date` and `Target date`.
- **Gates**: issues of a milestone listed in the "Gates" setting start only after the milestone that must close first is closed.
- **The user closes them**: after closing the last issue of a milestone, say that the milestone can now be closed and what to check (the milestone description's "when done"). Close it when the user says so: `gh api -X PATCH repos/{owner}/{repo}/milestones/<milestone number> -f state=closed`
- **Structure review**: run it together when you announce that a milestone can be closed after closing its last issue. The order is in [structure-review.md](structure-review.md).
- **Counting open issues**: `gh issue list --milestone "<milestone>" --state open`

## before (common)

| # | Step | What to do | Done when |
|---|---|---|---|
| 1 | Receive the issue identifier | Confirm the number the user gave | There is exactly one number |
| 2 | Read the issue | Read body, labels, milestone, blockers and comments at once with `gh issue view <number> --json title,body,labels,milestone,blockedBy,comments` (reading with the comments-only option hides the body of an issue without comments). If it is an epic, it is not processed; ask for a sub-issue number. Check the blockers' numbers and states (OPEN·CLOSED) in `blockedBy.nodes`; if any is OPEN, stop and say so. If the milestone is under a "Gates" setting and the earlier milestone is open, stop and say so | You know the title, body and attached issue category |
| 3 | Create the branch | Remember the current folder as the "original folder". Fetch the default branch and create `issue/<number>-<English name>` from it in a new worktree: `git fetch origin && git worktree add -b issue/<number>-<English name> ../<repository folder name>-<number>-<English name> origin/<default branch>` | The branch and the worktree exist (`git worktree list`) |
| 4 | Go into the worktree | Go into the worktree folder; every later step runs there ("Worktree" above). Then prepare it with the commands of the "Worktree setup" setting, as in "Worktree setup" below; skip this if the setting is `none` | `git branch --show-current` inside the worktree is that branch. If setup commands ran, all succeeded and `git status --short` prints nothing |
| 5 | Create the record · mark in progress | Create `work_history/<4-digit number>-<English name>.md` with `scripts/work_history.sh new <number> <English name> "<issue title>" <issue url>` (the English name is the same as in step 3's branch; the script fills the branch and start time). Mark it in progress in the project with `scripts/project-status.sh <number> in-progress`. If there is a parent epic, mark the epic the same way | The file exists and steps 1–4 are in the history. The issue is In Progress in the project |
| 6 | Brainstorming | Check, as in [brainstorming.md](brainstorming.md), whether the issue can be done as written | What to make, what not to make, done criteria and means of verification are in the record |
| 7 | Confirm the category | Choose one category code from the brainstorming result. If it differs from the issue's, change it and write why | The category code is in the record header |
| 8 | Check past records | Search `work_history/` for overlapping work with the same category code and related words | File names of overlapping records, or "none", are in the history |
| 9 | Write the plan | Write the work in order, following the confirmed category's steps. If there is overlapping work, base it on that record's procedure and results. Then judge the plan as over-engineered, under-engineered or just right, with the reason in one or two lines. If it is not just right, change the plan before going on | A plan with a way to verify each step, and its judgement with the reason, is in the record |

- The English name is the issue title in two or three English words. Only lowercase letters, digits and `-`, up to 30 characters. Example: "Sort search results" → `search-sort`. No non-ASCII letters (they show as broken characters in git and GitHub and need quotes in every command).
- Uncommitted changes in the original folder do not block step 3: the worktree starts clean from the default branch, and the original folder is left as it is. If the worktree folder already exists but is not this issue's worktree, stop and tell the user.

### Worktree setup

A new worktree has only the files git tracks: installed packages and local files git ignores (such as `.env`) are missing. The "Worktree setup" setting holds the commands that prepare it. A settings table without this item is read as `none`.

1. Run the commands inside the worktree, with `<original folder>` replaced by the path remembered in step 3.
2. If a command fails, stop and tell the user which command failed and its output.
3. Run `git status --short`. If it prints anything, stop and tell the user which files: a new file git does not ignore may hold secrets, and it or a changed file (such as a lock file) would be committed with the issue.

At these stops there is no record yet, so there is no pauses table to fill. The record is created in step 5, so a worktree with a record is already prepared: do not run the commands again when continuing in it. A worktree without a record continues from step 4 and the commands run again, so they must be safe to run twice.

## Branch

Find the section of the category code confirmed in step 7 in [categories.md](categories.md) and do only its steps.

## after (common)

| # | Step | What to do | Done when |
|---|---|---|---|
| 1 | Tests and checks pass | Run every command in the "Run and check" setting. If one fails, fix and run again. Skipped tests are not a pass: if a run reports skipped tests, write their count and reason in the record, and if any of them cover this issue's changes, run them again with what they need or list them under "Not checked". In a `REFACTOR` issue, compare the result with the one from before the refactoring as in step 2 of `REFACTOR` in [categories.md](categories.md). If this issue deleted or renamed files or functions, search for the old names in `CLAUDE.md` and the "Read first" documents (`grep -rn <old name>`) and fix them. Check one by one that every output copied in brainstorming exists. If this issue adds a decision record, run `git fetch origin` and look in the folder on the default branch (`git ls-tree --name-only origin/<default branch> <folder of the "Decision records" setting>/`) for another record with its number; if there is one, renumber this issue's as in "Two records with the same number" in [decision-records.md](decision-records.md). If the issue changed workflow documents or rules (defined in "Grading" in "Mistake book" under "Retrospective" below), grade with the mistake book as described there and keep the table in the record, and have it read cold once as in "Cold read" below | Everything passed (skipped tests written with count and reason), a `REFACTOR`'s difference from the result before is restored or has its reason in the record, no old name is left in the documents, every output exists, no added decision record shares its number with one on the default branch. A graded issue has the grading table in the record, and the cold read's table or "Not checked: cold read" |
| 2 | Commit · push · PR | Commit and push the changes and the record file. The commit message gives the changes, the evidence, and the risk if merged now. If there is no PR, create one; if there is, just push. Write the PR url in the record and commit and push that too. Each commit, each push and creating the PR runs in its own command ("Separate commands" above) | The PR url is in the history and the working tree is clean |
| 3 | PR review | Tell the user the PR url and stop. If the screen the user sees changed, say what is visible and that it can be opened with the "Review server" setting's command (only what is visible if "Review server" is `none`). If the screen did not change (including repositories without a screen), say "no screen change". If an after value is "measured by the user at PR review", also ask what to measure and in which situation. If a review or the cold read left points that are true but outside this issue's scope and were not fixed ("Review verification" in [code-review.md](code-review.md)), list them, one line each, and let the user decide which become issues; those are registered with [issue registration](registration.md) after this issue ends | The user replied |
| 4 | More work or merge | Read the PR's state, then the user's reply, and act as in "PR state and reply" below. Merge only when the reply clearly approves the merge; with no reply, stay stopped. If you received an after value the user measured, record it and add it to the PR body's "Evidence". Once approved, commit and push step 3's pause record. If this issue adds a decision record, check its number again as in step 1, because git reports no conflict for two records with the same number; if it was taken meanwhile, go back to step 1. Then wait until `gh pr view <number> --json mergeable` is `MERGEABLE` (right after a push GitHub is still computing and returns `UNKNOWN`; check again shortly). If `MERGEABLE`, merge with `gh pr merge <number> --squash`. If `CONFLICTING`, resolve it as in "Merge conflicts" below and go back to step 1. The commit, the push, each `mergeable` check and the merge run in their own commands ("Separate commands" above) | `gh pr view <number> --json state` is `MERGED` |
| 5 | Retrospective | In the worktree, move to the latest default branch without checking it out (it is checked out in the original folder): `git fetch origin && git switch --detach origin/<default branch>`. Look back at how this issue was processed, as in the "Retrospective" section below, and add proposals for the working environment to the record. Do not stop; go to step 6 | A list of proposals, or "none", is in the history |
| 6 | Final record | Write the result and finish time in the record, and commit it together with step 5's retrospective entry and any mistake book entries, after `scripts/work_history.sh check <record> work_history/mistakes.md` passes. Push it to the default branch from the worktree with `git push origin HEAD:<default branch>`; if the push is refused because the default branch moved, run `git pull --rebase origin <default branch>` and push again. If the mistake book then conflicts or has two entries with the same number, keep both entries, give the ones not yet on the default branch the next free numbers (your own new "blocked" lines too, if they name them), and add a correcting entry to the record with the old and new numbers before pushing; the record's earlier entries stay as they are. This entry, or that correction, is the last in the record | The finish time is in the header and the commit is on the remote default branch |
| 7 | Close the issue · mark done | Close with `gh issue close <number>` and mark it done in the project with `scripts/project-status.sh <number> done`. If this was the epic's last open sub-issue, close the epic and mark it done the same way. If the milestone has no more open issues, do not close it; put it in step 9's message and run the [structure review](structure-review.md) together | The issue is closed and Done in the project |
| 8 | Back to the original folder | Leave the worktree and go back to the folder remembered in step 3, which is still on its original branch. If it is on the default branch with no uncommitted changes, pull so it has the merge and the final record | You are in the original folder, on the branch it had in step 3 |
| 9 | Delete the worktree and the branch | Remove the worktree with `git worktree remove ../<repository folder name>-<number>-<English name>`, then delete the work branch both on this machine and on GitHub. Exploration branches (`explore/...`, "Exploration" under `RESEARCH` in [categories.md](categories.md)) are reference points and are not deleted. When announcing the end, include step 5's retrospective proposals, the proposal list if it was an exploration, and any milestone that can now be closed | `git worktree list` has no worktree for the issue and `git branch -a` has no work branch |

- Commit messages and PR titles are `<lowercase category code>: <one-line summary> (#<number>)`. Example: `feat: sort search results (#12)`
- The commit message body has these three parts in this order. Commits that change only the record file (PR url, pause, final record) have only a title.

  ```
  <lowercase category code>: <one-line summary> (#<number>)

  Changes:
  - <what changed and how, in words the user understands without reading code>

  Evidence:
  - <the commands actually run and their results. Example: npm test → 12 passed>
  - <anything not checked is written as "Not checked: ...">

  Risk if merged now:
  - <what this change can break, what touches the "Riskiest failure" setting, how to revert. If none, "none" and why>
  ```

- The evidence contains only results actually obtained in after 1. There are two exceptions, both in [categories.md](categories.md): a numeric goal's before and after values, which are the values measured the same way in the branch ("If there is a numeric goal, measure before changing"), and the test result from before a refactoring, which comes from the record (`REFACTOR` step 1).
- The PR body has the issue number (`Refs #<number>`) and then the same three sections as the commit message (`## Changes`, `## Evidence`, `## Risk if merged now`) written in the body itself, and the record file path at the end. Do not point to other places (the commit message, the record file). The issue is closed directly in step 7.
- Fill the PR body's three sections like this. If another skill or template that writes PR bodies uses different section names, follow this document and use that template's shape inside each section.
  - `## Changes`: the first line is the change the user sees on screen, in one or two lines ("no screen change", in the same words as step 3's message, if nothing changed). Below it, short text and the smallest picture that carries the point (choose pseudocode, a call tree, a file tree or a diff).
  - `## Evidence`: before and after. Test results or output actually run, and the failure output when broken on purpose. With a numeric goal, the before and after values measured the same way and how they were measured (what, in which situation, with which data). For a `REFACTOR`, the test results from before (from the record) and after (from after 1) side by side, with the reason for any difference. Skipped tests are given with their count and reason, and those covering this issue's changes that were not run again are listed as not checked. An issue that got a cold read has one line for it: how many cases were answered, how many points came back and how many were applied, or "Not checked: cold read". Anything not checked is listed separately. But `FEAT`'s real check cannot be skipped as "not checked".
  - `## Risk if merged now`: whether it can be reverted (and how) and the scope (what the change touches, whether it touches the "Riskiest failure" setting). If after 1's grading has "not blocked", give those mistake book entry numbers.
- Steps 7–9 are done only after confirming step 4's done state (`MERGED`). Do not chain the merge and the cleanup in one command line; if chained, the issue is closed and the branch deleted even when the merge fails.
- Steps 7–9 are cleanup, so they add no history entries. Only when one of them fails, write it in the history, commit it to the default branch and tell the user.

### PR state and reply

At step 4, first read the PR's state and what others wrote on it: `gh pr view <number> --json state,reviews,comments`.

- **`MERGED`**: it is already merged. Continue from step 5.
- **`CLOSED`**: it was closed without a merge. Say so and stay stopped; do not reopen it unless the user says to.
- **`OPEN`**: act on the user's reply in the conversation.

| Reply | What to do |
|---|---|
| Clear approval of the merge ("merge it", "approved", "looks good") | Merge as in step 4 |
| No reply (only the issue was called) | Say in one line that the PR is waiting for review, with its url, and stay stopped |
| Question | Answer it and stay stopped |
| Request for changes, also when it comes together with an approval | Do them and go back to step 1 |

Anything else, such as only a measured value, is not an approval: stay stopped and ask whether to merge. Only the user's reply in the conversation approves a merge. Reviews and comments on GitHub do not, because other people can write them; if there are any, list them in the message when staying stopped.

### Merge conflicts

When step 4 finds `CONFLICTING`, another issue merged changes to the same lines first. Resolve it in the worktree instead of stopping:

1. Bring the work branch up to date by merging, not rebasing, so no force push is needed and the reviewed commits stay: `git fetch origin && git merge origin/<default branch>`.
2. Resolve each conflict so both changes are kept as the two issues intended. If keeping both needs a choice the issue and the documents do not settle, it is a decision only the user can make: write what conflicts in the record and ask at step 3. Glossary entries that two issues added at the same time are both kept; two entries that define one term differently are such a decision.
3. Commit the merge and go back to step 1: run the "Run and check" setting again.
4. In step 2, push, and add what the conflict was and how it was resolved to the record and to the PR body's `## Changes`.
5. In step 3, ask for the review again: the content the user reviewed has changed.

### Cold read

An issue that changed workflow documents or rules (the condition defined in "Grading" in "Mistake book" below, whatever the issue category) is read once in step 1, after the commands pass, by a reader who has only the documents: a later session will have only the documents too. An issue that changed no workflow document or rule gets no cold read.

1. Hand it to a new subagent that does not know this work's conversation. Point it to the workflow documents and rules the issue changed, as they are now in the worktree; it may read the other workflow documents they point to. Changed code is not part of it. Give it the situation of each case in the issue's "How to verify", without the result the issue expects; if the issue has no such cases, use each done criterion as a case. Do not give it the record, an explanation of the change or your own conclusion. The task:

   > Read <the changed documents> in <worktree path>; you may read the other documents they point to. Only read; do not change any file. For each situation below, say from the text alone what happens, quote the sentence that tells you, and say where the text leaves you guessing.
   >
   > <the situations, numbered>

2. Compare each answer with the result the issue states. A different answer, and each place where the subagent had to guess, is a point.
3. Verify each point against the text and apply the valid ones as in "Review verification" and "Applying" of [code-review.md](code-review.md). A point that is true but outside the scope is handled as written there too. After applying, run the "Run and check" commands again. Keep a table in the record:

   | Case | Point | Verdict | Checked / reason not valid |
   |---|---|---|---|

- **Once per issue.** It is not run again after its points are applied, and not again when step 1 is entered again after a request for changes or a merge conflict.
- **It adds no stop.** If the subagent does not run, try once more. If it still does not, write "Not checked: cold read" in the record and go on. A cold read written as not checked has not run: try it again when step 1 is entered again.
- **A point only the user can settle.** If a valid point needs a decision only the user can make, enter it in the table as valid and not applied, and ask at step 3. It does not count as applied in the PR's line.

## Retrospective

after 5. Look back at the **working environment**, not the code you made. The environment is `CLAUDE.md`, the workflow documents in this folder, the code rules, the test and check commands, and the tools used. The goal is that what happened in this issue does not happen again in the next.

**The grounds** are this issue's `work_history` record (history, pauses table, review verification results) and this conversation. Use only what actually happened.

**Everything in one pass.** Start the entry with a list of what happened, one line each. Go through all five kinds and leave none out; if there is nothing of any kind, write "none".

1. Every row of the pauses table
2. Every time the user corrected, complained or asked again (the `User:` lines of the record, and this conversation)
3. Every review or cold-read point that was not applied
4. Every command that was fixed and run again
5. Every mistake found, and every gap in the documents, checks or tools that was met

A thing that is of two kinds, such as a correction that was also a mistake, gets one line. Each line ends with its outcome: the proposal's number, "Not raised" with the reason (for a planned stop such as the PR review, "planned stop"; for a review point that was wrong, "not valid"), the mistake book entry's number, "fixed in this issue", or "shown at the PR review" for a true point outside the scope that after 3 listed. A point shown at the PR review is not proposed again. A line can have two outcomes, such as a proposal and a mistake book entry.

**What is found while working is not saved for here.** A point found by a review, by the cold read or by yourself while working is fixed in the issue. A true point outside the scope is handled as in "Review verification" of [code-review.md](code-review.md).

**An issue from a retrospective raises no proposal.** When the issue's "What to make" starts with "From a retrospective", its retrospective has the list and no proposal: what it finds was fixed in the issue or is written under "Not raised" with the reason "retrospective issue". This comes before every rule below that says to propose. Mistakes still go into the mistake book. If the same thing happens again in a later issue, that issue raises it.

**What to look for** are the eight below. Propose only when you experienced the matching thing.

| Area | If this happened | Propose |
|---|---|---|
| Finding things | Finding a needed document or code took long | One line of guidance on where things are |
| Automated checks | A person or review caught a mistake a test, lint or type check could have caught | A check that catches that mistake |
| Code rules | Code review missed a mistake | Adding, removing or sharpening a rule. What a fixed pattern can catch becomes an automated check instead of a written rule |
| Workflow | The step order was hard to keep. Work stopped several times for the same reason. A step was repeated several times | A sentence that fixes that step's "What to do" or "Done when" |
| Issue | The issue text alone forced guessing. Done criteria were in a form that could not be checked | An item to add to the registration template or the draft check |
| Guidance | A guidance sentence did not change behaviour. Documents wrote the same thing separately and drifted | Sentences to delete, content to gather in one place |
| Tools | The same command was fixed and rerun several times. A command with far too much output was used | Writing the confirmed command in the documents, a lighter way |
| Information | Needed information could not be seen (server logs, external service responses and so on) | A way to see that information |

**Three filtering questions.** Before writing a proposal, ask these three for each thing that happened. If any one applies, do not propose it; write it under "Not raised".

1. **Already prevented?**: Do the current documents, rules or checks already prevent it? If so, do not propose.
2. **Caused by the environment?**: Was the cause the working environment, or my mistake? If following the documents would have avoided it, it is my mistake; do not propose.
3. **Will it recur?**: Do earlier records or open issues show it will happen again? If it happened once with no grounds to recur, do not propose. This question does not apply to a thing the user corrected or asked for in words: it is raised even if it happened once, when the first two questions let it through. For such a request, "the documents do not say it" is a cause in the environment, and it goes under the nearest of the eight areas. A request about only this issue's result is not raised.

Question 1 also reads the mistake book's "blocked" lines, and question 3 searches the mistake book for the same mistake and gives its entry number as grounds if found. For every mistake, write what the search of the mistake book found: the entry numbers, or the words searched when there was none.

**A mistake that keeps coming back.** A mistake the mistake book already has twice or more is not filed as "my mistake" again, and a written rule that did not stop it does not count as "already prevented", even with a "blocked" line. Propose a check that catches it or, when no check can catch it, moving the rule into the row of the step where the decision is made (if it is already there, changing its sentence).

### Mistake book

The mistakes the agent made are kept in `work_history/mistakes.md`, to see whether the same mistake recurs and to grade whether a rule change blocks it. The format is in "Mistake book" in [work_history/README.md](../../work_history/README.md).

- **Adding**: if something handled in the retrospective was a wrong action by the agent, add one entry at the end of the mistake book, whether it was proposed or filtered into "Not raised" (my mistakes included). If the file does not exist, create it then. Earlier entries are never changed.
- **Reading**: in questions 1 and 3 of the filtering questions above.
- **Grading**: an issue that changed workflow documents or rules judges, in after 1, each mistake book entry related to what it changed: "following the changed documents, is this mistake blocked?" as blocked or not blocked, and keeps a table in the record. If there is no related entry or no mistake book, write "none". The verdicts are only written down and do not hold up after 1. "Not blocked" entries are listed by number in the PR body's "Risk if merged now". When after 1 is entered again, change the table only where the later change alters a verdict.

  | Entry | Mistake | Changed | Verdict | Reason |
  |---|---|---|---|---|

  **Workflow documents or rules** are `CLAUDE.md` and the files it imports, the documents in `docs/issue-workflow/`, the skill files in `.claude/skills/`, and where the "Code rules" setting points. A change to only a diagram, a README outside `docs/issue-workflow/` or a record is not one. The cold read has the same condition.

- **Blocked lines**: if grading finds "blocked", after merging add one line `- <entry number> blocked: <document location> (#<issue number>)` at the end of the mistake book together with after 6's final record. The entry's "Rule that prevents it" field keeps the value it had when added.

**How to write it.** The list of what happened first, then the proposals, most serious first. If there is no proposal, write "Proposals: none". If something was filtered out by a question, or has the reason "retrospective issue", explain it briefly under "Not raised"; for the others the reason in the list is enough.

```
What happened:
- <a pause, a correction by the user, a point not applied, a command run again or a mistake, in one line>: <outcome: proposal <number> · Not raised, <reason> · mistake book entry <number> · fixed in this issue · shown at the PR review>

Proposals:
1. <area>: <the proposal in one line>
   - What happened: <what happened, and which history entry of the record>
   - Where to fix: <file path and what to change>
   - Already prevented?: <No. Why the current documents and checks do not prevent it>
   - Caused by the environment?: <Yes. Why it happens even when following the documents>
   - Will it recur?: <Yes. The record, issue or mistake book entry that shows it will happen again, or "the user asked for it in words">

Not raised:
- <what happened>: <the question it failed and why. Example: my mistake; following after 4 in the documents would have avoided it>
```

**Only propose.** The retrospective does not change documents, rules or settings. The user decides whether to accept. Accepted proposals are registered together, in one registration, as in "Retrospective proposals" of [registration.md](registration.md), and processed as new issues.
