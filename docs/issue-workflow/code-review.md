# Independent review, verification, applying

Part of after 1, for every issue that changed something other than its record. Someone who did not make the change reads it when it is finished, and what changes later is checked again. **Settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## Review

After the "Run and check" commands pass, commit the work and the record, without pushing. The review reads this commit; later changes are compared with it.

Each tool listed in the "Code review tools" setting reviews the whole change. When the issue has changes on more than one branch, the same review reads all of them, each compared with the remote branch its pull request goes into. An `explore/` branch is not reviewed. With two or more tools, run them at the same time without either knowing the other's result.

- **Claude Code** (default): hand it to a new subagent that does not know this work's conversation.
- **Other tools**: run them with the command in the settings. Use a read-only option if there is one; if not, check that `git status` is the same before and after.

Give every tool the same instructions. Fill the `<...>` in the template below. Under "especially", write in one line the part of the "Riskiest failure" setting that this issue touches. Leave out:

- Part 1, unless the issue changed **workflow documents or rules**: `CLAUDE.md` and the files it imports, the documents in `docs/issue-workflow/`, the skill files in `.claude/skills/`, and where the "Code rules" setting points. The situations are those of the issue's "How to verify", without the result the issue expects; if it has none, use the done criteria.
- The sentence and the point (8 or 9) of the "Glossary" or the "Decision records" setting that is `none`.

```text
Please review the finished change of this repository (<repository name>). Do not change code or files. Do not run the tests or checks: reviews running at once share test resources and break each other. (With only one review tool, write instead: You may run the "Run and check" commands of CLAUDE.md to check the results in the record.)

Part 1. Before you open the issue or the record, read <the changed documents> in <worktree path>; you may read the documents they point to. For each situation below, say from the text alone what happens, quote the sentence that tells you, and say where the text leaves you guessing.
<the situations, numbered>

Part 2. Now review the whole change. From the root of <worktree path>, look at `git diff --merge-base origin/<branch the pull request goes into>` (one line per branch if there are several). Do not compare with a local branch: it may be old. The issue is at `gh issue view <number>`; the brainstorming result, plan and progress are in <record file>. Project rules are in CLAUDE.md. The glossary is <the documents of the "Glossary" setting>. The decision records are in <the folder of the "Decision records" setting>; one with a "replaced by" status is not in force.

Look for:
1. Whether each done criterion is really met
2. Bugs (especially: <the riskiest failure for this issue>)
3. Situations the change reaches and does not handle, also ones the issue does not name
4. The same problem left in another place. Leave out what the record says the user declined
5. Numbers and claims in the record that are not true
6. Violations of the rules in CLAUDE.md and the code rules (<where the code rules are>), and missing tests
7. Places where what this issue outputs (shape, names, behaviour) does not match how an open issue that receives it (find with `gh issue list`) uses it
8. Names that differ from the glossary: a word it lists under "Avoid", used for that entry's thing, or another word for a thing it has a term for
9. Changes that go against a decision record in force

Answer format: first the answers of part 1, then for each finding, `file:line`, severity (high · medium · low), and the finding. In English. If there are no findings, "no findings". At the end, which model you are.
```

If a tool does not run, try once more. If it still does not, stop and tell the user. Go on only after every tool in the settings has reviewed.

## Review verification

Check each finding directly in the code or the text and judge it valid, not valid, or true but outside the scope. An answer of part 1 that differs from the result the issue states, and each place where the reader had to guess, is a finding too. Merge identical findings into one.

Valid means all three:

1. It is true: the code or the text really is as the finding says.
2. It is within this issue's scope.
3. It agrees with `CLAUDE.md` and the project documents.

**True but outside the scope.** A point that meets 1 and 3 but not 2 is not dropped.

- If it is small and in a file this issue already changes, fix it here and write it in the table as "outside the scope, fixed here". It counts as applied.
- If the user declined it in brainstorming, write only that in the table.
- Otherwise do not fix it. Write it in the table as "true, outside the scope" and list it in the PR review message of after 3, so the user sees it once and decides there whether it becomes an issue.

**A decision only the user can make.** Write the finding in the table as valid and not applied, and ask at after 3.

## Applying

Apply only findings judged valid, and the small points outside the scope that are fixed here. Then do again what an applied point can have changed: the "Run and check" commands and the other checks of after 1 (the `REFACTOR` comparison, old names, skipped tests), the after value of a numeric goal, `FEAT`'s real check. An irreversible action is never repeated because of a finding. Say that at after 3, and also when an applied point changes what the user confirmed at a completion check.

Tests added while applying were never seen failing first, so check for each test that it can fail.

1. Copy the implementation file the test guards into the session's temporary folder (outside the repository).
2. Briefly change or delete the guarded line and run the test to see it fail.
3. Restore from the copy and check they are the same (`cmp`). Do not restore with `git checkout`, `git restore` or `git stash`; they also wipe uncommitted applied changes.
4. Write the failure seen (test name and failure line) in the review verification table's "Checked" column or in the applying entry.

## Check of later changes

Write the record of the review, verification and applying, and commit. If anything but the record changed after the reviewed commit, or the record has new results or numbers, hand the difference to one new subagent:

> Please check a change made after a review. Do not change files; you may run the "Run and check" commands of CLAUDE.md. In <worktree path>, read `git diff <reviewed commit>` (one line per branch) and the review entries of <record file>. Say with `file:line`: which applied finding is not really fixed, what the change broke, which added test was not seen failing, and which number or claim is not true. If nothing, "no findings".

Verify what it returns as above and fix what is valid. If that changed anything, commit and check once more, from the last checked commit. What this second check finds is listed at after 3 instead of fixed, so the pull request has no change that only its author saw.

**When after 1 is entered again**, after a request for changes or a merge conflict, the whole review is not run again. Commit, and run this check, again at most twice, on what changed since the last checked commit. After a merge conflict that is the resolution and the commits after it, not everything that came in: `git show --remerge-diff <merge commit>` (git 2.35 or later; plain `git show` hides a conflict solved by dropping one side).

## Record

- **Review**, and each check of later changes: the model used and the time taken, per tool.

- **Review verification**: the tool that raised it, `file:line` or the situation, the finding, the verdict, and what was checked or why it is not valid.

  | Tool | Place | Finding | Verdict | Checked / reason not valid |
  |---|---|---|---|---|
