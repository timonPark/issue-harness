# #11 내놓는 것을 브레인스토밍에서 리뷰와 after 1 까지 따라가기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/11 |
| 브랜치 | issue/11-follow-outputs |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:25 |
| 완료 시간 | 2026-12-13 00:27 |
| PR | https://github.com/timonPark/issue-harness/pull/20 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:26 | after 3. PR 확인 대기 | 2026-12-13 00:27 |

## 이력

### 2026-12-13 00:25 before 1. 이슈 식별자 받기

#11. 앞서 정한 순서(#4 다음 #11)대로, 사용자가 #4 머지를 승인했다.

### 2026-12-13 00:25 before 2. 이슈 읽기

제목 "내놓는 것을 브레인스토밍에서 리뷰와 after 1 까지 따라가기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 부모 에픽 #6.

### 2026-12-13 00:25 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/11-follow-outputs 를 만들었다.

### 2026-12-13 00:25 before 4. 체크아웃

git branch --show-current → issue/11-follow-outputs

### 2026-12-13 00:25 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:25 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/brainstorming.md 순서 6번, docs/issue-workflow/code-review.md 본보기 "볼 것", docs/issue-workflow/README.md after 1단계, registration.md 하위 이슈 양식의 "주고받는 것".

되짚기: 이슈가 내놓기로 한 것을 처리 끝까지 따라가 확인하고, 그것을 받는 열린 이슈와 어긋나는 것을 리뷰에서 잡고, 지우거나 바꾼 이름이 안내 문서에 남는 것을 막는다.

어긋남: 없음. 옛 이름을 찾는 곳은 `CLAUDE.md` 와 설정의 "먼저 읽을 문서"로, 특정 경로를 적지 않는다. 6번의 "네 가지"는 그대로 넷이다 (만들 것 안에 옮겨 적기를 넣음).

여쭐 것: 없음.

- 만들 것: brainstorming.md 6번 "만들 것"에 내놓는 것 옮겨 적기, code-review.md "볼 것" 5번, README.md after 1단계의 하는 일·끝난 상태. 이 이슈가 내놓는 것: 없음 (이슈의 "주고받는 것").
- 만들지 않을 것: 하위 이슈 양식의 "주고받는 것" 절 변경(범위 밖).
- 완료 기준: 이슈의 네 줄. 확인은 grep -n "내놓는 것" 세 문서.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:25 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:25 before 8. 과거 기록 확인

0004-review-no-tests.md (같은 code-review.md 본보기를 고침). 0003, 0007, 0009, 0010 도 워크플로우 문서 변경. 같은 절차.

### 2026-12-13 00:25 before 9. 플랜 작성

1. brainstorming.md 6번 → 확인: grep
2. code-review.md 볼 것 5번 → 확인: grep
3. README.md after 1단계 → 확인: grep, 끝난 상태에 옛 이름·내놓는 것
4. 실행과 검사

### 2026-12-13 00:25 DOCS 1. 문서 작성

- brainstorming.md 19행: 만들 것에 "주고받는 것"의 내놓는 것을 하나씩 옮겨 적기 (after 1단계가 확인).
- code-review.md 26행: 볼 것 5번, 내놓는 것이 받는 열린 이슈(gh issue list)의 쓰는 방식과 어긋나는가.
- README.md 83행: after 1단계에 옛 이름을 CLAUDE.md 와 설정의 "먼저 읽을 문서"에서 찾아 고치기, 내놓는 것 확인. 끝난 상태 "모두 통과했고, 옛 이름이 문서에 남아 있지 않으며, 내놓는 것이 모두 있다".
- 확인: grep -n "내놓는 것" 세 문서 → 19, 26, 83행.

### 2026-12-13 00:25 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 없음 (이슈의 주고받는 것).

### 2026-12-13 00:26 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/20

### 2026-12-13 00:27 after 3. PR 확인

사용자가 "네 머지하세요"로 승인했다.

### 2026-12-13 00:27 after 4. 머지

pr view 20 → MERGEABLE. gh pr merge 20 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:27 after 5. 회고

없음.

### 2026-12-13 00:27 after 6. 최종 기록

PR #20 머지. 브레인스토밍의 내놓는 것 옮겨 적기, 리뷰 볼 것 5번, after 1단계의 옛 이름·내놓는 것 확인이 main 에 들어갔다.
