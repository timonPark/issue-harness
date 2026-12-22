# Structure review diagram

[Structure review](../issue-workflow/structure-review.md) as a diagram. If the text and the diagram differ, follow the text.

Yellow boxes are where it stops and waits for the user.

```mermaid
flowchart LR
  IN(["Closed a milestone's last issue<br/>or /structure"]) --> S1["1. Read<br/>whole code and git log<br/>glossary · decision records"] --> S2["2. Find candidates"]
  S2 --> S3["3. Filter<br/>deletion test · strength<br/>not what a record decided"] --> S4["4. Report"] --> S5{{"5. Confirm the recommendation"}}
  S5 -->|do| S6{{"6. Shape<br/>conversation"}} --> S7["7. Register issues<br/>REFACTOR"]
  S5 -. "rejected for a lasting reason" .-> REC["Offer to record it<br/>written only on a yes"] --> S5
  S6 -. "new term" .-> TERM["Glossary entry"]
  S5 -.->|none| COMMIT["Commit the document changes<br/>(if any)"] --> END(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

- It does not change code. What remains is the report, the registered issues, and the glossary entries and decision records written on the way. When issues are registered, registration commits those.
- Registered `REFACTOR` issues are processed before the next milestone starts.
