# #7 머지는 MERGEABLE 을 기다린 뒤, 정리는 MERGED 를 확인한 뒤에 하기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/7 |
| 브랜치 | issue/7-merge-wait |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-12 21:45 |
| 완료 시간 | 2026-12-13 00:15 |
| PR | https://github.com/timonPark/issue-harness/pull/15 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-12 21:46 | after 3. PR 확인 대기 | 2026-12-13 00:15 |

## 이력

### 2026-12-12 21:45 before 1. 이슈 식별자 받기

#7. 사용자가 앞서 정한 순서(#13 다음 #7)대로 진행한다.

### 2026-12-12 21:45 before 2. 이슈 읽기

제목 "머지는 MERGEABLE 을 기다린 뒤, 정리는 MERGED 를 확인한 뒤에 하기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 부모 에픽 #6.

### 2026-12-12 21:45 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/7-merge-wait 를 만들었다.

### 2026-12-12 21:45 before 4. 체크아웃

git branch --show-current → issue/7-merge-wait

### 2026-12-12 21:45 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-12 21:46 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/README.md after 절, docs/diagrams/issue-workflow.md, CLAUDE-snippet.md, README.md. MERGEABLE·MERGED 를 말하는 곳은 아직 없다 (grep 0건).

되짚기: 푸시 직후 머지가 "Base branch was modified" 로 실패하는 것을 막고, 머지가 실패했는데 이슈가 닫히고 브랜치가 지워지는 것을 막는다.

어긋남: 없음. `CONFLICTING` 으로 멈추는 것은 before 2 의 "막는 이슈가 열림"처럼 이상 상황의 멈춤이라, 사용자를 기다리는 네 곳에는 넣지 않는다. 그림에는 before 의 HALT 처럼 점선으로 넣는다. `mergeable` 은 GitHub 이 계산 중이면 `UNKNOWN` 이므로, 기다리는 것은 `UNKNOWN` 일 때 다시 보는 것이다.

여쭐 것: 없음.

- 만들 것: docs/issue-workflow/README.md after 4단계의 하는 일·끝난 상태, after 규칙 목록에 한 줄, docs/diagrams/issue-workflow.md 에 A4 의 CONFLICTING 멈춤. 내놓는 것: 없음.
- 만들지 않을 것: 머지 실패 시 같은 명령을 다시 돌리라는 안내(범위 밖), 스크립트.
- 완료 기준: 이슈의 완료 기준 세 줄. 확인은 `grep -n "MERGEABLE\|MERGED" docs/issue-workflow/README.md`.
- 이슈 카테고리: DOCS.

### 2026-12-12 21:46 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-12 21:46 before 8. 과거 기록 확인

work_history/0013-claude-settings.md (CHORE). 겹치는 DOCS 기록 없음. 0013 의 after 4 에서 머지 뒤 상태(MERGED)를 확인하고 정리를 따로 돌렸는데, 이번 규칙과 같은 방식이다.

### 2026-12-12 21:46 before 9. 플랜 작성

1. after 4단계의 하는 일과 끝난 상태 고치기 → 확인: grep 이 4단계 줄을 보여 준다
2. after 규칙 목록에 "7~9단계는 MERGED 확인 뒤, 한 명령 줄로 잇지 않는다" 더하기 → 확인: grep 이 규칙 줄을 보여 준다
3. 그림의 A4 에 CONFLICTING 멈춤 더하기 → 확인: HALT 로 가는 점선이 있다
4. 실행과 검사

### 2026-12-12 21:46 DOCS 1. 문서 작성

- docs/issue-workflow/README.md after 4단계: 중단 기록 푸시 뒤 `mergeable` 이 `MERGEABLE` 이 될 때까지 기다림(`UNKNOWN` 이면 다시 봄), `CONFLICTING` 이면 멈춰 알림. 끝난 상태는 `state` 가 `MERGED`.
- after 규칙 목록: 7~9단계는 `MERGED` 확인 뒤에만, 머지와 정리를 한 명령 줄로 잇지 않는다.
- docs/diagrams/issue-workflow.md: `A4 -. "CONFLICTING" .-> HALT`.
- 확인: grep -n "MERGEABLE\|MERGED" → 86행(4단계), 116행(규칙). grep CONFLICTING 그림 → 43행.

### 2026-12-12 21:46 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.

### 2026-12-12 21:46 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/15

### 2026-12-13 00:15 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:15 after 4. 머지

pr view 15 → MERGEABLE (첫 확인에서 바로). gh pr merge 15 --squash 뒤 state → MERGED. 이번 이슈가 만든 규칙대로 머지와 정리를 따로 돌렸다.

### 2026-12-13 00:15 after 5. 회고

없음.

- 멈춘 곳은 PR 확인 한 번이고, 명령을 고쳐 다시 돌린 일이 없었다.

### 2026-12-13 00:15 after 6. 최종 기록

PR #15 머지. after 4단계의 MERGEABLE 대기·MERGED 확인, 정리 규칙, 그림의 CONFLICTING 멈춤이 main 에 들어갔다.
