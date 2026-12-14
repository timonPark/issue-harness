# #43 에픽 #34 의 변경을 처리 그림과 README 요약에 맞추기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/43 |
| 브랜치 | issue/43-diagram-sync |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-14 09:49 |
| 완료 시간 | 2026-12-14 10:00 |
| PR | https://github.com/timonPark/issue-harness/pull/44 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-14 09:49 | after 3. PR 확인 대기 | 2026-12-14 10:00 |

## 이력

### 2026-12-14 09:49 before 1. 이슈 식별자 받기

#43. 사용자가 README·그림 점검 결과(빠진 곳 다섯)를 "네 이슈 등록하고 진행하세요"로 받았다. 단독 DOCS 이슈로 등록했다.

### 2026-12-14 09:49 before 2. 이슈 읽기

제목 "에픽 #34 의 변경을 처리 그림과 README 요약에 맞추기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 없음.

### 2026-12-14 09:49 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/43-diagram-sync 를 만들었다.

### 2026-12-14 09:49 before 4. 체크아웃

git branch --show-current → issue/43-diagram-sync

### 2026-12-14 09:49 before 5. 이슈 기록 생성 · 진행 표시

scripts/work_history.sh new 로 만들었다. GitHub 프로젝트 없음이라 project-status.sh 건너뜀.

### 2026-12-14 09:49 before 6. 브레인스토밍

되짚기: #35·#38 의 글 변경이 처리 그림과 README 요약에 없다. 글은 그대로 두고 그림·요약만 맞춘다.
어긋남: 없음. 조건부 단계는 기존 REALW 처럼 점선으로 그린다 (멈춤이 아니므로 노란 칸이 아님).
확인 수단: 그림 문법은 기존 노드·점선과 같은 모양인지 읽어 확인, GitHub 렌더링은 PR 화면에서 확인. grep 으로 다섯 곳 확인.
여쭐 것: 없음.
만들 것: 이슈의 다섯 곳. 만들지 않을 것: 워크플로우 글, 등록 그림.
완료 기준: 이슈 #43 의 완료 기준 4개. 이슈 카테고리: DOCS.

### 2026-12-14 09:49 before 7. 이슈 카테고리 확정

DOCS (이슈와 같음).

### 2026-12-14 09:49 before 8. 과거 기록 확인

0032-diagram-waits.md: 같은 그림에 점선 노드를 더한 본보기. 0037-explore.md: EXPL 점선 노드.

### 2026-12-14 09:49 before 9. 플랜 작성

1. 처리 그림 점선 세 개 → grep
2. README 세 줄 → grep
3. 실행과 검사

### 2026-12-14 09:49 DOCS 1. 문서 작성

- docs/diagrams/issue-workflow.md: 35행 CAT -. 수치 목표 .-> MEASURE, 48행 A1 -. 문서·규칙을 고친 이슈 .-> GRADE, 49행 A5 -. 에이전트의 실수 .-> MISTAKES. 멈춤이 아니므로 노란 칸에 넣지 않았다.
- README.md: 11행 "실제로 돌려 본다"에 이전·이후 값, 12행 "하네스가 스스로 나아진다"에 실수 문제집, 110행 work_history/README.md 설명에 실수 문제집 양식.

### 2026-12-14 09:49 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
grep MEASURE·GRADE·MISTAKES → 35·48·49행. class wait 줄은 바뀌지 않았다 (git diff 에 없음).
Mermaid 렌더링: 이 PC 에 mmdc 없음 (which mmdc → not found). PR 화면에서 확인.
채점: 없음 (work_history/mistakes.md 없음).

### 2026-12-14 09:49 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/44

### 2026-12-14 10:00 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-14 10:00 after 4. 머지

pr view 44 → MERGEABLE. gh pr merge 44 --squash 뒤 state → MERGED.

### 2026-12-14 10:00 after 5. 회고

없음.

| 기준 | 평가 | 판정 |
|---|---|---|
| 이미 막는가 | 막는다. CLAUDE.md 코드 규칙이 그림·요약을 함께 고치라고 한다 | 부적절 |
| 환경 탓인가 | 아니다. 규칙을 좁게 읽은 내 실수 | 부적절 |
| 되풀이되는가 | 그렇다. #35, #38 두 번 | 적절 |

올리지 않는 것:
- #35·#38 에서 그림과 README 요약을 고치지 않았다: 내 실수. 코드 규칙이 이미 막는다.

실수 문제집: 위 실수를 work_history/mistakes.md 1번으로 쌓았다. 파일이 없어 이때 만들었다.

### 2026-12-14 10:00 after 6. 최종 기록

PR #44 머지. 처리 그림과 README 요약이 에픽 #34 의 글과 맞다.
