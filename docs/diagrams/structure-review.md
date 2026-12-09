# 구조 점검 그림

[구조 점검](../issue-workflow/structure-review.md)을 그림으로 옮긴 것이다. 글과 그림이 어긋나면 글을 따른다.

노란 칸은 사용자를 기다리며 멈추는 곳이다.

```mermaid
flowchart LR
  IN(["마일스톤의 마지막 이슈를 닫음<br/>또는 /structure"]) --> S1["1. 읽기<br/>코드 전체와 git log"] --> S2["2. 후보 찾기"]
  S2 --> S3["3. 걸러내기<br/>삭제 시험 · 추천 강도"] --> S4["4. 보고서"] --> S5{{"5. 선택 대기"}}
  S5 -->|고름| S6{{"6. 모양 정하기<br/>대화"}} --> S7["7. 이슈 등록<br/>REFACTOR"]
  S5 -.->|고르지 않음| END(["끝"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

- 코드는 고치지 않는다. 남는 것은 보고서와 등록된 이슈다.
- 등록한 `REFACTOR` 이슈는 다음 마일스톤을 시작하기 전에 처리한다.
