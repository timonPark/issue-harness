# #38 AI가 한 실수를 문제집에 쌓고 채점에 쓴다

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/38 |
| 브랜치 | issue/38-mistakes |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-14 08:53 |
| 완료 시간 | 2026-12-14 09:01 |
| PR | https://github.com/timonPark/issue-harness/pull/42 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-14 08:54 | after 3. PR 확인 대기 | 2026-12-14 09:01 |

## 이력

### 2026-12-14 08:53 before 1. 이슈 식별자 받기

#38. 사용자가 "네 진행하세요"로 받았다. 에픽 #34 의 마지막 하위 이슈.

### 2026-12-14 08:53 before 2. 이슈 읽기

제목 "AI가 한 실수를 문제집에 쌓고 채점에 쓴다", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 #34.

### 2026-12-14 08:53 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/38-mistakes 를 만들었다.

### 2026-12-14 08:53 before 4. 체크아웃

git branch --show-current → issue/38-mistakes

### 2026-12-14 08:53 before 5. 이슈 기록 생성 · 진행 표시

scripts/work_history.sh new 로 만들었다. GitHub 프로젝트 없음이라 project-status.sh 건너뜀.

### 2026-12-14 08:53 before 6. 브레인스토밍

읽은 것: docs/issue-workflow/README.md (after 표, PR 본문 규칙, 회고 절), work_history/README.md, README.md (들어 있는 것, 설치, 업데이트).

되짚기: 회고에서 다룬 에이전트의 잘못된 행동을 "내 실수"로 걸러진 것까지 work_history/mistakes.md 에 쌓고, 회고의 "되풀이되는가"와 "이미 막는가", 그리고 문서·규칙을 고치는 이슈의 채점에서 읽게 한다. 근거: 0032·0036·0037 에서 같은 실수(출력을 보기 전에 증거를 적음)가 "내 실수"로 걸러지며 세 번 되풀이됐다.

어긋남:
- 채점 표의 자세한 양식은 회고 절의 문제집 설명 한 곳에 두고, after 1 행과 work_history/README.md 는 가리킨다 (같은 내용을 두 곳에 적지 않기).
- README.md 의 업데이트 절(161행)도 "이슈 기록은 건드리지 않는다"고 하므로 mistakes.md 를 함께 적는다.

확인 수단: 문서를 읽고 쌓는 때·모양·읽는 때를 말할 수 있는가 → 직접 읽어 확인. grep "mistakes.md" 로 가리키는 곳이 모두 같은 경로인지 확인. 모자란 것 없음.
여쭐 것: 없음 (등록에서 정함).

만들 것: work_history/README.md 문제집 절, 회고 절의 쌓기·읽기·막힘 줄, after 1 채점, PR 위험의 안 막힘, README.md 들어 있는 것·설치·업데이트. 내놓는 것: work_history/mistakes.md 와 항목 양식.
만들지 않을 것: 스크립트 명령, 리뷰 검증 부적합 지적 쌓기, 지난 기록 옮겨 오기, 그림(단계 상자 그대로).
완료 기준: 이슈 #38 의 완료 기준 7개.
이슈 카테고리: DOCS.

### 2026-12-14 08:53 before 7. 이슈 카테고리 확정

DOCS (이슈와 같음).

### 2026-12-14 08:53 before 8. 과거 기록 확인

0035·0036·0037: 같은 에픽. 회고에 걸러진 같은 실수가 0032·0036·0037 에 있다 (이 이슈의 근거).

### 2026-12-14 08:53 before 9. 플랜 작성

1. work_history/README.md 문제집 절 → grep "## 실수 문제집"
2. 회고 절 문제집(쌓기, 되풀이, 막힘, 채점 표) → 읽어 확인
3. after 1 행, PR 위험 → grep 채점
4. README.md 세 곳 → grep mistakes.md
5. 실행과 검사

### 2026-12-14 08:53 DOCS 1. 문서 작성

- docs/issue-workflow/README.md: after 1 행에 채점, PR 위험에 "안 막힘" 번호, 회고에 거르는 질문 1·3번의 문제집 읽기와 "### 실수 문제집" (쌓기, 읽기, 채점 표, 막힘 줄)
- work_history/README.md: "## 실수 문제집" (역할, 복사하지 않음, 처음 쌓을 때 만듦, 앞 항목 고치지 않음, 항목 양식, 막힘 줄)
- README.md: 들어 있는 것, 설치 1단계, 업데이트 1단계에 mistakes.md 를 복사하지 않음

### 2026-12-14 08:54 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
grep "mistakes.md" → README.md:115·119·161, docs/issue-workflow/README.md:148, work_history/README.md:32 (모두 work_history/mistakes.md).
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: work_history/mistakes.md 와 항목 양식 → work_history/README.md "실수 문제집".
채점: 없음 (ls work_history/mistakes.md → No such file or directory. 문제집이 아직 없다).

### 2026-12-14 08:54 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/42

### 2026-12-14 09:01 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-14 09:01 after 4. 머지

pr view 42 → MERGEABLE. gh pr merge 42 --squash 뒤 state → MERGED.

### 2026-12-14 09:01 after 5. 회고

없음.

실수 문제집: 이번 이슈에서 다룬 에이전트의 잘못된 행동이 없어 쌓지 않았다. mistakes.md 는 아직 없다. 0032·0036·0037 의 되풀이된 실수는 이슈 범위 밖("이미 있는 이슈 기록에서 지난 실수를 옮겨 오는 것")이라 옮기지 않았다.
바로잡기: PR 확인 때 사용자에게 "머지 후 회고에서 지금까지 되풀이된 실수가 첫 항목으로 들어간다"고 알렸으나, 위 범위 밖에 해당해 하지 않았다. 끝 알림에서 바로잡는다.

### 2026-12-14 09:01 after 6. 최종 기록

PR #42 머지. 실수 문제집(쌓기, 회고에서 읽기, 채점, 막힘 줄)이 main 에 들어갔다. 에픽 #34 의 마지막 하위 이슈.
