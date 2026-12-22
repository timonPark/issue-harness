# Steps per issue category

Do only the section of the category code confirmed in before 7. When the section ends, go to [after](README.md#after-common).

"Tests and checks pass" means every command in the "Run and check" setting of the "Issue workflow settings" table in `CLAUDE.md` passes. Code review, review verification and applying follow [code-review.md](code-review.md). Steps that write code follow the "Code rules" setting.

**If there is a numeric goal, measure before changing.** If the done criteria of a `FEAT`, `FIX` or `REFACTOR` issue have a numeric goal (changing a time, size, count and so on to some value), do the following before the section's first step. Without a numeric goal, skip it.

1. Make it measurable the way brainstorming wrote down (what, in which situation, with which data). If that situation differs from the user's situation in the issue, it is as if nothing was measured (for example the user said "slow when reopening" and you measure "first launch").
2. Measure the before value and write it in the record with the command or method used.
3. When the section's steps are done, measure again the same way and write the after value in the record. These two values go into the PR's "Evidence".

If you cannot build the measurement yourself (a device or data only the user has), ask for the before value with brainstorming's step 4 question, and ask for the after value at after 3 (PR review). Until then, the PR's after value reads "measured by the user at PR review".

## FEAT (Feature)

1. **TDD**: repeat for each behaviour in the plan:
   1. Write a test that checks the behaviour and see it fail. Screen behaviour is checked with screen tests that find elements by what the user sees (text, role).
   2. Write the smallest implementation that makes the test pass.
   3. Refactor while the test passes.
2. **Tests and checks pass**
3. **Real check**: for a feature with external dependencies replaced by fakes in tests (AI, external services, external commands), run it end to end with the real dependencies as in the issue's "How to verify", and check that the result is right.
   - It cannot be replaced by what was seen with fakes, and cannot be skipped as "not checked".
   - If the real check touches the "Irreversible actions" setting, follow that cell's rule: check in a test environment first, and ask the user before running in the real environment.
   - Clean up the accounts and data used for the real check when done. Do not use the user's accounts and data.
   - A feature without external dependencies skips this step and writes "no external dependency" in the record.
4. **Code review**
5. **Verify the review**
6. **Apply**

When checking a screen in a browser, start it with the "Review server" setting's command and stop it with the same command when done. Do not find and kill processes by name or port.

## FIX (Bug fix)

1. **Wait for bug reproduction**: tell the user what reproduction needs (inputs, the state at the time, the screen or records) and stop. The user calls again after reproducing the bug. If the issue's check method reproduces the bug with a test (a bug that cannot be produced on screen), do not stop: write that test first, confirm it fails before the fix, and write its output in the record.
2. **Fix the code**: find the cause from the reproduction and fix it. Fix or add the test case that missed the bug.
3. **Tests and checks pass**
4. **Code review**
5. **Verify the review**
6. **Apply**

## REFACTOR (Refactoring and improvement)

1. **Refactor**: record the result from before, then change as planned.
   - Before changing any code, run the commands in the "Run and check" setting and write the result in the record: how many tests passed, failed and were skipped, as the commands report them. If they report no numbers, write which commands passed.
   - If a test or check already fails, do not start: the result after the change could not be judged. Write what fails in the record, fill the pauses table, tell the user and stop. The failure is fixed outside this issue, for example in a `FIX` issue. When the issue is called again, bring the fix in with `git fetch origin && git merge origin/<default branch>` and run the commands again. Only when everything passes, write that result as the one from before, fill the resume time and continue. Otherwise leave the pause row open and stay stopped, whatever the user replies.
2. **Tests and checks pass**: run the same commands and write the result in the record next to the one from before. If fewer tests passed or more were skipped (without numbers: if a command that passed before is missing or no longer passes), find out why. Restore a test that was lost by mistake; for an intended difference, write the reason. after 1 compares again in the same way, so changes made after this step are covered too.
3. **Code review**
4. **Verify the review**
5. **Apply**

## DATA (Data patch)

1. **Run the data patch**: depends on before 8's result.
   - If there is a record of the same kind of patch: follow the procedure in that record.
   - If it is the first time: do it together, following the user's instructions one at a time. Write the commands run, what changed and how many, and how it was checked, in order, so it can be followed next time.
   - If the patch touches the "Irreversible actions" setting, run it in a test environment first, show the user the result, and ask before running it in the real environment. This also applies when following a past record's procedure. If there is no test environment, say so when asking.
2. **Completion check**: report the result and stop. Go to after once the user says the data patch is complete.

## DOCS (Documentation)

1. **Write the documents**: write or change the documents as planned.

## CHORE (Environment and settings)

1. **Set up the environment**: do the needed setup. If the user has to do something themselves (issue keys for an external service, grant permissions, set up their own machine and so on), tell them what to do where and do it together.
2. **Completion check**: only when the user did something themselves in step 1, report the result and stop. Go to after once the user says the setup is complete. If the user had nothing to do, record the result and go to after without stopping (the result is seen at after's PR review).

## RESEARCH (Research)

1. **Research**: do the needed research with the user. Before asking for a check, see whether you can do it yourself: if the documents answer it or an available tool can check it, do it yourself. What the user does is what only the user can do (a real action with their own account or keys and so on). Write confirmed facts in the record with sources, and fix the relevant documents (the "Unconfirmed facts" setting and so on).
2. **Completion check**: first give your judgement: whether the research is done, what is left and why it cannot be done now (for example "not in the documents and no real environment to check"). If it was an exploration, also show the proposal list from "Exploration" below. Then stop. Go to after once the user says the research is complete.

### Exploration

Research that proves "how far it can go" with a large, bold attempt that will not be merged, and then uses the result as a reference point to rebuild only the core in small pieces. Step 1's research is done like this:

- **When**: only when the issue body says it is an exploration (the user agreed at registration). Brainstorming's "Scope" splitting does not apply to exploration issues.
- **Only where it can be undone**: if the exploration touches the "Irreversible actions" setting, do not do it; ask in brainstorming step 4.
- **There must be a goal**: it goes to the end only with a measurable goal (what, up to where). If the body has none, ask in brainstorming step 4. As in "If there is a numeric goal, measure before changing" at the top, record the way to measure and the before value first.
- **Exploration code is not merged**: from the same latest default branch as the work branch, create `explore/<number>-<English name>` inside the issue's worktree (`git switch -c explore/<number>-<English name> origin/<default branch>`), change things there, commit and push (the English name is the same as the work branch's). This branch gets no PR and is not deleted at after 9. Tests and checks do not have to pass.
- **Only the summary is merged**: back on the work branch (`git switch issue/<number>-<English name>` in the same worktree), write the result in the record: the before and after values measured the same way, the list of changes that had a large effect (effect and size of each), and the exploration branch name. This record becomes the PR and is merged as in after.
- **Proposal list**: at the completion check, show one line per change proposing "rebuild this change that had a large effect as a small issue", and include it again in after 9's message. Registration is not run inside this issue. What the user accepts is created separately with [issue registration](registration.md).
- **The reference point is for reference only**: when registering the extracted work, write the exploration branch name in the epic's "Notes". Whoever processes that issue only reads the branch for reference; they do not branch from it or cherry-pick from it. Extracted issues start from the latest default branch like any other issue.
