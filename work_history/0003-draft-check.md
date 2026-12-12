# #3 초안 점검에 '조사 전의 값을 적지 않았는가' 더하기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/3 |
| 브랜치 | issue/3-draft-check |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:18 |
| 완료 시간 | 2026-12-13 00:20 |
| PR | https://github.com/timonPark/issue-harness/pull/17 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:18 | after 3. PR 확인 대기 | 2026-12-13 00:20 |

## 이력

### 2026-12-13 00:18 before 1. 이슈 식별자 받기

#3. 사용자가 "네"로 #10 다음 #3 진행을 지시했다.

### 2026-12-13 00:18 before 2. 이슈 읽기

제목 "초안 점검에 '조사 전의 값을 적지 않았는가' 더하기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 부모 에픽 #1. #9 를 막는다.

### 2026-12-13 00:18 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/3-draft-check 를 만들었다.

### 2026-12-13 00:18 before 4. 체크아웃

git branch --show-current → issue/3-draft-check

### 2026-12-13 00:18 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:18 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/registration.md 의 자르는 규칙, 초안 점검(1~8), 처음 보는 눈. #9 본문(초안 점검의 다음 번호를 #3 의 9번 다음으로 정함). 초안 점검의 개수("여덟" 등)를 적은 곳은 docs/diagrams 와 skills 에 없다.

되짚기: RESEARCH 가 막는 이슈에 조사로 확인할 값을 미리 적어 틀린 사실이 이슈에 남는 일을 막는다.

어긋남: 없음. 자르는 규칙 4번("확인하지 못한 사실에 기대는 이슈는 RESEARCH 가 막는다")과 이어지는 점검이다.

여쭐 것: 없음.

- 만들 것: 초안 점검 9번 "조사 전의 값을 적지 않았는가". 내놓는 것: 9번이라는 번호 (#9 가 다음 번호로 쓴다).
- 만들지 않을 것: "처음 보는 눈" 변경(범위 밖).
- 완료 기준: grep -n "조사 전의 값" docs/issue-workflow/registration.md 가 9번을 보여 준다.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:18 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:18 before 8. 과거 기록 확인

0007, 0010 (DOCS, 워크플로우 문서에 규칙 한 줄을 더한 일). 같은 절차: 문서 고치기 → grep 확인 → 실행과 검사.

### 2026-12-13 00:18 before 9. 플랜 작성

1. 초안 점검 8번 다음에 9번 더하기 → 확인: grep -n "조사 전의 값"
2. 실행과 검사

### 2026-12-13 00:18 DOCS 1. 문서 작성

docs/issue-workflow/registration.md 초안 점검 8번 다음에 9번 "조사 전의 값을 적지 않았는가"를 더했다. 확인: grep -n "조사 전의 값" → 89행.

### 2026-12-13 00:18 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.

### 2026-12-13 00:18 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/17

### 2026-12-13 00:20 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:20 after 4. 머지

pr view 17 → MERGEABLE. gh pr merge 17 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:20 after 5. 회고

없음.

### 2026-12-13 00:20 after 6. 최종 기록

PR #17 머지. 초안 점검 9번 "조사 전의 값을 적지 않았는가"가 main 에 들어갔다.
