# Structure review diagram

[Structure review](../issue-workflow/structure-review.md) as a diagram. If the text and the diagram differ, follow the text.

Yellow boxes are where it stops and waits for the user.

```mermaid
flowchart LR
  IN(["Closed a milestone's last issue<br/>or /structure"]) --> S1["1. Read<br/>whole code and git log"] --> S2["2. Find candidates"]
  S2 --> S3["3. Filter<br/>deletion test · strength"] --> S4["4. Report"] --> S5{{"5. Wait for a choice"}}
  S5 -->|picked| S6{{"6. Shape<br/>conversation"}} --> S7["7. Register issues<br/>REFACTOR"]
  S5 -.->|none picked| END(["End"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

- It does not change code. What remains is the report and the registered issues.
- Registered `REFACTOR` issues are processed before the next milestone starts.
