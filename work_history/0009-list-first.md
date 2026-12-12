# #9 하위 이슈 목록부터 확인받기, 범위를 좁히는 결정은 여쭙기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/9 |
| 브랜치 | issue/9-list-first |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:21 |
| 완료 시간 | 2026-12-13 00:23 |
| PR | https://github.com/timonPark/issue-harness/pull/18 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:22 | after 3. PR 확인 대기 | 2026-12-13 00:23 |

## 이력

### 2026-12-13 00:21 before 1. 이슈 식별자 받기

#9. #3 을 마친 뒤 바로 넘어가기로 한 순서(사용자 "네 머지해주세요").

### 2026-12-13 00:21 before 2. 이슈 읽기

제목 "하위 이슈 목록부터 확인받기, 범위를 좁히는 결정은 여쭙기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 #3 CLOSED, 댓글 없음, 부모 에픽 #6.

### 2026-12-13 00:21 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/9-list-first 를 만들었다.

### 2026-12-13 00:21 before 4. 체크아웃

git branch --show-current → issue/9-list-first

### 2026-12-13 00:21 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:21 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/registration.md (원칙, 순서, 초안 점검, 에픽 양식), docs/diagrams/issue-registration.md, .claude/skills/issue-new/SKILL.md, README.md 의 등록 그림, CLAUDE-snippet.md 의 등록 요약.

되짚기: 하위 이슈가 여럿일 때 사용자가 자른 모양을 늦게 보는 일, 구현 쪽이 범위를 좁히거나 사용자의 예를 범위로 적는 일, 에픽 밖에도 걸리는 규칙이 에픽에만 묻히는 일을 막는다.

어긋남: 목록 확인은 등록에서 사용자를 기다리는 새 곳이다. 코드 규칙("흐름이 바뀌면 그림, README, CLAUDE-snippet 요약을 함께 고친다")에 따라 이슈가 적은 그림 외에 README 의 등록 그림, CLAUDE-snippet 의 등록 요약, issue-new 스킬의 멈춤 안내도 고친다. 순서 절 마지막 줄("좋다고 한 것은 그때 보여 준 것까지")과 "7단계를 대신하지 않는다"는 같은 뜻이라 부딪치지 않는다.

여쭐 것: 없음.

- 만들 것: 순서 절 규칙 한 줄(목록 먼저, 하나면 건너뜀, 7단계를 대신하지 않음), 원칙 두 줄, 초안 점검 10번 "요구사항보다 좁힌 곳이 없는가", 등록 그림의 목록 확인 대기, README 등록 그림·CLAUDE-snippet 요약·issue-new 스킬. 받는 것: #3 의 9번(main 에 있음 확인).
- 만들지 않을 것: 7단계 사용자 확인의 내용 변경(범위 밖).
- 완료 기준: 이슈의 네 줄. 확인은 grep -n "목록을 먼저\|좁힌 곳" docs/issue-workflow/registration.md.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:21 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:21 before 8. 과거 기록 확인

0003-draft-check.md (초안 점검 9번을 더함. 이번 10번이 그 다음). 0007, 0010 도 워크플로우 문서 변경. 같은 절차를 따른다.

### 2026-12-13 00:21 before 9. 플랜 작성

1. registration.md 원칙 두 줄, 순서 규칙 한 줄, 초안 점검 10번 → 확인: grep -n "목록을 먼저\|좁힌 곳"
2. docs/diagrams/issue-registration.md 에 목록 확인 대기 → 확인: 노란 칸에 들어 있다
3. README 등록 그림, CLAUDE-snippet 요약, issue-new 스킬 → 확인: grep "목록"
4. 실행과 검사

### 2026-12-13 00:22 DOCS 1. 문서 작성

- registration.md 원칙 "에픽은 결정의 기록이다": 범위를 좁히는 결정은 여쭌다·사용자의 예는 범위가 아니다, 에픽 밖에도 걸리는 규칙은 발행할 때 먼저 읽을 문서나 CLAUDE.md 에 넣는다 (두 줄).
- registration.md 순서 규칙: 5단계에서 둘 이상이면 본문 전에 목록 확인, 7단계를 대신하지 않음, 하나면 건너뜀 (55행).
- registration.md 초안 점검 10번 "요구사항보다 좁힌 곳이 없는가" (93행).
- docs/diagrams/issue-registration.md: R5 → LIST(목록 확인 대기, 노란 칸) → 하위 이슈 본문 → R6. 하나면 바로 본문.
- README.md 등록 그림에 R5L(목록 확인, 노란 칸), CLAUDE-snippet.md 등록 요약, .claude/skills/issue-new/SKILL.md 3번에 목록 확인 멈춤.
- 확인: grep -n "목록을 먼저\|좁힌 곳" → 55행, 93행.

### 2026-12-13 00:22 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.

### 2026-12-13 00:22 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/18

### 2026-12-13 00:23 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:23 after 4. 머지

pr view 18 → MERGEABLE. gh pr merge 18 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:23 after 5. 회고

없음.

올리지 않는 것:
- 기록 파일의 제목을 이슈 제목과 다르게 지어 적었다가 sed 로 고쳤다: 내 실수. 이슈 제목은 before 2 에서 이미 읽었다.

### 2026-12-13 00:23 after 6. 최종 기록

PR #18 머지. 등록의 목록 먼저 확인, 범위 좁히기 원칙 두 줄, 초안 점검 10번, 그림·요약·스킬 변경이 main 에 들어갔다.
