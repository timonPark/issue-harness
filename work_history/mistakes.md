# 실수 문제집

## 1. 글의 흐름을 바꾸고 그림과 README 요약을 고치지 않았다

- 상황: #35(수치 목표의 잴 방법), #38(실수 문제집)에서 워크플로우 글에 조건부 단계를 더할 때. before 6 브레인스토밍의 "만들지 않을 것"을 정하는 단계
- 한 행동: "단계 상자가 바뀌지 않는다"고 보고 처리 그림과 README 특징·들어 있는 것을 고치지 않았다. 사용자가 "README.md 나 다이어그램 등 다 업데이트 한거 맞아요?"라고 물어 다섯 곳이 빠진 것을 찾았다
- 맞는 행동: 조건부 단계(점선)나 새 파일도 흐름의 변경으로 보고, 그림·README·스니펫 요약에서 그 변경이 보이는지 grep 으로 확인한다
- 출처: 0035-measure-first.md before 6 · after 1, 0038-mistakes.md before 6, 0043-diagram-sync.md
- 막는 규칙: CLAUDE.md 코드 규칙 "워크플로우의 단계나 흐름을 바꾸면 docs/diagrams/ 의 그림과 README.md, CLAUDE-snippet.md 의 요약을 함께 고친다"

## 2. Wrote Hangul into a record that must be English

- Situation: #46, writing history entries while the epic #45 decision required English records (before 1, before 6, after 1)
- What was done: quoted the user's Korean words, wrote the literal Hangul grep range, and quoted an old Korean heading in English entries. The code review found two; the third was found by a Hangul grep before the PR
- What should have been done: translate quotes, describe checks in words ("Hangul grep"), and run a Hangul grep on the record before each commit
- Source: 0046-history-english.md REFACTOR 4, REFACTOR 5, after 1 (correction)
- Rule that prevents it: epic #45 "Implementation decisions" (records of this epic are English from the start)

## 3. Relied on word splitting in the zsh shell

- Situation: running shell commands from the agent's shell, which is zsh. #45 registration (sub-issue creation with an argument held in a variable), #47 REFACTOR 2 (fake gh calls in a loop)
- What was done: passed several arguments through one unquoted variable (`$3`, `$c`) and used a 0-based array index, as in bash. zsh did not split them: one issue was created without blockers and failed, and the loop ran the script with one argument
- What should have been done: pass arguments explicitly, use a function with "$@", or run the snippet with `bash -c`
- Source: 0047-project-fields.md REFACTOR 2; issue #45 registration (conversation)
- Rule that prevents it: none

## 4. Wrote history entries after the fact instead of at each step

- Situation: #48, a long translation; before 6 to before 9 were done but not recorded before starting the documents
- What was done: went from before 5 straight into translating, and wrote the before 6–9 entries after the documents step, marked as late
- What should have been done: add each entry when its step ends, before going on
- Source: 0048-docs-english.md before 6 ("Written after the documents step")
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 5. Wrote Hangul into an English record again (recurrence of entry 2)

- Situation: #49, writing the brainstorming entry and the translation review table, which discussed Korean wording
- What was done: quoted the Korean words under review and the Korean language name directly in the English record; found by a Hangul grep after committing, fixed before the PR review answer
- What should have been done: describe Korean wording in English in records, and run the Hangul grep on the record before committing
- Source: 0049-readme-i18n.md after 3 (correction)
- Rule that prevents it: CLAUDE-snippet.md "Language"; docs/issue-workflow/README.md "Rules for the whole workflow" → "Language"
