#!/usr/bin/env bash
# Tests for scripts/work_history.sh. Record files are created in a temporary folder.
# Run (from the repository root): scripts/tests/work_history.test.sh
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
# #7 Sort search results

| Item | Value |
|---|---|
| Issue | https://example.invalid/issues/7 |
| Category | |
| Finished | |
| PR | |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-09 10:00 | Waiting for an answer | 2026-12-09 10:05 |

## History

### 2026-12-09 09:00 before 1. Receive the issue identifier

#7.

### 2026-12-09 11:00 FEAT 4. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason rejected |
|---|---|---|---|---|
| Codex | a.py:1 | finding | valid | |
EOF
  ORIGINAL=$(cat "$RECORD")
}

check() {
  if eval "$2"; then
    passed=$((passed + 1))
  else
    failed=$((failed + 1))
    echo "FAIL: $1" >&2
  fi
}

history_part() { sed -n '/^## History$/,$p' "$1"; }

reset_record
"$SCRIPT" append 7 "after 1. Tests and checks pass" - <<<$'\nAll passed.\n'
text=$(cat "$RECORD")
check "append keeps earlier history and adds at the end" \
  '[[ "$text" == "$ORIGINAL"$'"'"'\n\n### '"'"'"$TODAY"* ]] && [[ "$text" == *$'"'"' after 1. Tests and checks pass\n\nAll passed.'"'"' ]]'

reset_record
"$SCRIPT" pause 7 "after 3. Waiting for PR review"
check "pause adds a row after the last pauses row" \
  'grep -A1 "| 2026-12-09 10:05 |$" "$RECORD" | tail -1 | grep -q "^| $TODAY [0-9:]* | after 3. Waiting for PR review | |$"'
check "pause does not touch the history" \
  '[[ "$(history_part "$RECORD")" == "$(history_part <(echo "$ORIGINAL"))" ]]'

"$SCRIPT" resume 7
check "resume fills the last pauses row with an empty resume time" \
  'grep -q "^| $TODAY [0-9:]* | after 3. Waiting for PR review | $TODAY [0-9:]* |$" "$RECORD"'
check "resume does not touch other tables in the history" \
  'grep -q "^| Codex | a.py:1 | finding | valid | |$" "$RECORD"'

reset_record
check "resume fails when no pauses row is open" \
  '! "$SCRIPT" resume 7 2>/dev/null && [[ "$(cat "$RECORD")" == "$ORIGINAL" ]]'
check "resume failure message" '"$SCRIPT" resume 7 2>&1 | grep -q "No pause row with an empty resume time"'

reset_record
"$SCRIPT" set 7 PR "https://example.invalid/pull/9"
check "set fills an empty header cell" \
  'grep -q "^| PR | https://example.invalid/pull/9 |$" "$RECORD" && grep -q "^| Finished | |$" "$RECORD"'

"$SCRIPT" set 7 Category FEAT
check "set does not change a filled cell" \
  '"$SCRIPT" set 7 Category FIX 2>&1 | grep -q "already filled" && grep -q "^| Category | FEAT |$" "$RECORD"'
check "set fills only the three cells" \
  '"$SCRIPT" set 7 Issue x 2>&1 | grep -q "Only these cells can be set"'

reset_record
body="$WORK_HISTORY_DIR/body.txt"
printf 'One line of body.\n' >"$body"
"$SCRIPT" pause 7 "Waiting for an answer" && "$SCRIPT" resume 7 \
  && "$SCRIPT" set 7 Finished "$TODAY 18:30" && "$SCRIPT" append 7 "after 6. Final record" "$body"
check "finds the record by number and edits it in turn" \
  '[[ $(grep -c "| Waiting for an answer |" "$RECORD") == 2 ]] && grep -q "^| Finished | $TODAY 18:30 |$" "$RECORD" && [[ "$(tail -3 "$RECORD")" == *" after 6. Final record"$'"'"'\n\nOne line of body.'"'"' ]]'

check "a number without a record reports failure" \
  '"$SCRIPT" resume 8 2>&1 | grep -q "No record file for #8"'

OLD="$WORK_HISTORY_DIR/0009-old-format.md"
# An older format: same shape, other headings and cell names (like the earlier Korean format).
printf '%s\n' "# #9 old" "" "| Field | Content |" "|---|---|" "| Old category | |" "| PR | |" "" \
  "## Stops" "" "| Stopped at | Why | Restarted at |" "|---|---|---|" "" "## Log" >"$OLD"
