# Issue Harness

이 저장소는 이슈 하네스 **템플릿 자체**다. 여기의 문서(`docs/`, `CLAUDE-snippet.md`, `work_history/README.md`)와 스크립트(`scripts/`)를 고치면, 그것을 복사해 가는 모든 저장소에 닿는다. 소개와 설치는 [README.md](README.md).

- 이 `CLAUDE.md` 와 `work_history/` 의 이슈 기록은 이 저장소의 것이다. 설치할 때 복사되지 않는다.
- 이 `ko` 브랜치는 한국어판이다. 바뀌는 내용은 `main`(영어판)에 먼저 넣고, 그 한국어판을 이 브랜치에 따로 PR 로 반영한다. 한국어판은 after 1단계의 검토 전에 쓰고, 같은 검토가 둘을 함께 읽는다.
- 템플릿 문서에는 특정 프로젝트의 값(도구 이름, 경로, 포트, 서비스)을 적지 않는다. 프로젝트마다 다른 값은 "설정의 '<항목>'" 으로 가리킨다.

## 이 저장소의 언어

사용자에게 하는 말은 세션의 첫 메시지부터 한국어로 쓴다. 사용자가 그렇게 부탁했다. 이슈, PR, 커밋 메시지, 기록은 영어로 쓴다.

## 하네스 규칙

이슈 처리, 이슈 등록, 구조 점검의 규칙은 템플릿의 스니펫을 그대로 따른다. 스니펫 안의 "이슈 워크플로우 설정" 표는 자리표시이므로, **그 표 대신 아래 "이 저장소의 설정" 표를 쓴다.**

@CLAUDE-snippet.md

## 이 저장소의 설정

워크플로우 문서가 말하는 **설정**은 이 표다.

| 항목 | 값 |
|---|---|
| 기본 브랜치 | `main` |
| 먼저 읽을 문서 | `README.md`, `CLAUDE-snippet.md`, `docs/issue-workflow/`, `work_history/README.md` |
| 용어집 | 없음 |
| 결정 기록 | 없음 |
| 확인하지 못한 사실 | 없음 |
| worktree 준비 | 없음 |
| 실행과 검사 | `scripts/tests/work_history.test.sh && scripts/tests/issue-graph.test.sh && scripts/tests/project-status.test.sh && bash -n scripts/work_history.sh && bash -n scripts/project-status.sh && bash -n scripts/issue-graph.sh` |
| 확인용 서버 | 없음 |
| 코드 규칙 | `docs/issue-workflow/code-rules.md` 와 이 문서의 "코드 규칙" 절 |
| 사용자만 정하는 것 | 워크플로우에서 멈추는 곳, 사용자에게 묻는 것과 묻지 않는 것, 템플릿에 넣을 규칙과 뺄 규칙 |
| 가장 위험한 실패 | 템플릿에 특정 프로젝트의 고유 값이 남는 것, 문서끼리(README · CLAUDE-snippet · docs · 그림) 어긋나는 것, `work_history.sh` 가 앞의 이력을 바꾸는 것 |
| 되돌릴 수 없는 동작 | 없음 |
| 구조 점검 범위 | `scripts/`, `scripts/tests/`, `README.md` 의 "들어 있는 것" 표 |
| GitHub 프로젝트 | 없음 |
| 마일스톤 | 없음 |
| 관문 | 없음 |
| 코드 리뷰 도구 | Claude Code 서브에이전트 |
| 그림 도구 | 없음 |

## 코드 규칙

- 스크립트는 `bash`, `awk`, `date`, `gh`, `jq`, `git` 만 쓴다. 템플릿은 어떤 언어의 저장소에서도 돌아야 한다.
- 워크플로우의 단계나 흐름을 바꾸면 `docs/diagrams/` 의 그림과 `README.md`, `CLAUDE-snippet.md` 의 요약을 함께 고친다. 글과 그림이 어긋나면 글을 따른다.
- 이슈가 Mermaid 그림(`docs/diagrams/` 나 README 의 그림)을 고쳤으면, after 1단계에서 PR 전에 고친 파일의 그림을 모두 파서로 확인한다: 저장소 밖 임시 폴더에 npm 패키지 `mermaid` 와 `jsdom` 을 설치하고, `jsdom` 의 `window` 와 `document` 를 Mermaid 에 주고, `mermaid` 블록마다 `mermaid.parse` 를 부른다. 결과를 기록과 PR 의 "작동한다는 증거"에 적는다. node 나 npm 이 없거나 설치가 실패하면 그 두 곳에 "확인하지 못함: Mermaid 파서"라고 적는다. "실행과 검사"에는 넣지 않는다.
