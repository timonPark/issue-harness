# Issue Harness

> **Claude Code 를 위한 이슈 기반 개발 하네스.**
> 이슈 하나를 등록부터 구현, 리뷰, 머지, 회고까지 정해진 절차로 처리하게 묶는다. 어떤 언어의 저장소에나 복사해서 붙인다.

같은 모델이라도 이 하네스를 씌우면 매번 같은 방식으로 일하고, 한 일이 모두 기록으로 남는다.

- **사람은 정해진 곳에서만 결정한다**: 등록에서는 되짚기의 질문, 하위 이슈 목록, 초안, 이슈 순서 확인, 처리에서는 사용자만 정할 수 있는 질문, 버그 재현, 완료 확인, PR 확인, 구조 점검에서는 추천 후보 확인. 나머지는 하네스가 이어서 진행한다.
- **모든 단계가 기록된다**: 이슈마다 `work_history/` 파일 하나에 한 일, 근거, 멈춘 시간이 쌓인다. 끊겨도 이어서 한다. 되돌리기 어려운 결정은 이유와 함께 짧은 결정 기록으로, 용어는 용어집에 남기고, 이후의 이슈와 구조 점검이 둘을 따른다.
- **끝난 일은 다른 에이전트가 검토하고, 그 검토도 검증한다**: PR 전에, 변경을 만들지 않은 에이전트가 코드와 문서를 모두 검토한다. 사실인지 확인한 지적만 반영하고, 더한 테스트는 실제로 실패할 수 있는지 보며, 검토 뒤에 바뀐 것은 다시 확인한다.
- **실제로 돌려 본다**: AI 나 외부 서비스처럼 바깥에 기대는 기능은 PR 전에 실제로 돌려 결과까지 본다. PR 을 확인받을 때 화면이 바뀌었는지와 어떻게 볼 수 있는지를 함께 알린다. "빠르게", "작게" 같은 수치 목표는 잴 방법부터 만들고, 같은 방법으로 잰 이전 값과 이후 값을 남긴다. 리팩토링은 전후의 테스트 결과를 기록하고 차이가 있으면 이유를 밝혀, 깨지거나 사라진 테스트를 놓치지 않는다.
- **하네스가 스스로 나아진다**: 이슈마다 회고로 일하는 환경을 고치고, 마일스톤마다 구조 점검으로 코드 구조를 다듬는다. 에이전트가 한 실수는 실수 문제집에 쌓아 되풀이되는지 본다. 회고는 있었던 일을 한 번에 모두 훑고, 다른 에이전트의 반박을 버틴 제안만 보여 주며, 그 제안을 처리하는 이슈는 새 제안을 내지 않는다.
- **언어와 상관없다**: 마크다운 문서와 셸 스크립트뿐이다. 프로젝트마다 다른 값은 설정 표 하나에 채운다.

## 명령

- `/issue-new <상황 또는 파일>`: 요청을 **에픽** 하나와 **하위 이슈**들로 나눠 GitHub 에 등록한다. 이미 받아들인 회고 제안은 목록, 사용자, 순서 확인에서 멈추지 않고 한꺼번에 등록한다. 등록하면서 문서를 바꿨으면 사용자 확인은 그대로 받는다.
- `/issue <번호>`: 하위 이슈 하나를 **before → 분기 → after** 순서로 처리한다. 저장소 옆에 이슈 전용 worktree 와 브랜치를 만들고, 구현하고, 리뷰하고, PR 을 올리고, 머지하고, 회고한다.
- `/structure`: 코드 전체를 훑어 **깊게 만들 후보**를 찾아 보고서로 보여 준다. 코드는 고치지 않는다. 마일스톤을 마칠 때도 함께 돌린다.

진행 상황은 이슈마다 `work_history/` 의 기록 파일 하나에 쌓이고(`scripts/work_history.sh` 로 만들고 고친다), GitHub 프로젝트(칸반보드, WBS, 대시보드)에 상태와 날짜가 들어간다.

## 워크플로우

### 이슈 등록: `/issue-new`

