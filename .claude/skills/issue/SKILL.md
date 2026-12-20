---
name: issue
description: GitHub 이슈 하나를 이슈 처리 워크플로우(before → 분기 → after)로 처리한다. 사용법 /issue <이슈 번호>
disable-model-invocation: true
allowed-tools: Bash(git fetch *) Bash(git worktree add *) Bash(git worktree list *) Bash(git worktree remove ../*) Bash(git switch -c *) Bash(git switch --detach *) Bash(git switch issue/*) Bash(git branch --show-current) Bash(git branch -a) Bash(git branch -D issue/*) Bash(git status *) Bash(git diff *) Bash(git log *) Bash(git add *) Bash(git commit *) Bash(git push -u origin issue/*) Bash(git push -u origin explore/*) Bash(git push origin issue/*) Bash(git push origin explore/*) Bash(git push origin HEAD:*) Bash(git push origin --delete issue/*) Bash(git pull *) Bash(git merge *) Bash(gh issue view *) Bash(gh issue list *) Bash(gh issue edit *) Bash(gh issue close *) Bash(gh pr create *) Bash(gh pr view *) Bash(gh pr edit *) Bash(gh pr merge * --squash) Bash(gh pr merge * --squash -R *) Bash(gh repo view *) Bash(scripts/work_history.sh *) Bash(scripts/project-status.sh *)
---

첫 번째 인자로 받은 이슈 번호를 이슈 처리 워크플로우로 처리한다. 인자가 없으면 번호를 여쭌다. 번호 뒤의 글은 이슈가 기다리고 있는 멈춘 지점에 대한 사용자의 답이다 (피드백, 질문의 답, merge 승인).

1. `docs/issue-workflow/README.md` 와 `work_history/README.md` 를 읽는다.
2. `work_history/` 에 이 이슈 번호의 기록 파일이 있는지 확인한다.
   - 없으면 before 1단계부터 시작한다.
   - 있으면 그 파일의 마지막 이력과 중단 표를 읽고, 재개 시간을 채운 뒤 번호 뒤의 답을 가지고 멈춘 단계부터 잇는다.
3. 워크플로우 문서의 순서대로 진행한다. 각 단계의 "끝난 상태"가 되면 이력을 덧붙이고 다음 단계로 간다.
4. 문서가 정한 멈추는 지점에서는 중단 표를 적고, 무엇을 기다리는지 한 줄로 알린 뒤 멈춘다. 답은 `/issue <번호> <답>` 으로 달라고 한다: 이 스킬의 `allowed-tools` 는 사용자의 다음 메시지까지만 유효하므로, 그냥 답하면 이후의 커밋, merge, 정리에서 권한을 묻는다.
