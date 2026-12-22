---
name: issue-new
description: Register a situation or a markdown file on GitHub as one epic and its sub-issues. Usage /issue-new <situation or file path>
disable-model-invocation: true
allowed-tools: Bash(git fetch origin) Bash(git worktree list) Bash(git worktree add --track -B registration/doc-changes ../*-registration origin/*) Bash(git worktree remove ../*-registration) Bash(git -C ../*-registration add -A) Bash(git -C ../*-registration status --short) Bash(git -C ../*-registration diff --cached) Bash(git -C ../*-registration commit *) Bash(git -c push.default=upstream push origin registration/doc-changes) Bash(git -C ../*-registration pull --rebase) Bash(git -C ../*-registration -c core.editor=true rebase --continue) Bash(git branch --show-current) Bash(git status --short) Bash(git pull --ff-only) Bash(gh issue view *) Bash(gh issue list *) Bash(gh issue create *) Bash(gh issue edit *) Bash(gh label list *) Bash(gh label create *) Bash(gh repo view *) Bash(scripts/project-status.sh *) Bash(scripts/issue-graph.sh *) Bash(open */issue-graph-*) Bash(xdg-open */issue-graph-*)
---

Register the situation or markdown file given as the argument as an epic and sub-issues. Without an argument, use the conversation so far as the input. With the argument `publish`, publish the drafts the user confirmed in this conversation (the "Publish" section of the document onward) without starting over. With the argument `order <reply>`, continue step 10's order confirmation with the reply (fix the blockers, draw and open it again, or notify if the user confirmed); do not publish again.

1. Read `docs/issue-workflow/registration.md`.
2. Follow that document's order. When a step reaches its "Done when", go to the next.
3. At step 5, if there are two or more sub-issues, show the list and stop before writing bodies. At step 7, show the epic summary and the sub-issue list and stop again, asking the user to reply `/issue-new publish` when it can be registered: this skill's `allowed-tools` lasts only until the user's next message, so publishing after a plain reply asks for permission on every command. Publish only after the user says it can be registered. At step 10, if there are two or more sub-issues, open the order diagram in the browser, give its path and stop, asking the user to reply `/issue-new order <reply>` to confirm or change the order.
