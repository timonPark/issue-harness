# #30 README: 업데이트 방법, 스니펫 가져오기 설치, 결정하는 곳과 특징 맞추기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/30 |
| 브랜치 | issue/30-readme-update |
| 이슈 카테고리 | DOCS |
| 시작 시간 | 2026-12-13 00:58 |
| 완료 시간 | 2026-12-13 01:00 |
| PR | https://github.com/timonPark/issue-harness/pull/31 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-13 00:59 | after 3. PR 확인 대기 | 2026-12-13 01:00 |

## 이력

### 2026-12-13 00:58 before 1. 이슈 식별자 받기

#30. 사용자가 README 점검 제안(1 업데이트 방법·가져오기 설치, 2 결정하는 곳, 3 특징)을 "네 수정해주세요"로 받아들였다. 1번의 설치 방식은 권한 대로 가져오기. 단독 DOCS 이슈로 등록했다.

### 2026-12-13 00:58 before 2. 이슈 읽기

제목 "README: 업데이트 방법, 스니펫 가져오기 설치, 결정하는 곳과 특징 맞추기", 라벨 DOCS, 마일스톤 없음, 막는 이슈 없음, 댓글 없음, 에픽 없음.

### 2026-12-13 00:58 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/30-readme-update 를 만들었다.

### 2026-12-13 00:58 before 4. 체크아웃

git branch --show-current → issue/30-readme-update

### 2026-12-13 00:58 before 5. 이슈 기록 생성 · 진행 표시

scripts/work_history.sh new 30 readme-update "<제목>" <주소> 로 만들었다 (#28 이후 첫 사용, 양식대로 생김). GitHub 프로젝트 없음이라 project-status.sh 건너뜀.

### 2026-12-13 00:58 before 6. 브레인스토밍

읽은 것: README.md 전체, CLAUDE-snippet.md "이슈 워크플로우 설정" 절, 이 저장소의 CLAUDE.md (가져오기 방식), 워크플로우 문서가 설정을 가리키는 말("CLAUDE.md 의 '이슈 워크플로우 설정' 표").

되짚기: 설치한 저장소가 템플릿 변경을 안전하게 받아 가게 하고, README 첫머리를 지금의 흐름과 맞춘다.

어긋남: 가져오기를 쓰면 Claude 는 스니펫의 자리표시 표와 CLAUDE.md 의 표를 함께 읽는다. 워크플로우 문서는 "CLAUDE.md 의 '이슈 워크플로우 설정' 표"를 가리키므로, CLAUDE.md 쪽 절 제목을 같은 이름으로 두고 스니펫 쪽에 "자리표시이고 CLAUDE.md 의 표를 쓴다"고 적어 어느 표인지 분명히 한다. 가져오기가 실제로 읽히는지는 이 세션에서 확인됐다: CLAUDE.md 의 `@CLAUDE-snippet.md` 로 CLAUDE-snippet.md 내용이 프로젝트 지침으로 함께 들어왔다 (#13 의 "확인하지 못한 것").

여쭐 것: 없음 (가져오기는 사용자가 정함).

- 만들 것: README 특징·결정하는 곳·설치 1·2단계·업데이트 절·들어 있는 것 표, CLAUDE-snippet.md 설정 절 안내. 내놓는 것: 없음.
- 만들지 않을 것: project-status.sh 설정 방식 변경, 다른 저장소 업데이트(범위 밖).
- 완료 기준: 이슈 다섯 줄.
- 이슈 카테고리: DOCS.

### 2026-12-13 00:58 before 7. 이슈 카테고리 확정

DOCS. 이슈에 붙은 것과 같다.

### 2026-12-13 00:58 before 8. 과거 기록 확인

0013-claude-settings.md (가져오기 방식과 설치 명령을 만들 때 빈 폴더로 확인함), 0025-readme-requirements.md. 0013 의 확인 방법(빈 폴더에 설치 명령)을 따른다.

### 2026-12-13 00:58 before 9. 플랜 작성

1. README 특징·결정하는 곳 → 확인: 읽기
2. 설치 1·2단계, 들어 있는 것 표, 스니펫 안내 → 확인: 빈 폴더에 설치 명령
3. 업데이트 절 → 확인: grep OWNER, 새 항목
4. 실행과 검사

### 2026-12-13 00:59 DOCS 1. 문서 작성

- README.md 특징: "사람은 정해진 곳에서만 결정한다"에 등록(목록·초안 확인)과 구조 점검(후보 선택), 새 줄 "실제로 돌려 본다"(바깥 의존 실제 확인, PR 확인 때 화면 변경 알림).
- README.md 설치 1단계: 복사 대상에 CLAUDE-snippet.md. 2단계: `@CLAUDE-snippet.md` 로 가져오고 "이슈 워크플로우 설정" 절을 CLAUDE.md 로 옮겨 채운다, 본보기 블록.
- README.md "업데이트" 절: 복사 다시, OWNER·PROJECT_NUMBER 다시 채우기, git diff CLAUDE-snippet.md 로 새 설정 항목 확인, 붙여 넣기로 설치한 저장소는 한 번 가져오기로.
- README.md "들어 있는 것": CLAUDE-snippet.md 는 가져오는 규칙과 설정 표 양식.
- CLAUDE-snippet.md 1행 안내 주석과 설정 절 안내: 절을 CLAUDE.md 로 옮겨 채우고, 가져오면 여기 표는 자리표시.
- 확인: 설치 명령을 scratchpad 빈 폴더에 그대로 돌림 → .claude, CLAUDE-snippet.md, docs, scripts, work_history(README.md 하나). CLAUDE.md 없음. grep "붙여 넣\|붙이고" → 업데이트 절의 옛 방식 설명 말고 남지 않음.
- 바로잡기: before 1 이력의 "권한 대로"는 "권한 대로"가 아니라 "제가 권한 대로(권장대로)"의 오타다.

### 2026-12-13 00:59 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n 두 스크립트 → 오류 없음.
지우거나 이름을 바꾼 파일·함수: 없음. 내놓는 것: 없음.

### 2026-12-13 00:59 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/31
바로잡기: DOCS 1 이력 끝 줄의 바로잡기 문장이 잘못 적혔다. before 1 이력의 "권한 대로"는 "권장한 대로"의 오타다.

### 2026-12-13 01:00 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-13 01:00 after 4. 머지

pr view 31 → MERGEABLE. gh pr merge 31 --squash 뒤 state → MERGED. 정리는 따로 돌렸다.

### 2026-12-13 01:00 after 5. 회고

없음.

올리지 않는 것:
- 이력 본문에 오타를 적고, 바로잡는 문장도 잘못 적어 두 번 덧붙였다: 내 실수. 되풀이될 환경 원인이 없다.

### 2026-12-13 01:00 after 6. 최종 기록

PR #31 머지. README 의 가져오기 설치, 업데이트 절, 첫머리 변경과 CLAUDE-snippet 안내가 main 에 들어갔다.
