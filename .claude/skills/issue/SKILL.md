---
name: issue
description: Process one GitHub issue with the issue workflow (before → branch → after). Usage /issue <issue number>
disable-model-invocation: true
allowed-tools: Bash(git fetch *) Bash(git worktree add *) Bash(git worktree list *) Bash(git worktree remove ../*) Bash(git switch -c *) Bash(git switch --detach *) Bash(git switch issue/*) Bash(git switch explore/*) Bash(git branch --show-current) Bash(git branch -a) Bash(git branch -D issue/*) Bash(git status *) Bash(git diff *) Bash(git log *) Bash(git ls-tree *) Bash(git show *) Bash(git add *) Bash(git commit *) Bash(git push -u origin issue/*) Bash(git push -u origin explore/*) Bash(git push origin issue/*) Bash(git push origin explore/*) Bash(git push origin HEAD:*) Bash(git push origin --delete issue/*) Bash(git pull *) Bash(git merge *) Bash(gh issue view *) Bash(gh issue list *) Bash(gh issue edit *) Bash(gh issue close *) Bash(gh pr create *) Bash(gh pr view *) Bash(gh pr edit *) Bash(gh pr merge * --squash) Bash(gh pr merge * --squash -R *) Bash(gh repo view *) Bash(scripts/work_history.sh *) Bash(scripts/project-status.sh *)
---

Process the issue number given as the first argument with the issue workflow. Without an argument, ask for the number. Text after the number is the user's reply at the stop where the issue is waiting (feedback, an answer, or approval to merge). No text after the number is no reply, never an approval.

1. Read `docs/issue-workflow/README.md` and `work_history/README.md`.
2. Look for earlier work on this issue in the order of "Continuing" in the workflow document's "Rules for the whole workflow", and stop at the first that applies. Do not look only in this folder's `work_history/`: before the merge the record is only in the issue's worktree.
   - A worktree with the record: go into it, read the record's last history entry and pauses table, fill the resume time, and continue from the step where it stopped, using the reply after the number. If it is waiting for an approval (before an irreversible action, PR review) and there is no reply, do not fill the resume time: stay stopped and say what you are waiting for. At the PR review, check the PR's state first, as in after 4.
   - The record in `origin/<default branch>`: already processed ("Finished" filled; do only what is left of after 7–9), or the worktree is missing (not filled). Say which and stop.
   - A branch of the issue: with a worktree, switch to the branch that has the record and continue; without one, say the worktree is missing and stop.
   - No record anywhere: from before 4 in the worktree if there is one, otherwise from before 1.
3. Follow the workflow document's order. When a step reaches its "Done when", add a history entry and go to the next.
4. At the stops the document defines, write the pauses table, say in one line what you are waiting for, and stop. Ask for the reply as `/issue <number> <reply>`: this skill's `allowed-tools` lasts only until the user's next message, so a plain reply makes the later commits, merge and cleanup ask for permission.
