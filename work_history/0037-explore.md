# #37 RESEARCH 안에서 탐색을 하고 핵심을 작은 이슈로 다시 뽑는다

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/37 |
| 브랜치 | issue/37-explore |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-14 08:45 |
| 완료 시간 | 2026-12-14 08:50 |
| PR | https://github.com/timonPark/issue-harness/pull/41 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-14 08:46 | after 3. PR 확인 대기 | 2026-12-14 08:50 |

## 이력

### 2026-12-14 08:45 before 1. 이슈 식별자 받기

#37. 사용자가 "네 진행하세요"로 받았다. 에픽 #34 의 하위 이슈.

### 2026-12-14 08:45 before 2. 이슈 읽기

제목 "RESEARCH 안에서 탐색을 하고 핵심을 작은 이슈로 다시 뽑는다", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 #34.

### 2026-12-14 08:45 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/37-explore 를 만들었다.

### 2026-12-14 08:45 before 4. 체크아웃

git branch --show-current → issue/37-explore

### 2026-12-14 08:45 before 5. 이슈 기록 생성 · 진행 표시

scripts/work_history.sh new 로 만들었다. GitHub 프로젝트 없음이라 project-status.sh 건너뜀.

### 2026-12-14 08:45 before 6. 브레인스토밍

읽은 것: categories.md RESEARCH 절, brainstorming.md, docs/issue-workflow/README.md after 표, registration.md (자르는 규칙, 양식), docs/diagrams/issue-workflow.md, README.md 그림, CLAUDE-snippet.md.

되짚기: 머지할 수 없는 크고 과감한 시도를 RESEARCH 이슈 안에서 할 수 있게 하되, 탐색 코드는 머지하지 않는 explore 브랜치에 남기고, 결과 정리만 머지하며, 핵심을 작은 이슈로 다시 뽑는 제안으로 끝낸다. 되돌릴 수 없는 동작에 닿으면 하지 않는다.

어긋남:
- 이슈는 "뽑은 이슈의 본문 참고에 탐색 브랜치"라 했으나 하위 이슈 양식에는 "참고" 절이 없다. 뽑은 일은 이슈 등록으로 에픽과 하위 이슈가 되므로 에픽의 "참고"에 적는다 (구현 쪽이 정함).
- 탐색 브랜치를 어디서 만드는가: 작업 브랜치와 같은 기본 브랜치 최신에서 만든다 (구현 쪽이 정함).
- 흐름이 바뀌므로 그림(issue-workflow.md), README 그림, CLAUDE-snippet 요약도 고친다 (코드 규칙).

확인 수단: 문서를 읽고 탐색 이슈를 받았을 때 무엇을 어느 브랜치에 남기는지 말할 수 있는가 → 직접 읽어 확인. grep "explore/" 로 문서 사이 이름이 같은지 확인. 모자란 것 없음.
여쭐 것: 없음 (등록에서 정함).

구현 방법: categories.md RESEARCH 절에 "탐색" 하위 절, 다른 문서는 그곳을 가리킨다. 버린 대안: 새 공통코드 EXPLORE (에픽 결정에서 뺌).

만들 것: categories.md RESEARCH 탐색, brainstorming.md 범위 예외와 목표 질문, README after 9, registration.md 탐색 이슈 등록법과 에픽 참고, 그림·README 그림·스니펫 요약. 내놓는 것: 탐색 브랜치 이름 규칙 explore/<번호>-<영문 이름>.
만들지 않을 것: 탐색 브랜치를 지우는 시점, FEAT·REFACTOR 의 탐색, 새 공통코드.
완료 기준: 이슈 #37 의 완료 기준 7개.
이슈 카테고리: DOCS.

### 2026-12-14 08:45 before 7. 이슈 카테고리 확정

DOCS (이슈와 같음).

### 2026-12-14 08:45 before 8. 과거 기록 확인

0035, 0036: 같은 에픽. 0032-diagram-waits.md: 그림에 노드를 더한 본보기.

### 2026-12-14 08:45 before 9. 플랜 작성

1. categories.md RESEARCH 탐색 → 확인: 조건, 목표, 두 브랜치, 완료 확인 제안
2. brainstorming.md 범위 예외 → grep 탐색
3. README after 9, registration.md → grep explore/
4. 그림 3곳 → grep 탐색
5. 실행과 검사

### 2026-12-14 08:46 DOCS 1. 문서 작성

