# #8 바깥 의존이 있는 FEAT 는 PR 전에 실제로 확인하기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/8 |
| 브랜치 | issue/8-real-check |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:34 |
| 완료 시간 | 2026-12-13 00:36 |
| PR | https://github.com/timonPark/issue-harness/pull/24 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:35 | after 3. PR 확인 대기 | 2026-12-13 00:36 |

## 이력

### 2026-12-13 00:35 before 1. 이슈 식별자 받기

#8. #12 다음 마지막 이슈로 #8 을 진행한다고 알렸고 사용자가 "네 머지해주세요"로 답했다.

### 2026-12-13 00:35 before 2. 이슈 읽기

제목 "바깥 의존이 있는 FEAT 는 PR 전에 실제로 확인하기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 부모 에픽 #6.

### 2026-12-13 00:35 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/8-real-check 를 만들었다.

### 2026-12-13 00:35 before 4. 체크아웃

git branch --show-current → issue/8-real-check

### 2026-12-13 00:35 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:35 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/categories.md FEAT, docs/issue-workflow/README.md 의 PR 본문 규칙, docs/diagrams/issue-workflow.md 의 FEAT 칸, README.md 의 처리 그림, registration.md 자르는 규칙 7번, CLAUDE-snippet.md 설정 표의 "되돌릴 수 없는 동작".

되짚기: 바깥 의존을 가짜로만 확인하고 "확인하지 못함"으로 PR 을 올려 사용자가 결함을 찾는 일을 막는다.

어긋남: 이슈는 되돌릴 수 없는 동작에 "시험 환경, 먼저 여쭙기"를 말하지만, 지금 문서에는 "먼저 여쭙기" 규칙이 없다(설정 표는 "시험 환경에서 먼저 확인할 동작", registration 7번은 시험 환경 이슈로 나눔). 이슈의 말대로 "시험 환경에서 먼저 확인하고, 실제 환경에서 돌리기 전에는 여쭌다"를 이 단계에 적는다. 이 경우에만 생기는 멈춤이라 네 곳에는 넣지 않는다. FEAT 단계 번호(3~5 → 4~6)를 가리키는 다른 문서는 없다(grep). 그림의 FEAT 칸과 README 의 처리 그림 FEAT 칸을 맞춘다.

여쭐 것: 없음.

- 만들 것: categories.md FEAT 3단계 "실제 확인"(가짜로 대신 불가, 확인하지 못함 불가, 되돌릴 수 없는 동작, 치우기, 바깥 의존 없으면 건너뜀), README.md(docs) PR 본문 "작동한다는 증거"의 예외, docs/diagrams FEAT 칸, README.md 그림 FEAT 칸. 내놓는 것: 없음.
- 만들지 않을 것: 준비물을 브레인스토밍에서 미리 부탁하기, FIX·REFACTOR 에 같은 단계(범위 밖).
- 완료 기준: 이슈 네 줄.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:35 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:35 before 8. 과거 기록 확인

0007-merge-wait.md (그림과 after 규칙을 함께 고침), 0009-list-first.md (흐름 변경으로 README 그림까지 고침). 같은 절차.

### 2026-12-13 00:35 before 9. 플랜 작성

1. categories.md FEAT 에 3단계 실제 확인, 뒤 단계 번호 4~6 → 확인: 절을 읽음, grep "Aside\|Claude" 0건
2. docs/issue-workflow/README.md PR 본문 작동 증거 예외 → 확인: grep
3. docs/diagrams FEAT 칸, README.md 그림 FEAT 칸 → 확인: grep "실제 확인"
4. 실행과 검사

### 2026-12-13 00:35 DOCS 1. 문서 작성

- categories.md FEAT 3단계 "실제 확인": 실제 의존으로 확인 방법대로 끝까지, 가짜로 대신·"확인하지 못함" 불가, 되돌릴 수 없는 동작은 시험 환경 먼저·실제 전 여쭙기, 계정·데이터 치우기·사용자 것 쓰지 않기, 바깥 의존 없으면 건너뛰고 "바깥 의존 없음" 기록. 코드 리뷰·검증·반영은 4~6.
- docs/issue-workflow/README.md 114행: 작동 증거 설명에 "FEAT 의 실제 확인은 확인하지 못함으로 넘길 수 없다".
- docs/diagrams/issue-workflow.md 25행: TDD → 검사 → 실제 확인 → 리뷰 → 검증 → 반영. README.md 50행: FEAT TDD → 실제 확인.
- 확인: grep "Aside\|Claude" categories.md → 0.

### 2026-12-13 00:35 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음 (FEAT 단계 번호를 가리키는 문서 없음). 내놓는 것: 없음.

### 2026-12-13 00:35 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/24

### 2026-12-13 00:36 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:36 after 4. 머지

pr view 24 → MERGEABLE. gh pr merge 24 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:36 after 5. 회고

없음.

올리지 않는 것:
- 이슈 본문이 문서에 없는 규칙("되돌릴 수 없는 동작은 먼저 여쭙기")을 있는 것처럼 적었다: 이미 막는다. 초안 점검 6번 "값은 문서에 있는 그대로 옮긴다"를 등록 때 지키지 않은 내 실수다.

### 2026-12-13 00:36 after 6. 최종 기록

PR #24 머지. FEAT 3단계 실제 확인, PR 본문 작동 증거의 예외, 그림 두 곳의 FEAT 칸이 main 에 들어갔다.
