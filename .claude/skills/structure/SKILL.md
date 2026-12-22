---
name: structure
description: Run the structure review, which reads the whole code and reports candidates to deepen with a recommendation. Usage /structure, or /structure <reply> to answer at a stop
disable-model-invocation: true
allowed-tools: Bash(git fetch origin) Bash(git worktree list) Bash(git worktree add --track -B registration/doc-changes ../*-registration origin/*) Bash(git worktree remove ../*-registration) Bash(git -C ../*-registration add -A) Bash(git -C ../*-registration status --short) Bash(git -C ../*-registration diff --cached) Bash(git -C ../*-registration commit *) Bash(git -c push.default=upstream push origin registration/doc-changes) Bash(git -C ../*-registration pull --rebase) Bash(git -C ../*-registration -c core.editor=true rebase --continue) Bash(git branch --show-current) Bash(git status --short) Bash(git pull --ff-only)
---

Run the structure review process. It does not change code. Text after the command is the user's reply at the stop where the review of this conversation is waiting: continue there, do not start over.

1. Read `docs/issue-workflow/structure-review.md`.
2. Follow that document's order. When a step reaches its "Done when", go to the next.
3. Show the report with my recommendation at step 4, and at step 5 stop and wait for the user to accept or change it. Ask for the reply as `/structure <reply>`: this skill's `allowed-tools` lasts only until the user's next message, so after a plain reply the commands that commit a recorded rejection ask for permission.
4. For the chosen candidates, decide the shape in conversation at step 6, and hand over to issue registration (`docs/issue-workflow/registration.md`) at step 7.
