# Issue Harness

**English** | [Korean](README.ko.md) | [Chinese](README.zh.md) | [Japanese](README.ja.md) | [Latin](README.la.md)

> **An issue-driven development harness for Claude Code.**
> It ties each issue to a fixed procedure from registration through implementation, review, merge and retrospective. Copy it into a repository in any language.

With this harness, the same model works the same way every time, and everything it does is recorded.

- **People decide only at fixed points**: the questions of play-back, the sub-issue list, the drafts and the issue order in registration; questions only the user can answer, bug reproduction, completion checks and PR review in processing; confirming the recommended candidates in the structure review. The harness carries on through everything else.
- **Every step is recorded**: each issue gets one file in `work_history/` with what was done, why, and when it paused. Work can be picked up where it stopped. A decision that is hard to undo gets a short record of its own with the reason, terms go into a glossary, and later issues and structure reviews keep to both.
- **Someone else checks the finished work, and that is verified too**: before the PR an agent that did not make the change reviews it, documents as well as code. Only findings confirmed as true are applied, added tests are checked to be able to fail, and what changed after the review is checked again.
- **It runs things for real**: features that depend on the outside, like AI or external services, are run for real before the PR and their results checked. At PR review it says whether the screen changed and how to see it. Numeric goals like "faster" or "smaller" start with a way to measure, and the before and after values measured the same way are kept. A refactoring records its test results before and after and explains any difference, so tests that broke or disappeared are noticed.
- **The harness improves itself**: a retrospective after each issue fixes the working environment, and a structure review at each milestone refines the code structure. The agent's mistakes go into a mistake book to see whether they recur. A retrospective goes through everything that happened once, shows only proposals that another agent could not refute, and the issue that handles them raises none.
- **Language-agnostic**: only markdown documents and shell scripts. Values that differ per project go into one settings table.

