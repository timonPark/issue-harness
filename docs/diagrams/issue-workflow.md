# Issue workflow diagram

[Issue workflow](../issue-workflow/README.md) as a diagram. If the text and the diagram differ, follow the text.

Yellow boxes are where it stops and waits for the user. From before 3 to after 8 everything runs inside the issue's worktree.

## Whole flow

```mermaid
flowchart TD
  START(["/issue number"]) --> B1

  subgraph BEFORE["before (common)"]
    B1["1. Receive the issue identifier"] --> B2["2. Read the issue"]
    B2 --> B3["3. Create the branch<br/>in a worktree beside the repository"] --> B4["4. Go into the worktree<br/>run the worktree setup"] --> B5["5. Create the record · mark in progress"]
    B5 --> B6["6. Brainstorming<br/>with the glossary and the decision records"] --> B7["7. Confirm the category"] --> B8["8. Check past records"] --> B9["9. Write the plan"]
  end

  B2 -. "epic · open blocker · gated" .-> HALT(["Stop and say so"])
  B3 -. "worktree folder taken by something else" .-> HALT
  B4 -. "setup failed · left files in git status" .-> HALT
  B6 -. "user-only decision · awkward spot on screen<br/>against a decision record" .-> ASK{{"Waiting for an answer"}}
  ASK --> B6
  B6 -. "the same problem elsewhere,<br/>not small or in another file" .-> ASK
  B6 -. "new term · decision hard to undo" .-> WRITE["Glossary entry · decision record<br/>in this issue's change"]

  B9 --> CAT{"Category code"}
  CAT -->|FEAT| FEAT["TDD → checks → real check"]
  FEAT -. "irreversible action" .-> REALW{{"Waiting before the real environment"}}
  REALW --> FEAT
  CAT -->|FIX| FIXW{{"Waiting for bug reproduction<br/>(not when a test reproduces it)"}} --> FIX["fix → checks"]
  CAT -->|REFACTOR| REF["record the test result → refactor<br/>→ checks, compare with before"]
  REF -. "a test or check already fails before the start" .-> HALT
  CAT -->|DATA| DATA["Data patch"] --> DATAW{{"Waiting for completion check"}}
  DATA -. "irreversible action" .-> DREALW{{"Waiting before the real environment"}}
  DREALW --> DATA
  CAT -->|DOCS| DOCS["Write the documents"]
  CAT -->|CHORE| CHORE["Set up the environment"]
  CHORE -->|user did something| CHOREW{{"Waiting for completion check"}}
  CAT -->|RESEARCH| RES["Research · exploration"] --> RESW{{"Waiting for completion check"}}
  CAT -. "numeric goal in FEAT · FIX · REFACTOR" .-> MEASURE["Make it measurable → record the before value<br/>after the section, the after value the same way"]
  RES -. "exploration" .-> EXPL(["Kept on an explore branch<br/>no PR · no merge · not deleted"])

  FEAT & FIX & REF & DATAW & DOCS & CHOREW & RESW --> A1
  CHORE -->|user did nothing| A1

  subgraph AFTER["after (common)"]
    A1["1. Tests, checks (REFACTOR: compare with before)<br/>independent review of the finished change<br/>→ verify → apply → check of later changes"] --> A2["2. Commit · push · PR"] --> A3{{"3. Waiting for PR review"}}
    A3 -->|clear approval| A4["4. Merge"] --> A5["5. Retrospective"] --> A6["6. Final record"]
    A6 --> A7["7. Close the issue · mark done"] --> A8["8. Back to the original folder"] --> A9["9. Delete the worktree and the branch"]
  end
  A3 -->|request for changes| A1
  A3 -->|"no reply · question"| A3
  A3 -. "already merged on GitHub" .-> A5
  A4 -. "CONFLICTING" .-> CONFLICT["Merge the default branch in<br/>resolve · record it in the record and PR"] --> A1
  A1 -. "issue adds a decision record" .-> NUM["Check its number against the default branch<br/>renumber if taken (again before the merge)"]
  A5 -. "the agent made a mistake" .-> MISTAKES["Add to the mistake book<br/>work_history/mistakes.md"]

  A5 -. "a proposal" .-> REFUTE["A new subagent tries to refute it<br/>only one that holds is shown, marked suitable"]
  A5 -. "issue from a retrospective" .-> NOPROP["Raises no proposal<br/>fixed in the issue, or Not raised"]

  A9 --> FINISH(["End: retrospective proposals · exploration proposals · milestones that can close"])
  A7 -. "last issue of a milestone" .-> STRUCT(["Structure review"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class ASK,FIXW,DATAW,CHOREW,RESW,REALW,DREALW,A3 wait
```

When the last issue of a milestone is closed, the structure review runs too. Its flow is in [structure-review.md](structure-review.md).

## Resuming after a stop

```mermaid
flowchart LR
  CALL(["/issue number"]) --> TREE{"1. Does a worktree of this issue<br/>have the record?"}
  TREE -->|yes| RESUME["Write the resume time in the pauses table<br/>and continue after the last history entry<br/>(waiting for an approval and no reply: stay stopped)"]
  TREE -->|no| MERGED{"2. Is the record in<br/>origin's default branch?"}
  MERGED -->|"yes, Finished filled"| DONE(["Say it is already processed<br/>do what is left of after 7–9"])
  MERGED -->|"yes, Finished empty"| MISSING(["Say the worktree is missing"])
  MERGED -->|no| BRANCH{"3. Is there an issue or explore branch<br/>of this issue?"}
  BRANCH -->|"record on it, worktree exists"| SWITCH["Switch to it in the worktree"] --> RESUME
  BRANCH -->|"no worktree"| MISSING
  BRANCH -->|"no branch, or no record on it"| NONE{"4. Is there a worktree?"}
  NONE -->|yes| SETUP["From before 4"]
  NONE -->|no| NEW["From before 1"]
```

## Independent review (every category, in after 1)

```mermaid
flowchart LR
  DIFF["Finished change, committed<br/>every branch of the issue"] --> R1["Claude Code<br/>new subagent"]
  DIFF --> R2["Review tools<br/>added in settings"]
  R1 & R2 --> VERIFY{"Verify each finding<br/>true? · in scope? · fits the documents?"}
  VERIFY -->|valid| APPLY["Apply"]
  VERIFY -->|not valid| SKIP["Record the reason"]
  VERIFY -->|"true, outside the scope"| SMALL{"Small, in a file<br/>this issue changes?"}
  SMALL -->|yes| APPLY
  SMALL -->|no| SHOW["List it at the PR review (after 3)"]
  APPLY --> LATER{"Check of later changes<br/>one new subagent"}
  LATER -->|"valid point, first time"| APPLY
  LATER -->|"point left after the second check"| SHOW
  LATER -->|nothing| PR(["Pull request"])
```

With two or more review tools, they run at the same time without knowing each other's results. After a request for changes or a merge conflict only the check of later changes runs.

## GitHub project status

```mermaid
stateDiagram-v2
  state "In Progress" as InProgress
  [*] --> Todo: registration step 9 · Start date, Target date
  Todo --> InProgress: before 5 · Actual start
  InProgress --> Done: after 7 · Actual finish
  Done --> [*]
```

While waiting for the user, the status stays In Progress. The reason and time of a stop are in the `work_history` pauses table.
