<!-- The repository's CLAUDE.md imports this file with `@CLAUDE-snippet.md`. Move the "Issue workflow settings" section into CLAUDE.md and fill the <...> in the table. Details: the install section of README. -->

## Language

Issues, PRs, commit messages and `work_history` records are written in English, whatever language the user writes in or asks for. Messages to the user are in English too, unless the user asks for another language: then messages are written in that language for the rest of the conversation, or until the user says otherwise. Writing in another language is not a request for it.

## CLAUDE.md size

`CLAUDE.md`, every file it imports with `@` (nested imports included, this snippet too) and every `.claude/rules/` file without a `paths` field stay at 200 lines or fewer together; fewer is better (HumanLayer aims for 60). When an addition would go over, move the detail into a document that `CLAUDE.md` links to or into a `.claude/rules/` file with `paths` (loaded only when matching files are worked on) instead of importing it.

## Issue processing

When the user gives an issue number (`/issue 12`, "process issue 12"), read [docs/issue-workflow/README.md](docs/issue-workflow/README.md) and process it in that order. Implementation work happens inside this workflow.

```
before (common)  read the issue → branch in its own worktree → create the work_history record · mark in progress in the project → brainstorming → confirm the category → check past records → plan
branch           one confirmed issue category: FEAT · FIX · REFACTOR · DATA · DOCS · CHORE · RESEARCH
after (common)   tests and checks pass → independent review of the finished change → commit · push · PR → the user's PR review → merge → retrospective → final record → close the issue · mark done in the project → worktree and branch cleanup
```

- Each issue runs in its own git worktree beside the repository, and scripts run from inside it. A `CONFLICTING` PR is brought up to date, resolved, checked again and sent back to the user's review.
- When two or more issues can start now (no open blocker) and the user says to start without naming one, start all of them at the same time, each in its own session; do not pick one. If you cannot open sessions yourself, give the user the command for each issue. Process them one at a time only when the user says so. When the user names one issue, process only that one.
- When a step ends, add a history entry to the issue record in `work_history/`. Format and category codes: [work_history/README.md](work_history/README.md). Records are created and edited with `scripts/work_history.sh`.
- There are five places that stop and wait for the user: when brainstorming finds something only the user can decide, `FIX`'s bug reproduction (except an issue that reproduces it with a test), before an irreversible action runs in the real environment (`FEAT`'s real check, `DATA`'s patch), the completion check of `DATA` and `RESEARCH` (and of `CHORE` when the user did something themselves), and after's PR review. Everything else continues without stopping.
- Brainstorming, the independent review and the structure review follow the glossary and the decision records. A word that differs from the glossary is replaced without asking; going against a decision record is asked in brainstorming. A new term and a decision that is hard to undo are written down in the issue's own change.
- An issue's state goes into the GitHub project with `scripts/project-status.sh`: `todo` with the planned `Start date` and `Target date` on registration, `in-progress` when processing starts, `done` when closed.
- A `RESEARCH` issue marked as an exploration keeps its bold code on an `explore/<number>-<English name>` branch and does not merge it. Only the summary is merged, with a proposal to rebuild the core as small issues.
- The commits, pushes, PRs, merges, issue closing, project status changes and worktree and branch deletion that this workflow defines are done without asking.
- When asking the user to choose or asking a question, write my recommendation and a one-line reason first. Do not lay out a bare list and hand over the whole choosing.
- A message at a stop says in its first one or two lines what is asked or what was made. The basis and details follow.
- When telling the user results (tests, checks, verification), say only what was run now. Separate results run now from earlier results in the record, and give an earlier result with its date as "according to the record". If a check was not run again, say so. Skipped tests are not a pass.
- When telling the user that something was done, exists, does not exist or never happened (in the work, the repository or on GitHub), give what the claim is based on: the command run and its result in short, or the file read. Say what was not checked, and do not write a guess as a fact. When only part was checked, say which part was and which was not, above all for "there is none" and "it never happened". Put the answer first and keep the basis short; one basis can cover several claims. Plans, opinions and recommendations need no basis.

### Issue registration

