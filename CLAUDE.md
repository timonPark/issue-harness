# Issue Harness

This repository is the issue harness **template itself**. Changing its documents (`docs/`, `CLAUDE-snippet.md`, `work_history/README.md`) and scripts (`scripts/`) reaches every repository that copies them. Introduction and install: [README.md](README.md).

- This `CLAUDE.md` and the issue records in `work_history/` belong to this repository. They are not copied on install.
- Template documents do not contain values of a specific project (tool names, paths, ports, services). Values that differ per project are referred to as "the '<item>' setting".
- The Korean edition is on the `ko` branch. Changes are made on `main` first, then the Korean version of the same change is applied to `ko` in a separate PR. The Korean version is written before after 1's review, and the same review reads both.

## Language in this repository

Messages to the user are in Korean from the first message of a session: the user has asked for it. Issues, PRs, commit messages and records stay in English.

## Harness rules

The rules for issue processing, issue registration and structure review follow the template's snippet as is. The "Issue workflow settings" table inside the snippet is a placeholder, so **use the "Settings for this repository" table below instead.**

@CLAUDE-snippet.md

## Settings for this repository

The **settings** the workflow documents mean is this table.

| Item | Value |
|---|---|
| Default branch | `main` |
| Read first | `README.md`, `CLAUDE-snippet.md`, `docs/issue-workflow/`, `work_history/README.md` |
| Glossary | none |
| Decision records | none |
| Unconfirmed facts | none |
| Worktree setup | none |
| Run and check | `scripts/tests/work_history.test.sh && scripts/tests/issue-graph.test.sh && scripts/tests/project-status.test.sh && bash -n scripts/work_history.sh && bash -n scripts/project-status.sh && bash -n scripts/issue-graph.sh` |
| Review server | none |
| Code rules | `docs/issue-workflow/code-rules.md` and the "Code rules" section of this document |
| User-only decisions | where the workflow stops, what to ask the user and what not to ask, rules to put into or take out of the template |
| Riskiest failure | a specific project's own values left in the template, documents drifting apart (README · CLAUDE-snippet · docs · diagrams), `work_history.sh` changing earlier history |
| Irreversible actions | none |
| Structure review scope | `scripts/`, `scripts/tests/`, the "What's inside" table in `README.md` |
| GitHub project | none |
| Milestones | none |
| Gates | none |
| Code review tools | Claude Code subagent |
| Diagram tool | none |

## Code rules

- Scripts use only `bash`, `awk`, `date`, `gh`, `jq` and `git`. The template must run in a repository of any language.
- When a workflow step or flow changes, change the diagrams in `docs/diagrams/` and the summaries in `README.md` and `CLAUDE-snippet.md` together. If the text and a diagram differ, follow the text.
- When `README.md` changes, change the translated READMEs (`README.*.md`) together so all of them say the same.
- When an issue changed a Mermaid diagram (in `docs/diagrams/` or a README), parse every diagram of the changed files in after 1, before the PR: in a temporary folder outside the repository, install the npm packages `mermaid` and `jsdom`, give Mermaid a `window` and `document` from `jsdom`, and call `mermaid.parse` on each `mermaid` block. Write the result in the record and in the PR's "Evidence". If node or npm is missing or the install fails, write "Not checked: Mermaid parse" in both places instead. This is not part of "Run and check".
