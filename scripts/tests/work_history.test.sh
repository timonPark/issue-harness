#!/usr/bin/env bash
# scripts/work_history.sh 의 테스트. 기록 파일은 임시 폴더에 만든다.
# 돌리기 (저장소 루트에서): scripts/tests/work_history.test.sh
set -u

SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/work_history.sh"
WORK_HISTORY_DIR=$(mktemp -d)
export WORK_HISTORY_DIR
trap 'rm -rf "$WORK_HISTORY_DIR"' EXIT
RECORD="$WORK_HISTORY_DIR/0007-search-sort.md"
TODAY=$(date '+%Y-%m-%d')
passed=0
failed=0

reset_record() {
  cat >"$RECORD" <<'EOF'
# #7 검색 결과 정렬

| 항목 | 값 |
|---|---|
| 이슈 | https://example.invalid/issues/7 |
| 이슈 카테고리 | |
| 완료 시간 | |
| PR | |

## 중단

| 중단 시간 | 중단 사유 | 재개 시간 |
|---|---|---|
| 2026-12-09 10:00 | 질문의 답 대기 | 2026-12-09 10:05 |

## 이력

### 2026-12-09 09:00 before 1. 이슈 식별자 받기

7번.

### 2026-12-09 11:00 FEAT 4. 리뷰 검증

| 지적한 도구 | 파일:줄 | 내용 | 판정 | 확인한 것 / 부적합 이유 |
|---|---|---|---|---|
| Codex | a.py:1 | 내용 | 적합 | |
EOF
  ORIGINAL=$(cat "$RECORD")
}

check() {
  if eval "$2"; then
    passed=$((passed + 1))
  else
    failed=$((failed + 1))
    echo "실패: $1" >&2
  fi
}

history_part() { sed -n '/^## 이력$/,$p' "$1"; }

reset_record
"$SCRIPT" append 7 "after 1. 테스트·검사 통과" - <<<$'\n모두 통과.\n'
text=$(cat "$RECORD")
check "append 는 앞의 이력을 그대로 두고 맨 아래에 덧붙인다" \
  '[[ "$text" == "$ORIGINAL"$'"'"'\n\n### '"'"'"$TODAY"* ]] && [[ "$text" == *$'"'"' after 1. 테스트·검사 통과\n\n모두 통과.'"'"' ]]'

reset_record
"$SCRIPT" pause 7 "after 3. PR 확인 대기"
check "pause 는 중단 표의 마지막 줄 다음에 줄을 더한다" \
  'grep -A1 "| 2026-12-09 10:05 |$" "$RECORD" | tail -1 | grep -q "^| $TODAY [0-9:]* | after 3. PR 확인 대기 | |$"'
check "pause 는 이력을 건드리지 않는다" \
  '[[ "$(history_part "$RECORD")" == "$(history_part <(echo "$ORIGINAL"))" ]]'

"$SCRIPT" resume 7
check "resume 은 재개 시간이 빈 마지막 중단 줄을 채운다" \
  'grep -q "^| $TODAY [0-9:]* | after 3. PR 확인 대기 | $TODAY [0-9:]* |$" "$RECORD"'
check "resume 은 이력 안의 다른 표를 건드리지 않는다" \
  'grep -q "^| Codex | a.py:1 | 내용 | 적합 | |$" "$RECORD"'

reset_record
check "열린 중단 줄이 없으면 resume 은 실패한다" \
  '! "$SCRIPT" resume 7 2>/dev/null && [[ "$(cat "$RECORD")" == "$ORIGINAL" ]]'
check "resume 실패 메시지" '"$SCRIPT" resume 7 2>&1 | grep -q "재개 시간이 빈 중단"'

reset_record
"$SCRIPT" set 7 PR "https://example.invalid/pull/9"
check "set 은 머리말의 빈 칸을 채운다" \
  'grep -q "^| PR | https://example.invalid/pull/9 |$" "$RECORD" && grep -q "^| 완료 시간 | |$" "$RECORD"'

"$SCRIPT" set 7 "이슈 카테고리" FEAT
check "set 은 채워진 칸을 바꾸지 않는다" \
  '"$SCRIPT" set 7 "이슈 카테고리" FIX 2>&1 | grep -q "이미 채워져" && grep -q "^| 이슈 카테고리 | FEAT |$" "$RECORD"'
check "set 은 세 칸 밖은 채우지 않는다" \
  '"$SCRIPT" set 7 "이슈" x 2>&1 | grep -q "채울 수 있는 칸"'

reset_record
body="$WORK_HISTORY_DIR/body.txt"
printf '본문 한 줄.\n' >"$body"
"$SCRIPT" pause 7 "질문의 답 대기" && "$SCRIPT" resume 7 \
  && "$SCRIPT" set 7 "완료 시간" "$TODAY 18:30" && "$SCRIPT" append 7 "after 6. 최종 기록" "$body"
check "명령줄에서 번호로 기록을 찾아 차례로 고친다" \
  '[[ $(grep -c "| 질문의 답 대기 |" "$RECORD") == 2 ]] && grep -q "^| 완료 시간 | $TODAY 18:30 |$" "$RECORD" && [[ "$(tail -3 "$RECORD")" == *" after 6. 최종 기록"$'"'"'\n\n본문 한 줄.'"'"' ]]'

check "기록이 없는 번호는 실패를 알린다" \
  '"$SCRIPT" resume 8 2>&1 | grep -q "#8 의 기록 파일이 없다"'

echo "$passed passed, $failed failed"
((failed == 0))
