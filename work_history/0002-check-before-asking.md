# #2 여쭙기 전에 문서로 답이 나오는지, 직접 확인할 수 있는지 먼저 보기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/2 |
| 브랜치 | issue/2-check-before-asking |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:27 |
| 완료 시간 | 2026-12-13 00:29 |
| PR | https://github.com/timonPark/issue-harness/pull/21 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:28 | after 3. PR 확인 대기 | 2026-12-13 00:29 |

## 이력

### 2026-12-13 00:28 before 1. 이슈 식별자 받기

#2. 남은 네 이슈는 순서 상관없음, 번호 순서로 #2 부터 진행한다고 알렸고 사용자가 "네 머지하세요"로 답했다.

### 2026-12-13 00:28 before 2. 이슈 읽기

제목 "여쭙기 전에 문서로 답이 나오는지, 직접 확인할 수 있는지 먼저 보기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 부모 에픽 #1. 댓글 1개: #6 에서 합친 범위(브레인스토밍 4번에 구현 세부는 여쭙지 않고 결과만 알린다)와 완료 기준 한 줄 추가.

### 2026-12-13 00:28 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/2-check-before-asking 을 만들었다.

### 2026-12-13 00:28 before 4. 체크아웃

git branch --show-current → issue/2-check-before-asking

### 2026-12-13 00:28 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:28 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/brainstorming.md 4·5번, docs/issue-workflow/categories.md RESEARCH, 이슈 댓글.

되짚기: 문서로 답이 나오거나 직접 확인할 수 있는 일, 구현 세부를 사용자에게 넘기지 않고, 사용자에게는 사용자만 할 수 있는 일만 남긴다.

어긋남: 4번의 기존 문장 "문서나 이슈가 이미 답한 것은 그 답을 쓴다"가 첫 확인과 겹친다. 첫 확인("문서로 답이 나오는가")에 이슈를 넣어 하나로 합친다.

여쭐 것: 없음.

- 만들 것: brainstorming.md 4번에 여쭙기 전 세 확인(문서로 답이 나오는가, 직접 확인할 수 있는가, 구현 세부인가)과 "사용자에게 남기는 것은 사용자만 할 수 있는 일". categories.md RESEARCH 1 에 직접 할 수 있는지 먼저 보기와 사용자만 할 수 있는 일. 내놓는 것: 없음.
- 만들지 않을 것: registration.md 되짚기 변경, 설정 표에 브라우저 도구 항목(범위 밖).
- 완료 기준: 이슈 세 줄 + 댓글 한 줄. 특정 서비스·도구 이름 없음.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:28 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:28 before 8. 과거 기록 확인

0011-follow-outputs.md (같은 brainstorming.md 를 고침). 0010 등 워크플로우 문서 변경과 같은 절차.

### 2026-12-13 00:28 before 9. 플랜 작성

1. brainstorming.md 4번 → 확인: 세 확인과 사용자만 할 수 있는 일 문장
2. categories.md RESEARCH 1 → 확인: 두 문장
3. 특정 이름 → 확인: grep "토스\|Aside" 0건
4. 실행과 검사

### 2026-12-13 00:28 DOCS 1. 문서 작성

- brainstorming.md 4번: 여쭙거나 확인을 부탁하기 전 세 확인(문서로 답이 나오는가 · 직접 확인할 수 있는가 · 구현 세부인가)과 "사용자에게 남기는 것은 사용자만 할 수 있는 일". 기존 "문서나 이슈가 이미 답한 것은 그 답을 쓴다"는 첫 확인에 합쳤다.
- categories.md RESEARCH 1: 확인을 부탁하기 전에 직접 할 수 있는지 보기, 사용자가 할 것은 사용자만 할 수 있는 일.
- 확인: grep "토스\|Aside" 두 문서 → 0건.

### 2026-12-13 00:28 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 없음.

### 2026-12-13 00:28 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/21

### 2026-12-13 00:29 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:29 after 4. 머지

pr view 21 → MERGEABLE. gh pr merge 21 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:29 after 5. 회고

없음.

### 2026-12-13 00:29 after 6. 최종 기록

PR #21 머지. 브레인스토밍 4번의 여쭙기 전 세 확인과 RESEARCH 1 의 직접 확인이 main 에 들어갔다.