```mermaid
flowchart LR
  IN(["상황 또는 파일"]) --> R1["입력 읽기"] --> R2["살피기"] --> R3["되짚기<br/>남은 질문이 없을 때까지<br/>라운드로 여쭘,<br/>정해진 용어는 용어집에"]
  R3 --> R4["에픽 초안"] --> R5["하위 이슈 초안"] --> R5L{{"목록 확인<br/>(둘 이상일 때)"}} --> R6["초안 점검"]
  R6 --> R7{{"사용자 확인"}}
  R5 -. "받아들인 회고 제안:<br/>멈추지 않음" .-> R6
  R6 -. "받아들인 회고 제안,<br/>문서 변경 없음" .-> R8
  R7 -->|고칠 의견| R4
  R7 -->|등록해도 됨| R8["발행<br/>바뀐 문서 먼저 (있으면),<br/>그다음 이슈"] --> R9["프로젝트 등록"] --> R10G{{"순서 확인<br/>그림 (둘 이상일 때)"}} --> R10(["알림"])
  R9 -. "받아들인 회고 제안:<br/>그림, 멈추지 않음" .-> R10

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class R5L,R7,R10G wait
```

### 이슈 처리: `/issue <번호>`

```mermaid
flowchart TD
  START(["/issue 번호"]) --> BEFORE

  subgraph BEFORE["before (공통)"]
    direction LR
    B1["이슈 읽기"] --> B2["worktree · 브랜치"] --> B3["기록 생성 · 진행 표시"] --> B4["브레인스토밍<br/>용어집 · 결정 기록과 함께"] --> B5["카테고리 확정"] --> B6["과거 기록 확인"] --> B7["플랜"]
  end

  BEFORE --> CAT{"공통코드 하나"}
  CAT --> FEAT["FEAT<br/>TDD → 실제 확인"]
  CAT --> FIX["FIX<br/>재현 대기 → 수정"]
  CAT --> REF["REFACTOR<br/>테스트 결과 기록 → 리팩토링 → 비교"]
  CAT --> DATA["DATA<br/>패치 → 완료 확인"]
  CAT --> DOCS["DOCS<br/>문서 작성"]
  CAT --> CHORE["CHORE<br/>환경설정"]
  CAT --> RES["RESEARCH<br/>조사 · 탐색 → 완료 확인"]
  FEAT & FIX & REF & DATA & DOCS & CHORE & RES --> AFTER

  subgraph AFTER["after (공통)"]
    direction LR
    A1["테스트·검사"] --> AR["독립 검토<br/>→ 검증 → 반영<br/>→ 뒤에 바뀐 것의 확인"] --> A2["커밋 · PR"] --> A3{{"PR 확인"}} --> A4["머지"] --> A5["회고"] --> A6["최종 기록"] --> A7["이슈 닫기"] --> A8["worktree · 브랜치 정리"]
  end
  A4 -. "충돌: 해결 · 다시 검사" .-> A1

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class A3 wait
```

사용자를 기다리며 멈추는 곳은 다섯이다: 브레인스토밍에서 사용자만 정할 수 있는 것이 나왔을 때, `FIX` 의 버그 재현(테스트로 재현하는 이슈는 빼고), 되돌릴 수 없는 동작을 실제 환경에서 돌리기 전(`FEAT` 의 실제 확인, `DATA` 의 패치), `DATA`·`RESEARCH` 의 완료 확인(사용자가 직접 한 일이 있었던 `CHORE` 도), PR 확인. 그 밖의 구간은 이어서 진행한다.

| 공통코드 | 이슈 카테고리 |
|---|---|
| `FEAT` | 기능개발 |
| `FIX` | 에러수정 |
| `REFACTOR` | 리팩토링 및 기능개선 |
| `DATA` | 데이터패치 |
| `DOCS` | 문서작성 |
| `CHORE` | 환경·설정 |
| `RESEARCH` | 조사 |

### 구조 점검: `/structure`

