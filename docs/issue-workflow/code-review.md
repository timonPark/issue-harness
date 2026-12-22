# Code review, review verification, applying

`FEAT`, `FIX` and `REFACTOR` go through this. The review runs once. **Settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## Code review

Each tool listed in the "Code review tools" setting reviews the whole change on the work branch (the difference from the default branch, including uncommitted changes). With two or more tools, run them at the same time without either knowing the other's result.

- **Claude Code** (default): hand it to a new subagent that does not know this work's conversation.
- **Other tools**: run them with the command in the settings. Use a read-only option if there is one; if not, check that `git status` is the same before and after.

Give every tool the same review instructions. Fill the `<...>` in the template below. Under "especially", write in one line the part of the "Riskiest failure" setting that this issue touches. When the "Glossary" or the "Decision records" setting is `none`, leave out its sentence and its point (6 or 7).

```text
Please review the changes on the work branch <branch> of this repository (<repository name>). Only read; do not change code or files. Do not run tests or checks either: two reviews running at once share test resources and break each other, and the check results are already in the "Tests and checks pass" entry of <record file>.

How to see what to review: from the root of the issue's worktree, <worktree path>, look at `git diff --merge-base origin/<default branch>` and `git status`. Do not compare with the local default branch: it may be old, and then other issues' changes show up. Read new (untracked) files directly: every file git status shows as ??.

Issue: #<number> "<title>". The issue body is at `gh issue view <number>`; the brainstorming result, plan and progress are in <record file>. Project rules are in CLAUDE.md. The glossary is <the documents of the "Glossary" setting>. The decision records are in <the folder of the "Decision records" setting>; one with a "replaced by" status is not in force.

Look for:
1. Whether the issue's done criteria are met
2. Bugs (especially: <the riskiest failure for this issue>)
3. Violations of the rules in CLAUDE.md and the code rules (<where the code rules are>)
4. Missing tests
5. Places where what this issue outputs (shape, names, behaviour) does not match how an open issue that receives it (find with `gh issue list`) uses it, so it would have to change again
6. Names in the change that differ from the glossary: a word it lists under "Avoid", used for that entry's thing, or another word for a thing it has a term for
7. Changes that go against a decision record in force

Answer format: for each finding, `file:line`, severity (high · medium · low), and the finding. In English. If there are no findings, "no findings".
```

If a tool does not run, try once more. If it still does not, stop and tell the user. Go on only after every tool in the settings has reviewed.

## Review verification

Check each finding directly in the code and judge it valid, not valid, or true but outside the scope. Merge identical findings into one.

Valid means all three:

1. It is true: the code really behaves as the finding says.
2. It is within this issue's scope.
3. It agrees with `CLAUDE.md` and the project documents.

**True but outside the scope.** A point that meets 1 and 3 but not 2 is not dropped.

- If it is small and in a file this issue already changes, fix it here and write it in the table as "outside the scope, fixed here". It counts as applied.
- Otherwise do not fix it. Write it in the table as "true, outside the scope" and list it in the PR review message of after 3, so the user sees it once and decides there whether it becomes an issue.

## Applying

Apply only findings judged valid, and the small points outside the scope that are fixed here.

Tests added while applying were never seen failing first, so check for each test that it can fail.

1. Copy the implementation file the test guards into the session's temporary folder (outside the repository).
2. Briefly change or delete the guarded line and run the test to see it fail.
3. Restore from the copy and check they are the same (`cmp`). Do not restore with `git checkout`, `git restore` or `git stash`; they also wipe uncommitted applied changes.
4. Write the failure seen (test name and failure line) in the review verification table's "Checked" column or in the applying entry.

## Record

Keep two tables in the issue record's history.

- **Code review**: the model used and the time taken, per tool.

  | Tool | Model | Time |
  |---|---|---|

- **Review verification**: the tool that raised it, `file:line`, the finding, the verdict, and what was checked or why it is not valid.

  | Tool | File:line | Finding | Verdict | Checked / reason not valid |
  |---|---|---|---|---|
