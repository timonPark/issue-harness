# #35 수치 목표가 있는 이슈는 잴 방법부터 만들고 이전·이후 값을 남긴다

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/35 |
| 브랜치 | issue/35-measure-first |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-14 08:26 |
| 완료 시간 | 2026-12-14 08:40 |
| PR | https://github.com/timonPark/issue-harness/pull/39 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-14 08:30 | after 3. PR 확인 대기 | 2026-12-14 08:39 |

## 이력

### 2026-12-14 08:27 before 1. 이슈 식별자 받기

#35. 사용자가 "추천이슈부터 진행하세요"로 받았다. 에픽 #34 의 하위 이슈.

### 2026-12-14 08:27 before 2. 이슈 읽기

제목 "수치 목표가 있는 이슈는 잴 방법부터 만들고 이전·이후 값을 남긴다", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 #34.

### 2026-12-14 08:27 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/35-measure-first 를 만들었다.

### 2026-12-14 08:27 before 4. 체크아웃

git branch --show-current → issue/35-measure-first

### 2026-12-14 08:27 before 5. 이슈 기록 생성 · 진행 표시

scripts/work_history.sh new 로 만들었다. GitHub 프로젝트 없음이라 project-status.sh 건너뜀.

### 2026-12-14 08:27 before 6. 브레인스토밍

읽은 것: brainstorming.md, categories.md, docs/issue-workflow/README.md (after 표, 커밋·PR 본문 규칙), 에픽 #34.

되짚기: "빠르게/작게" 같은 수치 목표가 있는 이슈에서 엉뚱한 것을 재지 않게, 무엇을 어떤 상황에서 재는지 먼저 정하고 바꾸기 전·뒤 값을 같은 방법으로 남기게 한다. 닿는 곳: 브레인스토밍 6번 완료 기준, categories.md 공통 문단, README 의 after 3단계와 PR 본문 규칙.

어긋남:
- README "작동 증거에는 after 1단계에서 실제로 얻은 결과만 적는다" → 이후 값은 분기에서 다시 잰 값이거나 PR 확인에서 사용자가 잰 값이다. 이 문장에 예외를 적는다.
- 사용자가 재는 이후 값은 after 3단계에서 받으므로 after 3 행에 부탁하는 일, after 4 에 PR 본문에 덧붙이는 일을 적는다. 멈추는 곳은 늘지 않는다.

여쭐 것: 없음 (사용자가 등록에서 이후 값을 PR 확인에서 받는 방식을 정했다).

구현 방법: 규칙 본문은 categories.md 공통 문단 한 곳, 브레인스토밍과 README 는 그곳을 가리킨다. 버린 대안: 세 카테고리 절마다 단계 추가(같은 내용이 세 번).

만들 것:
- brainstorming.md 6번 완료 기준에 수치 목표 항목, 2번 되짚기에 상황 비교
- categories.md 공통 문단 "수치 목표가 있으면 바꾸기 전에 잰다"
- README after 3·4 와 PR 본문 "작동한다는 증거" 문장
만들지 않을 것: 측정 스크립트, 그림·README 요약 변경 (단계 상자가 바뀌지 않음)
완료 기준: 이슈 #35 의 완료 기준 6개
이슈 카테고리: DOCS. 문서만 바뀐다.

### 2026-12-14 08:27 before 7. 이슈 카테고리 확정

DOCS (이슈와 같음).

### 2026-12-14 08:27 before 8. 과거 기록 확인

grep "잴\|측정\|이전 값" work_history → 없음. 실제 확인 규칙을 더한 0008-real-check.md 가 같은 방식(categories.md 에 규칙, README PR 본문에 한 줄)의 본보기.

### 2026-12-14 08:27 before 9. 플랜 작성

1. categories.md 공통 문단 → 확인: 수치 목표 문단이 FEAT·FIX·REFACTOR 에 걸린다고 읽힌다
2. brainstorming.md 2번·6번 → 확인: 목표값, 무엇을, 어떤 상황, 어떤 데이터
3. README after 3·4 행, 작동 증거 문장, PR 본문 작동한다는 증거 → 확인: grep "이후 값"
4. 특정 도구 이름 없음 확인, 실행과 검사

### 2026-12-14 08:27 DOCS 1. 문서 작성

- categories.md: 공통 문단 "수치 목표가 있으면 바꾸기 전에 잰다" (FEAT·FIX·REFACTOR, 잴 수 있게 → 이전 값 → 같은 방법으로 이후 값, 사용자만 잴 수 있을 때 브레인스토밍 4번/after 3단계)
- brainstorming.md: 2번 되짚기에 사용자가 수치를 겪는 상황 찾기, 6번 완료 기준에 목표값·무엇을·어떤 상황·어떤 데이터
- README.md (docs/issue-workflow): after 3 에 재 달라는 부탁, after 4 에 받은 값을 PR 본문에 덧붙이기, 작동 증거 예외 문장, PR "작동한다는 증거"에 이전·이후 값과 잰 방법

### 2026-12-14 08:28 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 브레인스토밍 완료 기준의 "잴 방법" 항목 → brainstorming.md 6번에 있다.
특정 도구 이름: 더한 문장에 없음. 단계 상자가 바뀌지 않아 그림·README·스니펫 요약은 그대로.

### 2026-12-14 08:30 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/39

### 2026-12-14 08:39 after 3. PR 확인

사용자가 "머지하세요"로 승인했다.

### 2026-12-14 08:40 after 4. 머지

pr view 39 → MERGEABLE. gh pr merge 39 --squash 뒤 state → MERGED.

### 2026-12-14 08:40 after 5. 회고

없음.

올리지 않는 것:
- PR 본문을 만들 때 쓰지 않을 `cat > /tmp/pr35.md` 를 넣어 명령이 입력을 기다리며 멈췄다: 내 실수. 문서와 상관없는 명령 실수이고, 지운 빈 파일 말고 남은 영향 없음.

### 2026-12-14 08:40 after 6. 최종 기록

PR #39 머지. 수치 목표가 있는 이슈의 잴 방법·이전·이후 값 규칙이 main 에 들어갔다.
