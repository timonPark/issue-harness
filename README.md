# Issue Harness

> **Claude Code 를 위한 이슈 기반 개발 하네스.**
> 이슈 하나를 등록부터 구현, 리뷰, 머지, 회고까지 정해진 절차로 처리하게 묶는다. 어떤 언어의 저장소에나 복사해서 붙인다.

같은 모델이라도 이 하네스를 씌우면 매번 같은 방식으로 일하고, 한 일이 모두 기록으로 남는다.

- **사람은 정해진 곳에서만 결정한다**: 사용자만 정할 수 있는 질문, 버그 재현, 완료 확인, PR 확인. 나머지는 하네스가 이어서 진행한다.
- **모든 단계가 기록된다**: 이슈마다 `work_history/` 파일 하나에 한 일, 근거, 멈춘 시간이 쌓인다. 끊겨도 이어서 한다.
- **AI 의 리뷰도 검증한다**: 리뷰 지적은 사실인지 확인한 것만 반영하고, 더한 테스트는 실제로 실패할 수 있는지 본다.
- **하네스가 스스로 나아진다**: 이슈마다 회고로 일하는 환경을 고치고, 마일스톤마다 구조 점검으로 코드 구조를 다듬는다.
- **언어와 상관없다**: 마크다운 문서와 셸 스크립트뿐이다. 프로젝트마다 다른 값은 설정 표 하나에 채운다.

## 명령

- `/issue-new <상황 또는 파일>`: 요청을 **에픽** 하나와 **하위 이슈**들로 나눠 GitHub 에 등록한다.
- `/issue <번호>`: 하위 이슈 하나를 **before → 분기 → after** 순서로 처리한다. 브랜치를 만들고, 구현하고, 리뷰하고, PR 을 올리고, 머지하고, 회고한다.
- `/structure`: 코드 전체를 훑어 **깊게 만들 후보**를 찾아 보고서로 보여 준다. 코드는 고치지 않는다. 마일스톤을 마칠 때도 함께 돌린다.

진행 상황은 이슈마다 `work_history/` 의 기록 파일 하나에 쌓이고(`scripts/work_history.sh` 로 만들고 고친다), GitHub 프로젝트(칸반보드, WBS, 대시보드)에 상태와 날짜가 들어간다.

## 워크플로우

### 이슈 등록: `/issue-new`

```mermaid
flowchart LR
  IN(["상황 또는 파일"]) --> R1["입력 읽기"] --> R2["살피기"] --> R3["되짚기"]
  R3 --> R4["에픽 초안"] --> R5["하위 이슈 초안"] --> R5L{{"목록 확인<br/>(둘 이상일 때)"}} --> R6["초안 점검"]
  R6 --> R7{{"사용자 확인"}}
  R7 -->|고칠 의견| R4
  R7 -->|등록해도 됨| R8["발행"] --> R9["프로젝트 등록"] --> R10(["알림"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class R5L,R7 wait
```

### 이슈 처리: `/issue <번호>`

```mermaid
flowchart TD
  START(["/issue 번호"]) --> BEFORE

  subgraph BEFORE["before (공통)"]
    direction LR
    B1["이슈 읽기"] --> B2["브랜치"] --> B3["기록 생성 · 진행 표시"] --> B4["브레인스토밍"] --> B5["카테고리 확정"] --> B6["과거 기록 확인"] --> B7["플랜"]
  end

  BEFORE --> CAT{"공통코드 하나"}
  CAT --> FEAT["FEAT<br/>TDD → 실제 확인"]
  CAT --> FIX["FIX<br/>재현 대기 → 수정"]
  CAT --> REF["REFACTOR<br/>리팩토링"]
  CAT --> DATA["DATA<br/>패치 → 완료 확인"]
  CAT --> DOCS["DOCS<br/>문서 작성"]
  CAT --> CHORE["CHORE<br/>환경설정"]
  CAT --> RES["RESEARCH<br/>조사 → 완료 확인"]
  FEAT & FIX & REF --> REVIEW["코드 리뷰 → 검증 → 반영"]
  REVIEW & DATA & DOCS & CHORE & RES --> AFTER

  subgraph AFTER["after (공통)"]
    direction LR
    A1["테스트·검사"] --> A2["커밋 · PR"] --> A3{{"PR 확인"}} --> A4["머지"] --> A5["회고"] --> A6["최종 기록"] --> A7["이슈 닫기"] --> A8["브랜치 정리"]
  end

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class A3 wait
```

사용자를 기다리며 멈추는 곳은 넷이다: 브레인스토밍에서 사용자만 정할 수 있는 것이 나왔을 때, `FIX` 의 버그 재현, `DATA`·`RESEARCH` 의 완료 확인(사용자가 직접 한 일이 있었던 `CHORE` 도), PR 확인. 그 밖의 구간은 이어서 진행한다.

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
  S1["읽기<br/>코드 전체와 git log"] --> S2["후보 찾기"] --> S3["걸러내기<br/>삭제 시험 · 추천 강도"] --> S4["보고서"] --> S5{{"후보 선택"}}
  S5 -->|고름| S6{{"모양 정하기<br/>대화"}} --> S7["이슈 등록<br/>REFACTOR"]
  S5 -.->|고르지 않음| S8(["끝"])

  classDef wait fill:#fff3cd,stroke:#d39e00,color:#5c4400
  class S5,S6 wait