OLD_TEXT=$(cat "$OLD")
# Each command fails with the missing-section message.
old_format_fails() {
  "$SCRIPT" pause 9 x 2>&1 | grep -q "no '## Pauses' section" || return 1
  "$SCRIPT" resume 9 2>&1 | grep -q "no '## Pauses' section" || return 1
  "$SCRIPT" set 9 PR https://example.invalid/pull/1 2>&1 | grep -q "no '## Pauses' section" || return 1
  "$SCRIPT" set 9 Category FEAT 2>&1 | grep -q "no '## Pauses' section"
}
check "pause, resume and set fail loudly on a record in an older format and leave it as it was" \
  'old_format_fails && [[ "$(cat "$OLD")" == "$OLD_TEXT" ]]'

NEW="$WORK_HISTORY_DIR/0012-search-filter.md"
"$SCRIPT" new 12 search-filter 'Search | filter & "sort" \1' https://example.invalid/issues/12
check "new creates a record in the format" \
  '[[ "$(sed -n 1,12p "$NEW")" == "# #12 Search | filter & \"sort\" \\1"$'"'"'\n\n| Item | Value |\n|---|---|\n| Issue | https://example.invalid/issues/12 |\n| Branch | issue/12-search-filter |\n| Category | |\n'"'"'"| Started | $TODAY "* ]] && grep -q "^| Started | $TODAY [0-9][0-9]:[0-9][0-9] |$" "$NEW" && [[ "$(sed -n 8,18p "$NEW")" == *$'"'"' |\n| Finished | |\n| PR | |\n\n## Pauses\n\n| Paused at | Reason | Resumed at |\n|---|---|---|\n\n## History'"'"' ]]'
"$SCRIPT" set 12 PR https://example.invalid/pull/13 && "$SCRIPT" pause 12 "Waiting for an answer" && "$SCRIPT" resume 12 \
  && "$SCRIPT" append 12 "before 1. Receive the issue identifier" - <<<"#12."
check "set, pause, resume and append work on a record made by new" \
  'grep -q "^| PR | https://example.invalid/pull/13 |$" "$NEW" && grep -q "^| $TODAY [0-9:]* | Waiting for an answer | $TODAY [0-9:]* |$" "$NEW" && [[ "$(tail -1 "$NEW")" == "#12." ]]'

# new exits non-zero, the message contains $1, and no record #13 was created.
new_fails() {
  local want="$1" out
  shift
  out=$("$SCRIPT" new "$@" 2>&1) && return 1
  [[ "$out" == *"$want"* ]] && [[ -z "$(ls "$WORK_HISTORY_DIR" | grep "^0013")" ]]
}

BEFORE=$(cat "$NEW")
check "new fails and leaves the file when a record exists" \
  '! out=$("$SCRIPT" new 12 other-name "Other title" x 2>&1) && [[ "$out" == *"A record file for #12 already exists"* ]] && [[ "$(cat "$NEW")" == "$BEFORE" ]] && [[ ! -e "$WORK_HISTORY_DIR/0012-other-name.md" ]]'
check "new rejects English names with characters other than lowercase, digits and -" \
  'new_fails "English name" 13 Search_Sort "Title" x && new_fails "English name" 13 "a/b" "Title" x'
check "new rejects a non-numeric issue number" \
  'new_fails "must be a number" abc search-sort "Title" x'
check "new rejects an empty title or url" \
  'new_fails "usage" 13 search-sort "" x && new_fails "usage" 13 search-sort "Title" ""'
check "new rejects a multi-line title and a url with spaces or |" \
  'new_fails "one line" 13 search-sort $'"'"'Title\nsecond line'"'"' x && new_fails "issue url" 13 search-sort "Title" "a|b" && new_fails "issue url" 13 search-sort "Title" "a b"'
check "new reports the usage when arguments are missing" \
  'new_fails "usage" 13 search-sort "Title"'

# Hangul: the command fails, the message contains $1 and "English", and the record is unchanged.
# Starts from a fresh record, so a wrongly accepted text does not fail the checks after it.
hangul_fails() {
  local want="$1" out
  shift
  reset_record
  out=$("$SCRIPT" "$@" 2>&1) && return 1
  [[ "$out" == *"English"* && "$out" == *"$want"* ]] && [[ "$(cat "$RECORD")" == "$ORIGINAL" ]]
}

