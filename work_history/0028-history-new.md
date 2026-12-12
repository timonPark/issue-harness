# #28 work_history.sh 에 기록을 만드는 new 명령 더하기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/28 |
| 브랜치 | issue/28-history-new |
| 이슈 카테고리 | REFACTOR |
| 시작 시간 | 2026-12-13 00:43 |
| 완료 시간 | 2026-12-13 00:56 |
| PR | https://github.com/timonPark/issue-harness/pull/29 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:48 | after 3. PR 확인 대기 | 2026-12-13 00:56 |

## 이력

### 2026-12-13 00:44 before 1. 이슈 식별자 받기

#28. 사용자가 구조 점검 후보 1번을 "등록하고 처리해주세요"로 지시했다. 에픽 #27 과 하위 이슈 #28 을 등록했다 (REFACTOR 라벨이 없어 만들었다).

### 2026-12-13 00:44 before 2. 이슈 읽기

제목 "work_history.sh 에 기록을 만드는 new 명령 더하기", 라벨 REFACTOR, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 부모 에픽 #27.

### 2026-12-13 00:44 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/28-history-new 를 만들었다.

### 2026-12-13 00:44 before 4. 체크아웃

git branch --show-current → issue/28-history-new

### 2026-12-13 00:44 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 손으로 만들었다 (new 명령은 이 이슈가 만든다). 설정의 "GitHub 프로젝트"가 없음이라 project-status.sh 는 건너뛴다.

### 2026-12-13 00:44 before 6. 브레인스토밍

읽은 것: scripts/work_history.sh 전체, scripts/tests/work_history.test.sh 전체, work_history/README.md (양식, 고치는 명령), docs/issue-workflow/README.md before 5단계, 에픽 #27.

되짚기: 기록 양식을 아는 곳을 스크립트 한 곳으로 모아, before 5단계가 `new` 한 줄로 기록을 만들게 한다.

어긋남: find_record 와 new 가 같은 "번호 4자리 접두로 기록 찾기"를 쓴다. 이것을 한 함수(records_for)로 두어 두 곳이 따로 알지 않게 한다. 파일을 쓸 때 noclobber(set -C)로 한 번 더 막아, 검사와 쓰기 사이에 파일이 생겨도 덮어쓰지 않는다.

여쭐 것: 없음 (인터페이스는 구조 점검 6단계에서 사용자가 받아들였다).

구현 방법: 양식은 printf '%s\n' 로 줄마다 적는다. 제목을 awk·sed 에 넣지 않아 특수 글자가 그대로 적힌다. 버린 대안: 양식을 work_history/README.md 에서 읽어 오기 (문서 모양에 기대게 된다).

- 만들 것: work_history.sh new 명령, records_for 함수, 맨 위 사용법, 테스트(새로 만들기·set 성공, 이미 있으면 실패·파일 그대로, 이름 검사, 제목 특수 글자, 인자 모자람), work_history/README.md 고치는 명령, docs/issue-workflow/README.md before 5단계. 내놓는 것: `work_history.sh new <번호> <영문 이름> "<이슈 제목>" <이슈 주소>` (before 5단계가 쓴다).
- 만들지 않을 것: gh 로 제목·주소 가져오기, 이미 있는 기록 변경, 구조 점검 2번.
- 완료 기준: 이슈의 다섯 줄.
- 이슈 카테고리: REFACTOR.

### 2026-12-13 00:44 before 7. 이슈 카테고리 확정

REFACTOR. 이슈에 붙은 것과 같다.

### 2026-12-13 00:44 before 8. 과거 기록 확인

REFACTOR 기록 없음. 같은 스크립트를 다룬 커밋 5a0eae3 (work_history 를 bash 로 옮김)의 테스트 방식(WORK_HISTORY_DIR 임시 폴더, check 함수)을 따른다.

### 2026-12-13 00:44 before 9. 플랜 작성

1. 시작 전 테스트 통과 확인 → 12 passed (브랜치 만든 직후 돌림)
2. 테스트 먼저 더하기(new 의 다섯 경우) → 확인: 새 테스트가 실패한다
3. records_for, new_record, 사용법, 명령 분기 → 확인: 테스트 모두 통과
4. work_history/README.md, docs/issue-workflow/README.md before 5 → 확인: grep "work_history.sh new"
5. 실행과 검사, 코드 리뷰(서브에이전트), 검증, 반영

### 2026-12-13 00:45 REFACTOR 1. 리팩토링

- 시작 전: scripts/tests/work_history.test.sh → 12 passed, 0 failed.
- 테스트 먼저: new 의 다섯 경우(양식대로 만들기, 만든 기록에 set·pause·resume·append, 이미 있으면 실패·파일 그대로, 영문 이름 검사, 인자 모자람)를 더했다 → 12 passed, 5 failed. 처음에 이름 검사 테스트가 `;` 로 이어져 거짓으로 통과해서 `&&` 로 고쳤다.
- scripts/work_history.sh: records_for(번호 4자리 접두로 기록 찾기)를 find_record 와 new_record 가 함께 쓴다. new_record 는 이름·인자 검사 → 같은 번호 기록 확인 → set -C 로 printf '%s\n' 양식 쓰기. 명령 분기에서 new 를 find_record 앞에 둔다. 맨 위 사용법에 new.
- 문서: docs/issue-workflow/README.md before 5단계와 "기록" 원칙, work_history/README.md 고치는 명령·규칙·양식 설명, CLAUDE-snippet.md 요약, README.md 20행과 "들어 있는 것" 표.
- 결과: 17 passed, 0 failed.

