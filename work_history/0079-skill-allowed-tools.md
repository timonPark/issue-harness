# #79 allowed-tools in the workflow skills (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/79 |
| Branch | issue/79-skill-allowed-tools |
| Category | CHORE |
| Started | 2026-12-20 17:56 |
| Finished | 2026-12-20 18:06 |
| PR | https://github.com/timonPark/issue-harness/pull/85 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-20 18:03 | after 3. Waiting for PR review (main #85, ko #86) | 2026-12-20 18:05 |

## History

### 2026-12-20 17:56 before 1. Receive the issue identifier

Issue #79, given in the session brief for sub-issue 79 of epic #75.

### 2026-12-20 17:56 before 2. Read the issue

Read with `gh issue view 79 --json title,body,labels,milestone,blockedBy,comments`: label CHORE, no milestone, no blockers, no comments. Not an epic (parent #75).

### 2026-12-20 17:56 before 3. Create the branch

Original folder: /Users/2309-n0018/Project/issue-workflow (main). Created worktree ../issue-workflow-79-skill-allowed-tools on issue/79-skill-allowed-tools from origin/main (c296fd8).

### 2026-12-20 17:56 before 4. Go into the worktree

`git branch --show-current` in the worktree → issue/79-skill-allowed-tools.

### 2026-12-20 17:56 before 5. Create the record · mark in progress

Created this record with `scripts/work_history.sh new`. GitHub project setting is `none`, so no status change.

### 2026-12-20 17:57 before 6. Brainstorming

Play back: the workflow says commits, pushes, PRs, merges, closing and branch deletion run without asking, but `/issue` and `/issue-new` grant nothing, so a repository without its own permission rules prompts on each. Add `allowed-tools` to the two skills with only the commands the workflow documents run.

Checked with the official docs (code.claude.com/docs/en/skills.md, permissions.md) through a claude-code-guide subagent:
- Syntax: space-separated string, as in the docs' own example (`Bash(git commit *)`); a trailing ` *` also matches the bare command; works with `disable-model-invocation: true`.
- Compound commands (`a && b`) need every part to match.
- `./scripts/...` is not normalised to `scripts/...`; the documents always write `scripts/...`, so only that form is listed.
- The grant clears when the user sends a message after the invoking turn. So after the PR-review stop, merge and cleanup prompt again unless the user resumes with `/issue <number>` (the skill already resumes from the record). The README line says this.

Mismatches: `git checkout`, `git restore`, `git stash` appear in docs only as "do not use" (code-review.md:51), so they are not listed. A permission rule cannot exclude flags, so `Bash(git push *)` also matches `git push --force`, and `git branch *` matches `-D` (the user agreed to `-D`, after 9). Narrowed where the documents use a fixed form (`git switch -c`, `--detach`, `issue/`), but push stays `git push *` because after 2, 6 and 9 push in three forms (new branch, `HEAD:<default>`, `--delete`).

Nothing left for the user (they confirmed the plan and `git branch -D`).

Choice: one `allowed-tools` line per skill, subcommand-level patterns. Rejected: `Bash(git *)` / `Bash(gh *)` (allows `git reset --hard`, `gh repo delete`), and shipping settings.json (out of scope, epic decision).

What to make: allowed-tools in `.claude/skills/issue/SKILL.md` and `.claude/skills/issue-new/SKILL.md`; one line in the README install section and in README.ko/zh/ja/la; the same on `ko`. Outputs: none.
What not to make: `/structure` (no write commands), settings.json, hooks, rules for the "Run and check" commands.
Done criteria: the two frontmatters list only workflow commands; no `Bash(git *)`/`Bash(gh *)`/`rm`/`reset` pattern; all five READMEs have the line; same on ko; "Run and check" passes on both.
Means of verification: read the frontmatter and grep for broad patterns; grep the READMEs; run "Run and check" on both branches. Not checkable here: running `/issue` in a fresh repository without permission rules (needs a new session); left for the user's PR review.
Category: CHORE (environment and settings), as labelled.

### 2026-12-20 17:57 before 7. Confirm the category

CHORE, same as the label.

### 2026-12-20 17:57 before 8. Check past records

Searched work_history for allowed-tools, permission, SKILL: none overlap. 0072 and 0078 give the main-then-ko procedure (ko PR branch `issue/<n>-<name>-ko` from origin/ko).

### 2026-12-20 17:57 before 9. Write the plan

1. Add allowed-tools to the two skills. Verify: read the frontmatter, `grep -n "Bash(git \*)\|Bash(gh \*)\|rm\|reset" .claude/skills/*/SKILL.md` finds nothing.
2. Add one line to the install section of README.md and the four translations. Verify: grep each for "allowed-tools".
3. Code review subagent, then "Run and check", commit, push, PR on main.
4. Same on ko in a separate PR from origin/ko. Verify: same greps and "Run and check" there.

### 2026-12-20 17:58 CHORE 1. Set up the environment

Added one `allowed-tools` line to `.claude/skills/issue/SKILL.md` (git fetch, worktree add/list/remove, switch -c/--detach/issue/*, branch, status, diff, log, add, commit, push, pull, merge; gh issue view/list/close, pr create/view/merge, repo view; scripts/work_history.sh, scripts/project-status.sh) and to `.claude/skills/issue-new/SKILL.md` (gh issue view/list/create/edit, gh repo view, scripts/project-status.sh). `/structure` unchanged.
Added one paragraph after the copy commands in install step 1 of README.md, README.ko.md, README.zh.md, README.ja.md, README.la.md: what the skills allow, that "Run and check" commands are left to the repository's own settings, and that the grant ends at the next message (continue `/issue` with `/issue <number>`; `/issue-new` asks again when publishing after confirmation).
The user did nothing themselves, so no completion-check stop.

### 2026-12-20 18:02 CHORE 1. Set up the environment

Code review (one Claude Code subagent, CHORE does not require it; done because this changes permissions). Findings verified against the documents:
- Valid, applied: broad `git push *`, `git branch *`, `git worktree remove *`, `gh pr merge *` allowed force push, deleting the default branch, `--admin` and so on. Narrowed to the forms the documents use: `git push -u origin issue/*|explore/*`, `git push origin issue/*|explore/*|HEAD:*|--delete issue/*`, `git branch --show-current|-a|-D issue/*`, `git worktree remove ../*`, `gh pr merge * --squash` (and with `-R` after it, mistake book 7).
- Valid, applied: `gh pr edit` (after 4 and merge conflicts edit the PR body) and `gh issue edit` (before 7 changes the label) were missing from `/issue`; `gh label list`/`create` (registration Publish 2) from `/issue-new`.
- Valid, asked the user: after a stop the grant is gone, and a plain `/issue <number>` would drop the user's feedback; `/issue-new` publishes in a later turn, so its write commands never had the grant. User chose: `/issue <number> <reply>` carries the reply, and `/issue-new publish` publishes the confirmed drafts. Both skills say so and ask for that form at their stops; the README paragraph says the same in all five languages.
- Accepted, not fixable with allow rules: trailing flags still match `*` (for example `git push origin HEAD:main --force`, `git worktree remove ../x --force`, `git commit --amend`). Listed in the PR risk.
- Not checked: Edit/Write and `cd` into the sibling worktree may still ask (outside the session's working directories); a real run in a repository without permission rules needs a new session.
- No test added: a frontmatter test would only repeat the list; the grep in the plan is the check.

### 2026-12-20 18:02 after 1. Tests and checks pass

Run now on main: `scripts/tests/work_history.test.sh` → 21 passed, 0 failed, no skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → pass.
Grep for broad or destructive patterns (`Bash(git *)`, `Bash(gh *)`, `rm`, `reset`, `restore`, `stash`, `checkout`, `git push *`, `git branch *`) in the skills → none. `allowed-tools` appears once in each of the five READMEs; `/structure` has none. No files renamed or deleted. Outputs: none listed.

Mistake book grading (skills changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 1 | Flow changed without diagrams and summaries | The reply form at stops (`/issue <n> <reply>`, `/issue-new publish`) | not blocked | Nothing here checks it; the stops and step order did not change, so diagrams and summaries were left as they are |
| 7 | Promised a merge without checking session hooks | `gh pr merge * --squash -R *` allowed | not blocked | Allowing the command does not check hooks |

### 2026-12-20 18:03 after 2. Commit · push · PR

PR (main): https://github.com/timonPark/issue-harness/pull/85 (body starts with "Refs #79").

### 2026-12-20 18:03 after 2. Commit · push · PR

PR (ko): https://github.com/timonPark/issue-harness/pull/86, from origin/ko as issue/79-skill-allowed-tools-ko. The same allowed-tools lines; the skill bodies and the README paragraph in Korean ("실행과 검사" setting name).
Run now on ko: `scripts/tests/work_history.test.sh` → 20 passed, 0 failed, no skipped; `bash -n ...` → pass; broad-pattern grep → none.

### 2026-12-20 18:05 after 3. PR review

PRs: main https://github.com/timonPark/issue-harness/pull/85, ko https://github.com/timonPark/issue-harness/pull/86. Said "no screen change", listed what was not checked and the flag risk. Checked session hooks before asking (mistake book 7): only the user-level orca status hooks, none blocks a merge. The user approved merging both.

### 2026-12-20 18:06 after 4. More work or merge

No more feedback. PR #85 showed UNKNOWN right after the review-record push; polled until MERGEABLE (mistake book 12), #86 was MERGEABLE. Merged both with `gh pr merge <n> --squash -R timonPark/issue-harness`; both MERGED.

### 2026-12-20 18:06 after 5. Retrospective

Proposals: none.

Not raised:
- The first allowed-tools list was built from the commands written in backticks in the documents, so it missed actions the documents describe in words (editing the PR body in after 4, changing the label in before 7, creating labels at publish) and used broad `git push *` / `git branch *`; the code review caught all of them: my mistake, the issue asked for "the commands the workflow itself runs", which includes those steps. Once.
- Whether the skill grant really skips prompts could not be tried in this session (it runs on the old skills): environment gap, but a permission change like this is rare; no grounds that it recurs.

Mistake book: added entry 15.

### 2026-12-20 18:06 after 6. Final record

Result: `/issue` and `/issue-new` pre-approve only the workflow's own git, gh and scripts/ commands in narrow forms; `/issue <number> <reply>` and `/issue-new publish` carry the reply at a stop so the grant applies again; all READMEs explain it and that "Run and check" commands are left to the repository's settings. Applied on main (#85) and ko (#86).

### 2026-12-20 18:06 after 6. Final record (correction)

Correction to after 2 (ko PR entry): it quotes the Korean name of the "Run and check" setting, so this record contains Hangul and breaks the English-only rule. Earlier lines are never changed, so it stays. The entry was written with the worktree's copy of work_history.sh, branched before #76 added the Hangul refusal, so the script did not refuse it. The final-record commit ran a Hangul grep in the same command line as the commit and push, so its hit was printed but did not stop the push.

Not raised (added):
- Hangul written into the record while naming a Korean setting: my mistake; CLAUDE-snippet.md "Language" already says records are in English, and #76's refusal now blocks it in any worktree branched after #76. No proposal.

Mistake book: added entry 16 (recurrence of 2, 5, 8 and 13).
