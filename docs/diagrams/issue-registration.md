# Issue registration diagram

[Issue registration](../issue-workflow/registration.md) as a diagram. If the text and the diagram differ, follow the text.

Yellow boxes are where it stops and waits for the user.

## Whole flow

```mermaid
flowchart TD
  IN(["/issue-new situation or file"]) --> R1["1. Read the input"] --> R2["2. Survey<br/>code · documents · glossary · open issues · earlier decision records"]
  R2 -->|already implemented · same as an open issue| STOP(["Do not register; say so<br/>remove the registration's worktree, if any"])
  R2 --> R3["3. Play back"]
  R2 -. "the request goes against a decision record:<br/>ask whether to reopen the decision" .-> R3
  R3 -. "why it is needed, if not known: first, alone, no recommended answer · then rounds: every question that can be asked now, each with a recommended answer" .-> ASK{{"Waiting for an answer"}}
  ASK -->|look for the decisions the answer opens| R3
  ASK -. "a term is settled" .-> TERM["Write it into the glossary right then<br/>no glossary yet: create GLOSSARY.md, fill the setting"] --> R3

  R3 -->|no question left| R4["4. Epic draft · milestone"]
  R3 & R4 & R5 -. "a decision that is hard to reverse, surprising without context and a real trade-off" .-> REC["Decision record<br/>written when the decision is made · shown at step 7 · committed at step 8"]
  R4 --> R5["5. Sub-issue drafts<br/>category code · blockers (needs its result · conflict the user left open) · start and target dates"]
  R5 -. "two or more sub-issues" .-> LIST{{"Waiting for list confirmation<br/>title · category code · blockers · dates"}}
  LIST -->|feedback to fix| R5
  LIST -->|cut confirmed| R5B["Sub-issue bodies"]
  R5 -->|"one sub-issue · accepted retrospective proposals"| R5B
  R4 & R5 & R5B -. "a term that can be read two ways" .-> ASK
  R5B --> R6["6. Draft check<br/>own check → fresh eyes (once)"]
  R6 --> R7{{"7. Waiting for user confirmation"}}
  R6 -->|"accepted retrospective proposals,<br/>no document changed"| SAY["7. No stop<br/>say in a few lines what is registered and decided"] --> R8
  R6 -. "accepted retrospective proposals:<br/>a question that is the user's" .-> ASK7{{"Waiting for an answer"}}
  ASK7 --> R6
  R7 -->|feedback to fix| R4
  R7 -->|do not register| NOREG(["Remove the registration's worktree, if any<br/>nothing is committed"])
  R7 -->|may register| R8["8. Publish<br/>commit and push the document changes, if any → epic → sub-issues, blockers first"]
  R8 -. "the document changes cannot be pushed" .-> STOP8(["Stop before any issue is created<br/>say so with the output · keep the worktree"])
  R8 --> R9["9. Add to the project (todo)"] --> R10A["10. Numbers · urls"]
  R10A -. "two or more sub-issues" .-> R10G["Order diagram<br/>scripts/issue-graph.sh · Diagram tool<br/>opened in the browser"]
  R10G --> ORDER{{"Waiting for order confirmation<br/>boxes · blocker arrows · start groups"}}
  R10G -->|"accepted retrospective proposals:<br/>give the path, no stop"| R10
  ORDER -->|order changed: fix blockers| R10G
  ORDER -->|order confirmed| R10(["Notify<br/>issues to start now, at the same time"])
  R10A -->|one sub-issue| R10

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class ASK,ASK7,LIST,R7,ORDER wait
```

## Epic and sub-issues

```mermaid
flowchart TD
  EPIC["[EPIC] Epic<br/>problem · solution · decisions made"]
  EPIC --- S1["RESEARCH<br/>confirm unconfirmed facts"]
  EPIC --- S2["REFACTOR · CHORE<br/>pave the road"]
  EPIC --- S3["FEAT<br/>check the behaviour in a test environment"]
  EPIC --- S4["FEAT<br/>the real irreversible action"]
  S1 -->|blocks| S3
  S2 -->|blocks| S3
  S3 -->|blocks| S4
```

- A sub-issue is a vertical slice through every layer its behaviour needs, can be checked on its own, and is done in one `/issue`.
- Each sub-issue has one category code.
- Solid lines are parent relations (GitHub sub-issues); arrows are blockers (GitHub issue dependencies).

## Sorting fresh-eyes questions

```mermaid
flowchart LR
  Q["Questions the subagent returned"] --> K{"Who answers?"}
  K -->|conversation · documents answer it| A1["Put that answer into the drafts"]
  K -->|the user left it open in play-back| A4["It stays written as open<br/>not asked again"]
  K -->|same whoever decides| A2["Decide it and write<br/>that the implementation side decided"]
  K -->|only the user can answer| A3["Ask at step 7<br/>most important first"]
```