### 2026-12-13 00:45 REFACTOR 2. 테스트·검사 통과

scripts/tests/work_history.test.sh → 17 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.

### 2026-12-13 00:47 REFACTOR 3. 코드 리뷰

| 도구 | 모델 | 걸린 시간 |
|---|---|---|
| Claude Code 서브에이전트 | Opus 5.5 (claude-opus-5-5) | 58초 |

높음·중간 없음. 낮음 다섯 건.

### 2026-12-13 00:47 REFACTOR 4. 리뷰 검증

| 지적한 도구 | 파일:줄 | 내용 | 판정 | 확인한 것 / 부적합 이유 |
|---|---|---|---|---|
| Claude Code | scripts/work_history.sh:2 | 맨 위 설명이 "고친다"뿐 | 적합 | 2행 확인. README·CLAUDE-snippet 은 "만들고 고친다"로 바뀌어 어긋남 |
| Claude Code | work_history/README.md:30-32 | 절 제목 "고치는 명령", "번호로 파일을 찾고"가 new 와 맞지 않음 | 적합 | 30·32행 확인. 이 제목을 가리키는 링크 없음(grep) |
| Claude Code | scripts/work_history.sh:38-40 | 제목 줄바꿈, 주소의 `|`·줄바꿈이 양식을 깨뜨림 | 적합 | printf '%s' 는 줄바꿈을 그대로 적어 머리말 표가 깨진다. 검사 두 줄로 거부 |
| Claude Code | scripts/tests/work_history.test.sh:104-120 | 숫자 아닌 번호, 빈 제목·주소 테스트 없음, 종료 코드 미확인 | 적합 | 해당 테스트 없음 확인. new 의 실패 테스트만 종료 코드를 보게 고침 (앞서 있던 테스트는 범위 밖이라 그대로) |
| Claude Code | scripts/tests/work_history.test.sh:107 | 시작 시간 HH:MM 모양 미확인 | 적합 | `"$TODAY "*` 와일드카드 확인. grep 으로 모양 확인 추가 |

### 2026-12-13 00:47 REFACTOR 5. 반영

- work_history.sh 2행 "만들고 고친다". new_record 에 제목 한 줄, 주소 빈칸·`|` 없음 검사.
- work_history/README.md 절 제목 "만들고 고치는 명령", 32행 문장, new 의 입력 제약.
- 테스트: new_fails 도우미(0 아닌 종료 + 메시지 + 13번 기록 없음), 숫자 아닌 번호, 빈 제목·주소, 여러 줄 제목·주소의 빈칸과 `|`, 시작 시간 HH:MM. → 20 passed, 0 failed.
- 실패할 수 있는지 확인 (work_history.sh 를 scratchpad 에 복사해 두고 한 줄씩 바꿈, 끝에 cmp 같음):
  - 번호 검사 지움 → "new 는 숫자가 아닌 번호를 받지 않는다" 실패
  - 빈 제목·주소 검사 지움 → "new 는 빈 제목이나 빈 주소를 받지 않는다" 실패
  - 한 줄 검사 지움, 주소 검사 지움 → 각각 "new 는 여러 줄 제목과 빈칸·| 가 든 주소를 받지 않는다" 실패
  - 시작 시간을 "날짜 x" 로 바꿈 → "new 는 양식대로 기록을 만든다" 실패
  - 이미 있음을 0 코드로 끝냄 → "기록이 이미 있으면 new 는 실패하고 파일을 그대로 둔다" 실패

### 2026-12-13 00:47 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: work_history/README.md 의 절 제목 "고치는 명령" → "만들고 고치는 명령". grep -rn "고치는 명령" CLAUDE.md 와 먼저 읽을 문서(README.md, CLAUDE-snippet.md, docs/issue-workflow/, work_history/README.md) → 바뀐 제목 한 곳뿐.
내놓는 것: `work_history.sh new <번호> <영문 이름> "<이슈 제목>" <이슈 주소>` 있음 (before 5단계가 가리킴).

### 2026-12-13 00:48 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/29

### 2026-12-13 00:56 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 00:56 after 4. 머지

pr view 29 → MERGEABLE. gh pr merge 29 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 00:56 after 5. 회고

없음.

올리지 않는 것:
- 등록 때 REFACTOR 라벨이 없어 하위 이슈 만들기가 한 번 실패했다: 이미 막는다. registration.md 명령 2번이 "라벨이 없으면 만든다"고 한다. 그 단계를 건너뛴 내 실수다.
- 이름 검사 테스트를 `;` 로 이어 거짓으로 통과했다: 내 실수. 테스트를 먼저 돌려 실패를 보는 단계에서 바로 잡혔다.

### 2026-12-13 00:56 after 6. 최종 기록

PR #29 머지. work_history.sh new 명령, 테스트 20개, before 5단계와 문서 변경이 main 에 들어갔다.
