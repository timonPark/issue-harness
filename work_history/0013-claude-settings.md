# #13 이 저장소에 하네스 설정(CLAUDE.md) 두기

| 항목 | 값 |
|---|---|
| 이슈 | https://github.com/timonPark/issue-harness/issues/13 |
| 브랜치 | issue/13-claude-settings |
| 이슈 카테고리 | CHORE |
| 시작 시간 | 2026-12-12 12:27 |
| 완료 시간 | 2026-12-12 21:45 |
| PR | https://github.com/timonPark/issue-harness/pull/14 |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-12 12:28 | after 3. PR 확인 대기 | 2026-12-12 21:45 |

## 이력

### 2026-12-12 12:27 before 1. 이슈 식별자 받기

#13. 사용자가 "그렇게 진행해 주세요"로 등록과 처리를 함께 지시했다.

### 2026-12-12 12:27 before 2. 이슈 읽기

제목 "이 저장소에 하네스 설정(CLAUDE.md) 두기", 라벨 CHORE, 마일스톤 없음, 막는 이슈 없음, 에픽 아님 (단독 이슈).

### 2026-12-12 12:27 before 3. 브랜치 생성

작업 폴더 깨끗함. 원래 브랜치 main. main 최신에서 issue/13-claude-settings 를 만들었다.

### 2026-12-12 12:27 before 4. 체크아웃

git branch --show-current → issue/13-claude-settings

### 2026-12-12 12:27 before 5. 이슈 기록 생성 · 진행 표시

이 기록 파일을 만들었다. GitHub 프로젝트가 없어 project-status.sh 는 건너뛴다 (설정 표가 이 이슈로 생기며 "없음"으로 둔다).

### 2026-12-12 12:28 before 6. 브레인스토밍

읽은 것: README.md(설치, 들어 있는 것), CLAUDE-snippet.md, docs/issue-workflow/README.md, work_history/README.md. 설치 명령은 `cp -R <이 폴더>/{docs,work_history,scripts,.claude}` 로 work_history 를 통째로 복사한다.

되짚기: 이 저장소에서 /issue 로 #2~#12 를 처리하려면 설정 표가 있어야 한다. 이 저장소는 템플릿 자체라, 여기의 CLAUDE.md 와 work_history 기록이 복사되어 나가면 안 된다.

어긋남: CLAUDE-snippet.md 의 본문을 CLAUDE.md 에 그대로 복사하면, #2~#12 가 워크플로우를 고칠 때 두 곳이 어긋난다 (가장 위험한 실패).

여쭐 것: 없음. 설정 값은 사용자가 앞선 대화에서 받아들인 제안대로 둔다.

구현 방법: CLAUDE.md 는 Claude Code 의 가져오기(`@CLAUDE-snippet.md`)로 스니펫 본문을 읽고, 그 아래에 이 저장소의 설정 표를 두며 "스니펫의 표 대신 이 표를 쓴다"고 적는다. 버린 대안: 스니펫 본문 복사(두 곳이 어긋남), 스니펫의 표를 채워 쓰기(템플릿의 자리표시가 사라짐).

- 만들 것: CLAUDE.md (템플릿 저장소라는 안내, 스니펫 가져오기, 설정 표), README 설치 명령에서 work_history 는 README.md 만 복사, "들어 있는 것" 표에 CLAUDE.md 줄. 내놓는 것: CLAUDE.md 의 "이슈 워크플로우 설정" 표.
- 만들지 않을 것: 워크플로우 문서 내용 변경(#2~#12 의 몫), GitHub 프로젝트.
- 완료 기준: 설정 표에 `<...>` 가 없다, "실행과 검사"가 통과한다, 설치 명령대로 빈 폴더에 복사하면 work_history 에 README.md 하나뿐이고 CLAUDE.md 는 없다.
- 이슈 카테고리: CHORE. 저장소 설정을 두는 일이고 사용자가 직접 할 일은 없다.

### 2026-12-12 12:28 before 7. 이슈 카테고리 확정

CHORE. 이슈에 붙은 것과 같다.

### 2026-12-12 12:28 before 8. 과거 기록 확인

work_history/ 에 README.md 외 기록 없음. 겹치는 기록 없음.

### 2026-12-12 12:28 before 9. 플랜 작성

1. CLAUDE.md 작성 (안내, @CLAUDE-snippet.md, 설정 표) → 확인: `grep -c '<' CLAUDE.md` 로 자리표시가 남지 않음
2. README 설치 명령과 "들어 있는 것" 표 고치기 → 확인: 설치 명령을 빈 임시 폴더에 그대로 돌려 결과 폴더를 본다
3. 실행과 검사 → 확인: 설정의 명령이 통과

### 2026-12-12 12:28 CHORE 1. 환경설정

- CLAUDE.md: 템플릿 저장소라는 안내, `@CLAUDE-snippet.md` 가져오기, "이 저장소의 설정" 표, 코드 규칙 절.
- README.md: 설치 명령이 `{docs,scripts,.claude}` 와 `work_history/README.md` 만 복사하게 바꿨다. 1단계 설명과 "들어 있는 것" 표에 CLAUDE.md·이슈 기록은 복사하지 않는다고 적었다.
- 확인: 설치 명령을 scratchpad 의 빈 폴더에 그대로 돌림 → work_history 에 README.md 하나, CLAUDE.md 없음. 설정 표의 `<` 개수 0.

### 2026-12-12 12:28 CHORE 2. 완료 확인

사용자가 직접 한 일이 없어 멈추지 않는다. 결과는 PR 확인에서 본다.

### 2026-12-12 12:28 after 1. 테스트·검사 통과

scripts/tests/work_history.test.sh → 12 passed, 0 failed. bash -n scripts/work_history.sh scripts/project-status.sh → 오류 없음.

### 2026-12-12 12:28 after 2. 커밋 · 푸시 · PR

커밋하고 푸시했다. PR https://github.com/timonPark/issue-harness/pull/14

### 2026-12-12 21:45 after 3. PR 확인

사용자가 "네 머지해주세요"로 승인했다.

### 2026-12-12 21:45 after 4. 머지

gh pr view 14 → MERGEABLE 확인 후 gh pr merge 14 --squash. 상태 MERGED.

### 2026-12-12 21:45 after 5. 회고

없음.

- 이번 이슈는 멈춘 곳이 PR 확인 한 번이고, 같은 명령을 다시 돌리거나 단계를 되풀이한 일이 없었다.
- 확인하지 못한 것: CLAUDE.md 의 `@CLAUDE-snippet.md` 가져오기가 새 세션에서 읽히는지는 다음 /issue 에서 본다. 읽히지 않으면 그때 제안한다.

### 2026-12-12 21:45 after 6. 최종 기록

PR #14 머지. CLAUDE.md 와 README 설치 명령 변경이 main 에 들어갔다. 완료 시간을 적었다.