reset_record
check "append rejects a body with Hangul syllables, shows the line and leaves the file" \
  'hangul_fails "두 번째 줄 한글" append 7 "after 1. Tests and checks pass" - <<<$'"'"'First line.\n두 번째 줄 한글\nThird line.'"'"''
check "append rejects a step name with Hangul" \
  'hangul_fails "after 1. 테스트" append 7 "after 1. 테스트" - <<<"Body."'
check "append rejects compatibility jamo, conjoining jamo and jamo extended A and B" \
  'hangul_fails "compat ㅎㅎ" append 7 "x" - <<<"compat ㅎㅎ" && hangul_fails $'"'"'conjoining \xe1\x84\x80'"'"' append 7 "x" - <<<$'"'"'conjoining \xe1\x84\x80'"'"' && hangul_fails "ext-a ꥠ" append 7 "x" - <<<"ext-a ꥠ" && hangul_fails "ext-b ힰ" append 7 "x" - <<<"ext-b ힰ"'
check "append rejects a long body with Hangul on its first line and still shows the message" \
  'hangul_fails "first 한" append 7 "x" - < <(echo "first 한"; for i in $(seq 4000); do echo "padding line of plain text"; done)'
check "pause rejects a reason with Hangul" 'hangul_fails "답변 대기" pause 7 "답변 대기"'
check "set rejects a value with Hangul" 'hangul_fails "기능" set 7 Category "기능"'
check "new rejects a title with Hangul and creates no file" \
  'new_fails "검색 정렬" 13 search-sort "검색 정렬" x && new_fails "English" 13 search-sort "검색 정렬" x'

reset_record
"$SCRIPT" append 7 "after 1. Tests · checks → pass" - <<<"a → b · c — d ≤ e"
"$SCRIPT" pause 7 "Waiting — for → review"
check "text with → · — ≤ and no Hangul is accepted" \
  '[[ "$(tail -1 "$RECORD")" == "a → b · c — d ≤ e" ]] && grep -q " after 1. Tests · checks → pass$" "$RECORD" && grep -q "| Waiting — for → review | |$" "$RECORD"'
# Characters next to the Hangul byte ranges: CJK, kana, bopomofo (shares E3 84 with compatibility jamo), halfwidth katakana.
"$SCRIPT" append 7 "Neighbours" - <<<"日 あ ㄅ ㆐ ｱ"
check "CJK, kana and bopomofo next to the Hangul ranges are accepted" '[[ "$(tail -1 "$RECORD")" == "日 あ ㄅ ㆐ ｱ" ]]'

# One entry per step: append refuses each title, prints it with the reason, and leaves the record unchanged.
joined_steps_fail() {
  local title out
  for title in "$@"; do
    reset_record
    if out=$("$SCRIPT" append 7 "$title" - <<<"Body." 2>&1) || [[ "$out" != *"$title"* || "$out" != *"its own entry"* ]] \
      || [[ "$(cat "$RECORD")" != "$ORIGINAL" ]]; then
      echo "  not refused as expected: $title" >&2
      return 1
    fi
  done
}
# append accepts each title: the entry is at the end of the record.
titles_pass() {
  local title
  for title in "$@"; do
    reset_record
    if ! "$SCRIPT" append 7 "$title" - <<<"Body." || [[ "$(tail -3 "$RECORD")" != "### $TODAY "*" $title"$'\n\nBody.' ]]; then
      echo "  not accepted: $title" >&2
      return 1
    fi
  done
}

check "append rejects a range of steps joined by -" 'joined_steps_fail "before 1-5. Receive and read"'
check "append rejects a range of steps joined by an en dash" 'joined_steps_fail "before 7–9. Category, past records, plan"'
check "append rejects a range of steps joined by ~" 'joined_steps_fail "before 7~9. Category, past records, plan"'
check "append rejects steps joined by a comma" 'joined_steps_fail "before 7, 8. Category, past records"'
check "append rejects steps joined by and" 'joined_steps_fail "before 7 and 8. Category, past records"'
check "append rejects steps joined by a middle dot, each with its part" 'joined_steps_fail "DOCS 1 · after 1. Write the documents · checks"'
check "append rejects a range of steps in a title without a full stop" 'joined_steps_fail "before 1-5 Receive"'
check "append rejects steps joined by &, / and to" \
  'joined_steps_fail "before 7 & 8. Category" "before 7/8. Category" "before 7 to 9. Category"'