- categories.md: RESEARCH 완료 확인에 제안 목록, "### 탐색" 하위 절 (언제, 되돌릴 수 있는 곳에서만, 목표는 꼭, explore 브랜치에 남기고 머지·PR·삭제 안 함, 결과 정리만 머지, 제안 목록, 기준점은 참고로만)
- brainstorming.md: 범위 검증을 탐색 이슈에는 걸지 않음
- docs/issue-workflow/README.md: after 9 탐색 브랜치는 지우지 않고 제안 목록을 알림
- registration.md: 탐색 이슈 등록법, 뽑은 일의 에픽 "참고"에 탐색 브랜치
- docs/diagrams/issue-workflow.md: RES "조사 · 탐색", EXPL 점선 노드, FINISH 에 탐색 제안 목록
- README.md 그림: RESEARCH "조사 · 탐색 → 완료 확인". CLAUDE-snippet.md: 탐색 한 줄
- 쓰다가 registration.md 에 "탐색 이슈는 한 번에 끝난다 밖의 크기도 된다"를 넣었다가 뺐다: 이슈에 없는 규칙이다.

### 2026-12-14 08:46 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
grep "explore/" → CLAUDE-snippet.md:16, docs/issue-workflow/README.md:91, registration.md:35, categories.md:78 (이름 규칙이 모두 같음).
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 탐색 브랜치 이름 규칙 explore/<번호>-<영문 이름> → categories.md:78.

### 2026-12-14 08:46 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/41

### 2026-12-14 08:50 after 3. PR 확인

사용자가 "네 머지하세요"로 승인했다.

### 2026-12-14 08:50 after 4. 머지

pr view 41 → MERGEABLE. gh pr merge 41 --squash 뒤 state → MERGED.

### 2026-12-14 08:50 after 5. 회고

1. 안내 문서: 작동 증거의 숫자는 명령의 출력을 그대로 옮겨 적게 한다
   - 겪은 일: PR 본문의 "이전: grep 탐색 → 0건"을 돌려 보기 전에 적었고, PR 을 만든 뒤 git grep 으로 확인했다 (맞았다). 이력 "after 2".
   - 고칠 곳: docs/issue-workflow/README.md 의 "작동 증거에는 after 1단계에서 실제로 얻은 결과만 적는다" 에 "숫자와 건수는 명령과 그 출력을 그대로 옮긴다. 출력을 보기 전에 적지 않는다" 를 더한다.
   - 이미 막는가: 아니다. 지금 문장이 있는데도 같은 일이 세 번 있었다. 문장이 행동을 바꾸지 못했다.
   - 환경 탓인가: 그렇다. 지금 문장은 "실제 결과"만 말하고, 요약해 적는 순서(출력 → 적기)를 정하지 않아 미리 적는 길이 열려 있다.
   - 되풀이되는가: 그렇다. 0032-diagram-waits.md (줄 번호를 보기 전에 적음), 0036-check-means.md (grep 줄 수를 보기 전에 적음), 이번.

올리지 않는 것:
- registration.md 에 이슈에 없는 규칙(탐색 이슈의 크기)을 넣었다가 뺐다: 내 실수. 브레인스토밍의 만들 것 목록대로 했으면 생기지 않았다.

### 2026-12-14 08:50 after 6. 최종 기록

PR #41 머지. RESEARCH 의 탐색(explore 브랜치, 결과 정리만 머지, 작게 다시 뽑는 제안)이 main 에 들어갔다.

### 2026-12-14 09:18 after 5. 회고 (바로잡기)

회고 제안 1(안내 문서: 작동 증거의 숫자는 출력을 그대로 옮긴다)을 사용자의 요청으로 다시 평가했다. 결론: 부적절. 등록하지 않는다.

| 기준 | 평가 | 판정 |
|---|---|---|
| 이미 막는가 | 막는다. "작동 증거에는 실제로 얻은 결과만 적는다"가 있다 | 부적절 |
| 환경 탓인가 | 아니다. 문서대로 했으면 생기지 않았다. 내 실수 | 부적절 |
| 되풀이되는가 | 그렇다. 0032, 0036, 0037 | 적절 |
| 처방이 회고 표와 맞는가 | 아니다. "문장이 행동을 바꾸지 못했다"의 처방은 지우거나 모으기인데 문장을 더하자고 했다 | 부적절 |
| 더 맞는 자리 | 있다. 걸러지지만 되풀이되는 실수는 #38 실수 문제집이 담는다 | 부적절 |

다음에 같은 실수가 나오면 그 이슈의 회고에서 work_history/mistakes.md 에 쌓는다.
