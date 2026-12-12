# #25 README 요구하는 것: gh auth project 범위를 목록 안으로 옮기기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/25 |
| 브랜치 | issue/25-readme-requirements |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:37 |
| 완료 시간 | 2026-12-13 00:39 |
| PR | https://github.com/timonPark/issue-harness/pull/26 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:38 | after 3. PR 확인 대기 | 2026-12-13 00:38 |

## 이력

### 2026-12-13 00:38 before 1. 이슈 식별자 받기

#25. 사용자가 "네 처리하세요"로 README 155행 목록 문제의 등록과 처리를 함께 지시했다. 한 줄 수정이라 에픽 없이 단독 DOCS 이슈로 등록했다.

### 2026-12-13 00:38 before 2. 이슈 읽기

제목 "README 요구하는 것: gh auth project 범위를 목록 안으로 옮기기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 없음.

### 2026-12-13 00:38 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/25-readme-requirements 를 만들었다.

### 2026-12-13 00:38 before 4. 체크아웃

git branch --show-current → issue/25-readme-requirements

### 2026-12-13 00:38 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:38 before 6. 브레인스토밍

읽은 것: README.md "요구하는 것"(149~155행)과 "쓰지 않아도 되는 것".

되짚기: 문단 뒤로 떨어진 목록 항목을 목록 안으로 옮긴다.

어긋남: 없음. "쓰지 않아도 되는 것"이 GitHub 프로젝트를 없음으로 둘 수 있다고 하므로, project 범위가 그때는 필요 없다고 괄호로 적어 맞춘다.

여쭐 것: 없음.

- 만들 것: project 범위 줄을 gh 줄 다음으로 옮기고 괄호 설명. 내놓는 것: 없음.
- 만들지 않을 것: 다른 절의 문장(범위 밖).
- 완료 기준: 이슈 두 줄.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:38 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:38 before 8. 과거 기록 확인

0013-claude-settings.md (README 설치 절을 고침). 겹치는 작업 없음.

### 2026-12-13 00:38 before 9. 플랜 작성

1. 항목 옮기기 → 확인: "요구하는 것" 절 끝이 문단이다
2. 실행과 검사

### 2026-12-13 00:38 DOCS 1. 문서 작성

README.md "요구하는 것": `gh auth` 에 `project` 범위 줄을 gh 줄 다음(152행)으로 옮기고 "설정의 GitHub 프로젝트를 없음으로 두면 필요 없다"를 붙였다. 절은 목록 세 줄 다음 문단으로 끝난다.

### 2026-12-13 00:38 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 없음.

### 2026-12-13 00:38 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/26

### 2026-12-13 00:38 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:39 after 4. 머지

pr view 26 → MERGEABLE. gh pr merge 26 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:39 after 5. 회고

없음.

### 2026-12-13 00:39 after 6. 최종 기록

PR #26 머지. README 요구하는 것의 project 범위 줄이 목록 안으로 들어갔다.