check "append rejects joined steps with two digits, other spacing, other case and a list" \
  'joined_steps_fail "before 9-10. Plan" "after 3 - 4. Review" "After 3-4. Review" "before 7, 8, and 9. Plan" "FEAT 5 and FEAT 6. Verify, apply"'
check "append accepts a title with one step number" \
  'titles_pass "before 6. Brainstorming" "DOCS 1. Write the documents" "after 2. Commit · push · PR"'
check "append accepts a title without a step number" \
  'titles_pass "Correction" "Correction of 2026-12-22" "Notes after 2026-12-22" "Merge conflicts with #12, #13"'
check "append accepts one step number joined to a longer number" 'titles_pass "after 2 - 2026-12-22 retry"'
check "append accepts hyphens and numbers after the first full stop" \
  'titles_pass "after 6. Final record (correction)" "after 2. Commit · push · PR - retry 2-3" "after 1. Tests of before 7-9"'
reset_record
printf '\n### 2026-12-09 12:00 before 7-9. Category, past records, plan\n\nOld.\n' >>"$RECORD"
OLD_TITLE_TEXT=$(cat "$RECORD")
"$SCRIPT" append 7 "after 1. Tests and checks pass" - <<<"Body."
check "append adds to a record that already has an entry for several steps" \
  '[[ "$(cat "$RECORD")" == "$OLD_TITLE_TEXT"$'"'"'\n\n### '"'"'"$TODAY "*" after 1. Tests and checks pass"$'"'"'\n\nBody.'"'"' ]]'

# check: scans whole files, needs no record number, and never changes a file.
CLEAN="$WORK_HISTORY_DIR/clean.md"
DIRTY="$WORK_HISTORY_DIR/dirty.md"
printf '%s\n' "# Clean" "a → b · c — d ≤ e" "日 あ ㄅ" >"$CLEAN"
{ echo "# Dirty"; for i in $(seq 3000); do echo "plain line"; done; echo "late 한글 line"; echo "tail"; } >"$DIRTY"
CLEAN_TEXT=$(cat "$CLEAN")
DIRTY_TEXT=$(cat "$DIRTY")
check "check on clean files exits 0 and prints nothing" \
  'out=$("$SCRIPT" check "$CLEAN" "$CLEAN" 2>&1) && [[ -z "$out" ]]'
check "check finds Hangul far down a long file with file, line number and line" \
  '! out=$("$SCRIPT" check "$DIRTY" 2>&1) && [[ "$out" == *"$DIRTY:3002: late 한글 line"* && "$out" == *"English"* ]]'
DIRTY2="$WORK_HISTORY_DIR/dirty2.md"
printf '%s\n' "# Second" "두 번째 파일" >"$DIRTY2"
check "check on several files reports each file with Hangul and fails" \
  '! out=$("$SCRIPT" check "$CLEAN" "$DIRTY" "$RECORD" "$DIRTY2" 2>&1) && [[ "$out" == *"$DIRTY:3002:"* && "$out" == *"$DIRTY2:2: 두 번째 파일"* && "$out" != *"$CLEAN:"* ]]'
check "check reports a path that is not a regular file" \
  '! out=$("$SCRIPT" check "$WORK_HISTORY_DIR" 2>&1) && [[ "$out" == *"Not a file: $WORK_HISTORY_DIR"* ]]'
check "check reports a missing file and fails" \
  '! out=$("$SCRIPT" check "$CLEAN" "$WORK_HISTORY_DIR/missing.md" 2>&1) && [[ "$out" == *"missing.md"* ]]'
check "check never changes a file" \
  '"$SCRIPT" check "$CLEAN" "$DIRTY" >/dev/null 2>&1; [[ "$(cat "$CLEAN")" == "$CLEAN_TEXT" && "$(cat "$DIRTY")" == "$DIRTY_TEXT" ]]'
check "check without files reports the usage" \
  '! out=$("$SCRIPT" check 2>&1) && [[ "$out" == *"usage"* ]]'

echo "$passed passed, $failed failed"
((failed == 0))