```mermaid
flowchart LR
  S1["읽기<br/>코드 전체와 git log,<br/>용어집, 결정 기록"] --> S2["후보 찾기"] --> S3["걸러내기<br/>삭제 시험 · 추천 강도"] --> S4["보고서"] --> S5{{"추천 확인"}}
  S5 -->|할 것| S6{{"모양 정하기<br/>대화"}} --> S7["이슈 등록<br/>REFACTOR"]
  S5 -.->|하지 않음| S7D["기록해 둔 거절 커밋<br/>(있으면)"] --> S8(["끝"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

등록한 `REFACTOR` 이슈는 다음 마일스톤을 시작하기 전에 처리한다.

단계마다 하는 일과 끝난 상태는 [docs/issue-workflow/README.md](docs/issue-workflow/README.md) 와 [registration.md](docs/issue-workflow/registration.md), [structure-review.md](docs/issue-workflow/structure-review.md) 에, 멈추는 곳과 되돌아가는 길까지 그린 자세한 그림은 [docs/diagrams/](docs/diagrams/) 에 있다.

## 들어 있는 것

| 경로 | 내용 |
|---|---|
| `CLAUDE-snippet.md` | 저장소의 `CLAUDE.md` 가 `@CLAUDE-snippet.md` 로 가져오는 규칙. **프로젝트 설정 표**의 양식도 있다 |
| `docs/issue-workflow/README.md` | 이슈 처리 순서 (before → 분기 → after), 회고 |
| `docs/issue-workflow/registration.md` | 이슈 등록 순서, 되짚기, 초안 점검, 에픽·하위 이슈 양식 |
| `docs/issue-workflow/glossary.md` | 용어집: 항목 형식, 넣지 않는 것, 등록할 때 용어를 묻고 적는 때 |
| `docs/issue-workflow/decision-records.md` | 결정 기록: 언제 남기는지, 양식, 요청이 이전 결정과 어긋날 때 하는 일 |
| `docs/issue-workflow/brainstorming.md` | before 6단계: 이슈대로 진행해도 되는지 검증 |
| `docs/issue-workflow/categories.md` | 이슈 카테고리 일곱 개의 단계 |
| `docs/issue-workflow/code-rules.md` | 코드 규칙: 이슈가 새로 쓰거나 고치는 코드가 따르는 아홉 원칙. 설정 "코드 규칙"의 기본값 |
| `docs/issue-workflow/code-review.md` | 끝난 변경의 독립 검토, 검증, 반영, 그 뒤 바뀐 것의 확인 |
| `docs/issue-workflow/structure-review.md` | 구조 점검 순서, 후보를 찾는 기준, 보고서 양식 |
| `docs/diagrams/` | 처리, 등록, 구조 점검의 흐름 그림 (Mermaid. GitHub 과 대부분의 마크다운 편집기에서 그려진다) |
| `work_history/README.md` | 기록 파일 양식과 공통코드, 실수 문제집(`mistakes.md`)의 양식 |
| `scripts/project-status.sh` | GitHub 프로젝트에 상태와 날짜를 넣는 스크립트. 프로젝트는 `CLAUDE.md` 에 있는 설정의 "GitHub 프로젝트"에서 읽는다 |
| `scripts/work_history.sh` | 기록 파일을 만들고, 이력, 중단, 재개, 머리말 칸을 넣는 스크립트 |
| `scripts/issue-graph.sh` | 에픽의 하위 이슈와 막는 관계를, 함께 시작할 수 있는 묶음과 함께 HTML 그림으로 그려 등록에서 순서를 확인하게 하는 스크립트 |
| `scripts/tests/` | `work_history.sh`, `issue-graph.sh`, `project-status.sh` 의 테스트 (`scripts/tests/work_history.test.sh`, `scripts/tests/issue-graph.test.sh`, `scripts/tests/project-status.test.sh`). 복사하지 않아도 된다 |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | `/issue`, `/issue-new`, `/structure` 명령 |
| `CLAUDE.md`, `work_history/` 의 이슈 기록과 `mistakes.md` | 이 템플릿 저장소 자체의 설정, 기록, 실수 문제집. 복사하지 않는다 |

## 설치

1. **복사한다.** 아래 명령으로 `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md` 와 `work_history/README.md` 를 저장소 루트에 복사한다 (`.claude` 가 숨김 폴더이므로 함께 복사되는지 확인한다). 이 저장소의 `CLAUDE.md` 와 `work_history/` 의 이슈 기록, 실수 문제집(`mistakes.md`)은 복사하지 않는다.

   ```bash
   cp -R <이 폴더>/{docs,scripts,.claude,CLAUDE-snippet.md} <저장소>/
   mkdir -p <저장소>/work_history && cp <이 폴더>/work_history/README.md <저장소>/work_history/
   chmod +x <저장소>/scripts/project-status.sh <저장소>/scripts/work_history.sh <저장소>/scripts/issue-graph.sh
   ```

2. **`CLAUDE.md` 에서 가져온다.** 저장소의 `CLAUDE.md` 에 `@CLAUDE-snippet.md` 한 줄을 넣어 규칙을 가져온다. 그리고 `CLAUDE-snippet.md` 의 "이슈 워크플로우 설정" 절을 `CLAUDE.md` 로 옮겨 표의 `<...>` 를 채운다 (절 제목은 그대로 둔다). 워크플로우 문서는 프로젝트마다 다른 값을 모두 이 표에서 읽으므로, 다른 문서는 고치지 않아도 된다. 규칙을 붙여 넣지 않고 가져오므로, 템플릿을 업데이트할 때 `CLAUDE.md` 를 다시 맞추지 않아도 된다. 가져온 스니펫의 줄 수도 `CLAUDE.md` 분량 목표(`@` 로 가져오는 것과 `paths` 가 없는 `.claude/rules/` 파일을 모두 합쳐 200줄 이하. `CLAUDE-snippet.md` 의 "CLAUDE.md 분량" 참고)에 들어간다.

   ```markdown
   @CLAUDE-snippet.md

   `/issue`, `/issue-new`, `/structure` 스킬은 `allowed-tools` 로 워크플로우가 실행하는 `git`, `gh`, `scripts/` 명령만 허용하므로, 커밋, 푸시, PR 에서 권한을 묻지 않는다. "worktree 준비"와 "실행과 검사" 설정의 명령은 프로젝트마다 달라 들어 있지 않으니, 원하면 저장소 자체의 권한 설정에서 허용한다. 스킬의 권한은 다음 메시지를 보내면 끝나므로, 멈춘 곳에는 명령 뒤에 답을 붙여 답한다: `/issue <번호> <답>` (피드백, 질문의 답, merge 승인), 확인한 초안을 등록할 때는 `/issue-new publish`, 하위 이슈 순서를 확인하거나 바꿀 때는 `/issue-new order <답>`, 구조 점검에 답할 때는 `/structure <답>`.

   ### 이슈 워크플로우 설정

   워크플로우 문서는 프로젝트마다 다른 값을 이 표에서 읽는다. 가져온 스니펫의 같은 표는 자리표시다.

   | 항목 | 값 |
   |---|---|
   | 기본 브랜치 | `main` |
   | ... | ... |
   ```

3. **GitHub 프로젝트를 만든다.** 프로젝트 하나를 만들고 날짜 필드 네 개를 더한 뒤 저장소에 연결한다. 상태 필드(`Status`: Todo, In Progress, Done)는 새 프로젝트에 기본으로 있다.

   ```bash
   gh auth refresh -s project
   gh project create --owner <소유자> --title "<프로젝트 이름>"
   for name in 시작일 마감일 "실제 시작일" "실제 완료일"; do
     gh project field-create <프로젝트 번호> --owner <소유자> --name "$name" --data-type DATE
   done
   gh project link <프로젝트 번호> --owner <소유자> --repo <소유자>/<저장소>
   ```

   그다음 `CLAUDE.md` 에 있는 설정의 "GitHub 프로젝트"에 프로젝트 주소를 적는다: `https://github.com/users/<소유자>/projects/<번호>`, 조직의 프로젝트면 `https://github.com/orgs/<소유자>/projects/<번호>`. `scripts/project-status.sh` 는 프로젝트를 여기서 읽는다: 저장소 루트의 `CLAUDE.md` 에서(`CLAUDE.md` 가 가져오는 파일에서는 읽지 않는다) 프로젝트 주소가 있는 첫 "GitHub 프로젝트" 행을 쓴다. 그래서 프로젝트는 다른 곳에 적지 않는다. 그런 행이 없으면, 설정이 `없음` 일 때도, 스크립트는 GitHub 을 부르기 전에 종료 코드 2 로 멈추고 설정에 무엇을 적는지 알린다. 칸반보드(상태로 묶기), WBS(로드맵 보기: 시작일·마감일), 대시보드(인사이트) 화면은 GitHub 웹에서 보기를 더해 만든다.