When the user describes a situation or gives a markdown file and asks to register it as issues (`/issue-new`), split it into one **epic** and its **sub-issues** and register them on GitHub. The order, principles, templates and commands are in [docs/issue-workflow/registration.md](docs/issue-workflow/registration.md).

```
read the input → survey (check existing implementation · overlap with open issues · earlier decision records) → play back (ask in rounds until no question is left; from here on, write settled terms into the glossary and record decisions that are hard to undo) → epic draft → sub-issue drafts (confirm the list first if two or more) → draft check → user confirmation → publish (commit and push the changed documents first, if any) → add to the project → confirm the order on a diagram (if two or more) → notify
accepted retrospective proposals: the same order, registered together as one epic, without stopping at the list, user and order confirmations (the user confirmation stays when documents changed)
```

### Structure review

Read through the whole code to find candidates to deepen and show them in a report (`/structure`). It does not change code. The order, criteria and report template are in [docs/issue-workflow/structure-review.md](docs/issue-workflow/structure-review.md).

- Run it together when you announce that a milestone can be closed after closing its last issue. Also run it when the user calls `/structure`.
- Show the report with my recommendation and wait for the user to accept or change it. What a decision record decided is not proposed again, and a candidate rejected for a lasting reason is recorded when the user says yes. Chosen candidates get their shape decided in conversation and become `REFACTOR` issues through issue registration, processed before the next milestone starts.

### Issue workflow settings

The workflow documents read every value that differs per project from this table. When installing, move this section into the repository's `CLAUDE.md` and fill the `<...>`. When `CLAUDE.md` imports this snippet with `@CLAUDE-snippet.md`, the table here is a placeholder and the table filled in `CLAUDE.md` is used.

| Item | Value |
|---|---|
| Default branch | `main` |
| Read first | <documents read in brainstorming and registration. Example: `README.md`, `docs/requirements.md`, `docs/design.md`> |
| Glossary | <the documents that names follow. `none` if there is none yet: `GLOSSARY.md` is created with the first settled term and written here> |
| Decision records | <the folder of the decision records. `none` while there is none: `docs/adr/` is created with the first record and written here> |
| Unconfirmed facts | <where facts not yet confirmed are collected. `RESEARCH` updates it. `none` if there is none> |
| Worktree setup | <commands that prepare a new worktree, which has only the files git tracks. They must be safe to run twice; `<original folder>` stands for the folder the issue was started from. Example: `npm ci && cp "<original folder>/.env" .env`. `none` if there are none> |
| Run and check | <commands that must all pass before saying the work is done. Example: `npm test && npm run lint && npm run build`> |
| Review server | <commands to start and stop the server for checking screens in a browser. Example: `scripts/dev-servers.sh start` / `stop`. `none` if there is none> |
| Code rules | `docs/issue-workflow/code-rules.md` <and where the repository's own rules are, which come first; delete this part if there are none. Example: the "Code rules" section of this document> |
| User-only decisions | <areas where the answer changes what is made and only the user can answer. Example: cost, risk, how it is used> |
| Riskiest failure | <what the review looks at especially. Example: data loss, leaked secrets, access beyond permissions> |
| Irreversible actions | <actions to check in a test environment first, like production changes or outgoing requests. `none` if there are none> |
| Structure review scope | <source and test folders the structure review reads, generated files it does not read, documents that set module roles and boundaries. Example: `src/`, `tests/` (excluding `*.gen.ts`), the components section of `docs/design.md`> |
| GitHub project | <the project's url; `scripts/project-status.sh` reads it from this row of the `CLAUDE.md` at the repository root. Form: `https://github.com/users/<owner>/projects/<number>`, or `https://github.com/orgs/<owner>/projects/<number>` for an organization's project. `none` if not used> |
| Milestones | <the milestone list or the document that sets it. `none` if not used> |
| Gates | <milestones that must close before others can start. Example: "<milestone B> after <milestone A> closes". `none` if there are none> |
| Code review tools | Claude Code subagent <add other review tools with their name and run command> |
| Diagram tool | <the tool that draws the sub-issue order diagram at registration from the data `scripts/issue-graph.sh` collects. Example: a diagramming skill the project uses. `none` to use the script's own HTML> |