```

등록한 `REFACTOR` 이슈는 다음 마일스톤을 시작하기 전에 처리한다.

단계마다 하는 일과 끝난 상태는 [docs/issue-workflow/README.md](docs/issue-workflow/README.md) 와 [registration.md](docs/issue-workflow/registration.md), [structure-review.md](docs/issue-workflow/structure-review.md) 에, 멈추는 곳과 되돌아가는 길까지 그린 자세한 그림은 [docs/diagrams/](docs/diagrams/) 에 있다.

## 들어 있는 것

| 경로 | 내용 |
|---|---|
| `CLAUDE-snippet.md` | 저장소의 `CLAUDE.md` 에 붙여 넣을 부분. 원칙과 **프로젝트 설정 표**가 있다 |
| `docs/issue-workflow/README.md` | 이슈 처리 순서 (before → 분기 → after), 회고 |
| `docs/issue-workflow/registration.md` | 이슈 등록 순서, 되짚기, 초안 점검, 에픽·하위 이슈 양식 |
| `docs/issue-workflow/brainstorming.md` | before 6단계: 이슈대로 진행해도 되는지 검증 |
| `docs/issue-workflow/categories.md` | 이슈 카테고리 일곱 개의 단계 |
| `docs/issue-workflow/code-review.md` | 코드 리뷰, 리뷰 검증, 반영 |
| `docs/issue-workflow/structure-review.md` | 구조 점검 순서, 후보를 찾는 기준, 보고서 양식 |
| `docs/diagrams/` | 처리, 등록, 구조 점검의 흐름 그림 (Mermaid. GitHub 과 대부분의 마크다운 편집기에서 그려진다) |
| `work_history/README.md` | 기록 파일 양식과 공통코드 |
| `scripts/project-status.sh` | GitHub 프로젝트에 상태와 날짜를 넣는 스크립트 |
| `scripts/work_history.sh` | 기록 파일을 만들고, 이력, 중단, 재개, 머리말 칸을 넣는 스크립트 |
| `scripts/tests/` | `work_history.sh` 의 테스트 (`scripts/tests/work_history.test.sh`). 복사하지 않아도 된다 |
| `.claude/skills/issue/`, `.claude/skills/issue-new/`, `.claude/skills/structure/` | `/issue`, `/issue-new`, `/structure` 명령 |
| `CLAUDE.md`, `work_history/` 의 이슈 기록 | 이 템플릿 저장소 자체의 설정과 기록. 복사하지 않는다 |

## 설치

1. **복사한다.** 아래 명령으로 `docs`, `scripts`, `.claude` 와 `work_history/README.md` 를 저장소 루트에 복사한다 (`.claude` 가 숨김 폴더이므로 함께 복사되는지 확인한다). 이 저장소의 `CLAUDE.md` 와 `work_history/` 의 이슈 기록은 복사하지 않는다.

   ```bash
   cp -R <이 폴더>/{docs,scripts,.claude} <저장소>/
   mkdir -p <저장소>/work_history && cp <이 폴더>/work_history/README.md <저장소>/work_history/
   chmod +x <저장소>/scripts/project-status.sh <저장소>/scripts/work_history.sh
   ```

2. **`CLAUDE.md` 에 붙인다.** `CLAUDE-snippet.md` 의 내용을 저장소의 `CLAUDE.md` 에 붙이고, "이슈 워크플로우 설정" 표의 `<...>` 를 채운다. 워크플로우 문서는 프로젝트마다 다른 값을 모두 이 표에서 읽으므로, 다른 문서는 고치지 않아도 된다.

3. **GitHub 프로젝트를 만든다.** 프로젝트 하나를 만들고 날짜 필드 네 개를 더한 뒤 저장소에 연결한다. 상태 필드(`Status`: Todo, In Progress, Done)는 새 프로젝트에 기본으로 있다.

   ```bash
   gh auth refresh -s project
   gh project create --owner <소유자> --title "<프로젝트 이름>"
   for name in 시작일 마감일 "실제 시작일" "실제 완료일"; do
     gh project field-create <프로젝트 번호> --owner <소유자> --name "$name" --data-type DATE
   done
   gh project link <프로젝트 번호> --owner <소유자> --repo <소유자>/<저장소>
   ```

   그다음 `scripts/project-status.sh` 맨 위의 `OWNER` 와 `PROJECT_NUMBER` 를 채운다. 칸반보드(상태로 묶기), WBS(로드맵 보기: 시작일·마감일), 대시보드(인사이트) 화면은 GitHub 웹에서 보기를 더해 만든다.

4. **확인한다.** 아무 이슈 하나로 `scripts/project-status.sh <번호> todo 2026-01-01 2026-01-02` 를 돌려 프로젝트에 들어가는지 본다.

## 쓰지 않아도 되는 것

- **GitHub 프로젝트**: 설정 표의 "GitHub 프로젝트"를 `없음` 으로 두면 `project-status.sh` 를 부르는 단계를 건너뛴다.
- **마일스톤**: 설정 표의 "마일스톤"을 `없음` 으로 두면 마일스톤을 붙이지 않는다.
- **추가 리뷰 도구**: 설정 표의 "코드 리뷰 도구"에 적은 도구만 쓴다. 기본은 Claude Code 서브에이전트 하나다.

## 요구하는 것

- `gh` 2.80 이상 (`--parent`, `--blocked-by`, `blockedBy` 필드를 쓴다), `jq`, `git`
- `gh auth` 에 `project` 범위 (설정의 "GitHub 프로젝트"를 `없음` 으로 두면 필요 없다)
- `bash`, `awk`, `date` (macOS 와 Linux 에 기본으로 있다)

저장소의 언어나 프레임워크와는 상관없다. 스크립트는 셸과 위 명령만 쓰므로, 어떤 언어의 저장소에 복사해도 같은 방식으로 돈다. 이 템플릿에 더하는 도구도 특정 언어의 런타임에 기대지 않는다.