4. **확인한다.** 아무 이슈 하나로 `scripts/project-status.sh <번호> todo 2026-01-01 2026-01-02` 를 돌려 프로젝트에 들어가는지 본다. 명령에 필요한 필드나 `Status` 선택지(Todo, In Progress, Done)가 프로젝트에 없으면, 스크립트는 찾지 못한 것과 프로젝트에 있는 것을 알리고 이슈를 프로젝트에 넣기 전에 멈춘다.

## 업데이트

이미 설치한 저장소에 이 템플릿의 변경을 받는다.

1. 설치 1단계의 복사 명령을 다시 돌린다. `docs`, `scripts`, `.claude`, `CLAUDE-snippet.md`, `work_history/README.md` 가 새것으로 바뀐다. `CLAUDE.md` 와 `work_history/` 의 이슈 기록, 실수 문제집(`mistakes.md`)은 건드리지 않는다.
2. 업데이트한 뒤에 GitHub 프로젝트에 관해 다시 채울 것은 없다: `scripts/project-status.sh` 맨 위에 채우던 값은 없어졌고, 스크립트는 설치 3단계대로 설정의 "GitHub 프로젝트"에서 프로젝트를 읽는다. 소유자와 번호를 거기에 채우던 때에 설치한 저장소는 설정에 프로젝트 주소가 적혀 있는지 한 번 확인하고, 다른 것이 적혀 있으면 주소를 적는다. GitHub 프로젝트를 쓰지 않으면 이 단계를 건너뛴다.
3. `git diff CLAUDE-snippet.md` 로 "이슈 워크플로우 설정" 표에 새 항목이 생겼는지 본다. 생겼으면 `CLAUDE.md` 의 표에 그 항목을 더해 채운다 (예: "worktree 준비": 새 worktree 를 준비하는 명령, 항목이 없으면 `없음` 으로 읽는다. "결정 기록": 결정 기록을 두는 폴더, 항목이 없으면 `없음` 으로 읽는다. "그림 도구": 등록에서 하위 이슈 순서를 그리는 도구, 스크립트의 HTML 을 그대로 쓰면 `없음`). "코드 규칙" 행은 새 항목이 아니지만 이제 기본값이 `docs/issue-workflow/code-rules.md` 를 가리킨다: 전에 설치한 저장소는 설정의 "코드 규칙"에 자기 규칙과 나란히 이 문서를 더한다. 자기 규칙이 먼저다.
4. `CLAUDE.md` 에 스니펫을 붙여 넣어 설치한 저장소는 한 번만 바꾼다: 붙여 넣은 규칙을 지우고 `@CLAUDE-snippet.md` 한 줄을 넣는다. 채운 설정 표는 남긴다.

## 쓰지 않아도 되는 것

- **GitHub 프로젝트**: 설정 표의 "GitHub 프로젝트"를 `없음` 으로 두면 `project-status.sh` 를 부르는 단계를 건너뛴다.
- **마일스톤**: 설정 표의 "마일스톤"을 `없음` 으로 두면 마일스톤을 붙이지 않는다.
- **추가 리뷰 도구**: 설정 표의 "코드 리뷰 도구"에 적은 도구만 쓴다. 기본은 Claude Code 서브에이전트 하나다.

## 요구하는 것

- `gh` 2.80 이상 (`--parent`, `--blocked-by`, `blockedBy` 필드를 쓴다), `jq`, `git`
- `gh auth` 에 `project` 범위 (설정의 "GitHub 프로젝트"를 `없음` 으로 두면 필요 없다)
- `bash`, `awk`, `date` (macOS 와 Linux 에 기본으로 있다)

저장소의 언어나 프레임워크와는 상관없다. 스크립트는 셸과 위 명령만 쓰므로, 어떤 언어의 저장소에 복사해도 같은 방식으로 돈다. 이 템플릿에 더하는 도구도 특정 언어의 런타임에 기대지 않는다.