Documents, scripts, issues, PRs and records are in English. The Korean edition of the whole template is kept on the [`ko` branch](https://github.com/timonPark/issue-harness/tree/ko); each change is made here (`main`) first, then its Korean version is applied to `ko`.

## Commands

- `/issue-new <situation or file>`: split a request into one **epic** and its **sub-issues** and register them on GitHub. Retrospective proposals you have already accepted are registered together without stopping at the list, user and order confirmations; the user confirmation stays when the registration changed documents.
- `/issue <number>`: process one sub-issue in the order **before → branch → after**. It creates a branch in its own worktree beside the repository, implements, reviews, opens a PR, merges and runs a retrospective.
- `/structure`: read the whole code, find **candidates to deepen** and show them in a report. It does not change code. It also runs at the end of each milestone.

Progress is kept in one record file per issue in `work_history/` (created and edited with `scripts/work_history.sh`), and status and dates go into the GitHub project (board, WBS, dashboard).

## Workflow

### Issue registration: `/issue-new`

```mermaid
flowchart LR
  IN(["situation or file"]) --> R1["Read the input"] --> R2["Survey"] --> R3["Play back<br/>ask in rounds until<br/>no question is left,<br/>settled terms into<br/>the glossary"]
  R3 --> R4["Epic draft"] --> R5["Sub-issue drafts"] --> R5L{{"List confirmation<br/>(two or more)"}} --> R6["Draft check"]
  R6 --> R7{{"User confirmation"}}
  R5 -. "accepted retrospective<br/>proposals: no stop" .-> R6
  R6 -. "accepted retrospective proposals,<br/>no document changed" .-> R8
  R7 -->|feedback to fix| R4
  R7 -->|may register| R8["Publish<br/>changed documents first (if any),<br/>then the issues"] --> R9["Add to the project"] --> R10G{{"Order confirmation<br/>diagram (two or more)"}} --> R10(["Notify"])

  R9 -. "accepted retrospective proposals:<br/>diagram, no stop" .-> R10

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class R5L,R7,R10G wait
```

### Issue processing: `/issue <number>`

```mermaid
flowchart TD
  START(["/issue number"]) --> BEFORE

  subgraph BEFORE["before (common)"]
    direction LR
    B1["Read the issue"] --> B2["Worktree · branch"] --> B3["Create the record · mark in progress"] --> B4["Brainstorming<br/>with the glossary and<br/>the decision records"] --> B5["Confirm the category"] --> B6["Check past records"] --> B7["Plan"]
  end

  BEFORE --> CAT{"One category code"}
  CAT --> FEAT["FEAT<br/>TDD → real check"]
  CAT --> FIX["FIX<br/>wait for reproduction → fix"]
  CAT --> REF["REFACTOR<br/>record test result → refactor → compare"]
  CAT --> DATA["DATA<br/>patch → completion check"]
  CAT --> DOCS["DOCS<br/>write the documents"]
  CAT --> CHORE["CHORE<br/>set up the environment"]
  CAT --> RES["RESEARCH<br/>research · exploration → completion check"]
  FEAT & FIX & REF & DATA & DOCS & CHORE & RES --> AFTER

  subgraph AFTER["after (common)"]
    direction LR
    A1["Tests and checks"] --> AR["Independent review<br/>→ verify → apply<br/>→ check of later changes"] --> A2["Commit · PR"] --> A3{{"PR review"}} --> A4["Merge"] --> A5["Retrospective"] --> A6["Final record"] --> A7["Close the issue"] --> A8["Worktree · branch cleanup"]
  end
  A4 -. "conflict: resolve · check again" .-> A1

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class A3 wait
```

There are five places that stop and wait for the user: when brainstorming finds something only the user can decide, `FIX`'s bug reproduction (except an issue that reproduces it with a test), before an irreversible action runs in the real environment (`FEAT`'s real check, `DATA`'s patch), the completion check of `DATA` and `RESEARCH` (and of `CHORE` when the user did something themselves), and PR review. Everything else continues without stopping.

| Category code | Issue category |
|---|---|
| `FEAT` | Feature |
| `FIX` | Bug fix |
| `REFACTOR` | Refactoring and improvement |
| `DATA` | Data patch |
| `DOCS` | Documentation |
| `CHORE` | Environment and settings |
| `RESEARCH` | Research |

### Structure review: `/structure`

```mermaid
flowchart LR
  S1["Read<br/>whole code and git log,<br/>glossary, decision records"] --> S2["Find candidates"] --> S3["Filter<br/>deletion test · strength"] --> S4["Report"] --> S5{{"Confirm the recommendation"}}
  S5 -->|do| S6{{"Shape<br/>conversation"}} --> S7["Register issues<br/>REFACTOR"]
  S5 -.->|none| S7D["Commit recorded<br/>rejections (if any)"] --> S8(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

Registered `REFACTOR` issues are processed before the next milestone starts.

What each step does and when it is done are in [docs/issue-workflow/README.md](docs/issue-workflow/README.md), [registration.md](docs/issue-workflow/registration.md) and [structure-review.md](docs/issue-workflow/structure-review.md); detailed diagrams including the stops and the paths back are in [docs/diagrams/](docs/diagrams/).

## What's inside

| Path | Contents |
|---|---|
| `CLAUDE-snippet.md` | The rules the repository's `CLAUDE.md` imports with `@CLAUDE-snippet.md`. Also has the **project settings table** template |
| `docs/issue-workflow/README.md` | Issue processing order (before → branch → after), retrospective |
| `docs/issue-workflow/registration.md` | Issue registration order, play-back, draft check, epic and sub-issue templates |
| `docs/issue-workflow/glossary.md` | Glossary: the entry format, what does not go in, when registration asks about a term and writes it down |
| `docs/issue-workflow/decision-records.md` | Decision records: when a decision gets a record, its format, and what happens when a request goes against an earlier one |
| `docs/issue-workflow/brainstorming.md` | before 6: checking whether the issue can be done as written |
| `docs/issue-workflow/categories.md` | Steps of the seven issue categories |
| `docs/issue-workflow/code-rules.md` | Code rules: nine principles for code that an issue writes or changes. The default of the "Code rules" setting |
| `docs/issue-workflow/code-review.md` | Independent review of the finished change, verification, applying, check of later changes |
| `docs/issue-workflow/structure-review.md` | Structure review order, how to find candidates, report template |
| `docs/diagrams/` | Flow diagrams of processing, registration and structure review (Mermaid; rendered by GitHub and most markdown editors) |
| `work_history/README.md` | Record file format, category codes, and the mistake book (`mistakes.md`) format |
| `scripts/project-status.sh` | Script that puts status and dates into the GitHub project. It reads the project from the "GitHub project" setting in `CLAUDE.md` |
| `scripts/work_history.sh` | Script that creates record files and adds history, pauses, resumes and header cells, and checks records for Hangul |
| `scripts/issue-graph.sh` | Script that draws an epic's sub-issues and blockers as an HTML diagram with the groups that can start together, for confirming the order at registration |
| `scripts/tests/` | Tests for `work_history.sh`, `issue-graph.sh` and `project-status.sh` (`scripts/tests/work_history.test.sh`, `scripts/tests/issue-graph.test.sh`, `scripts/tests/project-status.test.sh`). No need to copy |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | The `/issue`, `/issue-new` and `/structure` commands |
| `README.ko.md`, `README.zh.md`, `README.ja.md`, `README.la.md` | This README in Korean, Chinese, Japanese and Latin. No need to copy |
| `CLAUDE.md`, the issue records and `mistakes.md` in `work_history/` | This template repository's own settings, records and mistake book. Not copied |

## Install

1. **Copy.** Copy `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` and `work_history/README.md` to the repository root with the commands below (`.claude` is a hidden folder; check that it is copied too). Do not copy this repository's `CLAUDE.md`, the issue records in `work_history/`, or the mistake book (`mistakes.md`).

   ```bash
   cp -R <this folder>/{docs,scripts,.claude,CLAUDE-snippet.md} <repository>/
   mkdir -p <repository>/work_history && cp <this folder>/work_history/README.md <repository>/work_history/
   chmod +x <repository>/scripts/project-status.sh <repository>/scripts/work_history.sh <repository>/scripts/issue-graph.sh
   ```

   The skills `/issue`, `/issue-new` and `/structure` allow, through `allowed-tools`, only the `git`, `gh` and `scripts/` commands the workflow runs, so commits, pushes and PRs do not ask for permission. The commands of the "Worktree setup" and "Run and check" settings differ per project and are not included; allow them in the repository's own permission settings if wanted. The skill's permission ends when you send the next message, so reply to a stop with the command and your reply after it: `/issue <number> <reply>` (feedback, an answer, or approval to merge), `/issue-new publish` to register the confirmed drafts, `/issue-new order <reply>` to confirm or change the sub-issue order, and `/structure <reply>` to answer the structure review.

2. **Import from `CLAUDE.md`.** Add the line `@CLAUDE-snippet.md` to the repository's `CLAUDE.md` to import the rules. Then move the "Issue workflow settings" section of `CLAUDE-snippet.md` into `CLAUDE.md` and fill the `<...>` in the table (keep the section title). The workflow documents read every per-project value from this table, so no other document needs changing. Because the rules are imported rather than pasted, `CLAUDE.md` does not need re-syncing when the template is updated. The imported snippet's lines count toward the `CLAUDE.md` size target (200 lines or fewer, counting every `@` import and every `.claude/rules/` file without `paths`; see "CLAUDE.md size" in `CLAUDE-snippet.md`).

   ```markdown
   @CLAUDE-snippet.md

   ### Issue workflow settings

   The workflow documents read every value that differs per project from this table. The same table in the imported snippet is a placeholder.

   | Item | Value |
   |---|---|
   | Default branch | `main` |
   | ... | ... |
   ```

3. **Create the GitHub project.** Create one project, add four date fields and link it to the repository. The status field (`Status`: Todo, In Progress, Done) exists by default in a new project.

   ```bash
   gh auth refresh -s project
   gh project create --owner <owner> --title "<project name>"
   for name in "Start date" "Target date" "Actual start" "Actual finish"; do
     gh project field-create <project number> --owner <owner> --name "$name" --data-type DATE
   done
   gh project link <project number> --owner <owner> --repo <owner>/<repository>
   ```

   Then write the project's url in the "GitHub project" setting of `CLAUDE.md`: `https://github.com/users/<owner>/projects/<number>`, or `https://github.com/orgs/<owner>/projects/<number>` for an organization's project. `scripts/project-status.sh` reads the project from there: it takes the first "GitHub project" row with a project url in the `CLAUDE.md` at the repository root (not in a file it imports), so the project is written nowhere else. Without such a row, also when the setting is `none`, the script stops with exit code 2 before it calls GitHub and says what the setting takes. The board (grouped by status), WBS (roadmap view: `Start date` · `Target date`) and dashboard (insights) views are added on the GitHub web.

4. **Check.** Run `scripts/project-status.sh <number> todo 2026-01-01 2026-01-02` on any issue and see that it lands in the project.

## Update

Bring this template's changes into a repository where it is already installed.

1. Run install step 1's copy commands again. `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` and `work_history/README.md` are replaced. `CLAUDE.md`, the issue records in `work_history/` and the mistake book (`mistakes.md`) are not touched.
2. Nothing about the GitHub project is filled in again after an update: `scripts/project-status.sh` has no values at its top any more and reads the project from the "GitHub project" setting, as in install step 3. A repository installed when the owner and the number were filled in there checks once that the setting holds the project's url, and writes it there if it holds anything else. Skip this step if you do not use a GitHub project. For a project whose date fields were created with the earlier Korean names (listed in [README.ko.md](README.ko.md)), rename them in the project settings on the GitHub web to `Start date`, `Target date`, `Actual start` and `Actual finish`. Without that, the script lists the fields it could not find and the fields the project has, and stops before adding the issue to the project. The same happens when a `Status` option (Todo, In Progress, Done) is missing.
3. Check with `git diff CLAUDE-snippet.md` whether the "Issue workflow settings" table has new items. If so, add them to the table in `CLAUDE.md` and fill them (for example `Worktree setup`: the commands that prepare a new worktree, read as `none` while the row is missing; `Decision records`: the folder of the decision records, read as `none` while the row is missing; `Diagram tool`: the tool that draws the sub-issue order at registration, or `none` for the script's own HTML). If your table still has the earlier Korean item names, rename them to the English names in the snippet (Default branch, Read first, Glossary, Unconfirmed facts, Run and check, Review server, Code rules, User-only decisions, Riskiest failure, Irreversible actions, Structure review scope, GitHub project, Milestones, Gates, Code review tools) and write `none` instead of the earlier word for none. The "Code rules" row is not new, but its default now names `docs/issue-workflow/code-rules.md`: a repository installed earlier adds that document to its "Code rules" setting, next to its own rules, which come first.
4. A repository installed by pasting the snippet into `CLAUDE.md` changes once: delete the pasted rules and add the line `@CLAUDE-snippet.md`. Keep the filled settings table.

## Optional parts

- **GitHub project**: set the "GitHub project" setting to `none` to skip the steps that call `project-status.sh`.
- **Milestones**: set the "Milestones" setting to `none` to attach no milestones.
- **More review tools**: only the tools in the "Code review tools" setting are used. The default is one Claude Code subagent.

## Requirements

- `gh` 2.80 or later (uses `--parent`, `--blocked-by` and the `blockedBy` field), `jq`, `git`
- The `project` scope in `gh auth` (not needed if the "GitHub project" setting is `none`)
- `bash`, `awk`, `date` (present by default on macOS and Linux)

It does not depend on the repository's language or framework. The scripts use only the shell and the commands above, so they run the same in a repository of any language. Tools added to this template do not depend on a specific language runtime either.
