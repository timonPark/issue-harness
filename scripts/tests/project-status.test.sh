#!/usr/bin/env bash
# Tests for scripts/project-status.sh. Each case is a temporary repository with a copy of the script and its own
# CLAUDE.md. A fake gh on PATH answers the calls the script makes and logs each one as a line.
# Run (from the repository root): scripts/tests/project-status.test.sh
set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SCRIPT="$ROOT/scripts/project-status.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
passed=0
failed=0

check() {
  if eval "$2"; then
    passed=$((passed + 1))
  else
    failed=$((failed + 1))
    echo "FAIL: $1" >&2
  fi
}

mkdir -p "$TMP/bin"
cat >"$TMP/bin/gh" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$(printf '%s ' "$@" | tr '\n' ' ')" >>"$FAKE_GH_LOG"
case "$1 $2" in
  "project field-list") cat "$FAKE_GH_FIELDS" ;;
  "project view") echo "PVT_project" ;;
  "issue view") echo "https://github.com/o/r/issues/$3" ;;
  "project item-add") echo "PVTI_item" ;;
  "project item-edit") ;;
  "api graphql") echo "${FAKE_ACTUAL_START:-}" ;;
  *) echo "fake gh: unexpected call: $*" >&2; exit 1 ;;
esac
EOF
chmod +x "$TMP/bin/gh"
export PATH="$TMP/bin:$PATH"

# The fields of a project made as in the install step of README.md.
jq -n '{fields: [
  {id: "F_title", name: "Title"},
  {id: "F_status", name: "Status", options: [
    {id: "O_todo", name: "Todo"}, {id: "O_progress", name: "In Progress"}, {id: "O_done", name: "Done"}]},
  {id: "F_start", name: "Start date"}, {id: "F_target", name: "Target date"},
  {id: "F_actual_start", name: "Actual start"}, {id: "F_actual_finish", name: "Actual finish"}]}' >"$TMP/fields.json"
export FAKE_GH_FIELDS="$TMP/fields.json"

# repo <case> [<line of the settings table>...]: a repository with a copy of the script. Without a line it has no CLAUDE.md.
repo() {
  local dir="$TMP/$1"; shift
  mkdir -p "$dir/scripts"
  cp "$SCRIPT" "$dir/scripts/project-status.sh"
  if (($# > 0)); then
    printf '%s\n' '# Some project' '' '| Item | Value |' '|---|---|' '| Default branch | `main` |' "$@" '| Milestones | none |' >"$dir/CLAUDE.md"
  fi
}

# run <case> <args>...: sets OUT, ERR, CODE and LOG (the gh calls, one per line)
run() {
  local dir="$TMP/$1"; shift
  : >"$TMP/log"
  OUT=$(FAKE_GH_LOG="$TMP/log" "$dir/scripts/project-status.sh" "$@" 2>"$TMP/err")
  CODE=$?
  ERR=$(cat "$TMP/err")
  LOG=$(cat "$TMP/log")
}

called() { grep -qF -- "$1" <<<"$LOG"; }
calls() { grep -cF -- "$1" <<<"$LOG"; }
# uses <owner> <number>: the three calls that name the project name this one
uses() {
  called "project field-list $2 --owner $1 " && called "project view $2 --owner $1 " \
    && called "project item-add $2 --owner $1 " && [[ "$(calls ' --owner ')" == 3 ]]
}
# reads <test name> <owner> <number> <line of the settings table>...
reads() {
  local name=$1 owner=$2 number=$3; shift 3
  form=$((form + 1))
  repo "form$form" "$@"
  run "form$form" 5 done
  check "setting: $name" '[[ $CODE -eq 0 ]] && uses "$owner" "$number"'
}
# refuses <test name> <text the message has> [<line of the settings table>...]
refuses() {
  local name=$1 text=$2; shift 2
  form=$((form + 1))
  repo "form$form" "$@"
  run "form$form" 5 done
  check "setting: $name: exit code 2, nothing printed" '[[ $CODE -eq 2 && -z "$OUT" ]]'
  check "setting: $name: gh is not called" '[[ -z "$LOG" ]]'
  check "setting: $name: the message says what is wrong" '[[ "$ERR" == *"$text"* ]]'
  check "setting: $name: the message names the setting, the file and the form of the url" \
    '[[ "$ERR" == *"\"GitHub project\""* && "$ERR" == *"$TMP/form$form/CLAUDE.md"* && "$ERR" == *"$URL_FORM"* ]]'
}
form=0
URL_FORM='https://github.com/users/<owner>/projects/<number> or https://github.com/orgs/<owner>/projects/<number>'
TODAY=$(date '+%Y-%m-%d')
EDIT="project item-edit --id PVTI_item --project-id PVT_project --field-id"

# A. What the three commands write, with a user's project in the setting.
repo a '| GitHub project | https://github.com/users/octo/projects/7 |'

run a 12 todo 2026-01-01 2026-01-31
check "todo: exits 0, the last line printed" '[[ $CODE -eq 0 && "$OUT" == "#12 → Todo" ]]'
check "todo: the project is the one given" 'uses octo 7'
check "todo: reads up to 100 fields as JSON" 'called "project field-list 7 --owner octo --limit 100 --format json "'
check "todo: adds the issue by its url" 'called "issue view 12 --json url " && called "project item-add 7 --owner octo --url https://github.com/o/r/issues/12 "'
check "todo: Status becomes Todo" 'called "$EDIT F_status --single-select-option-id O_todo "'
check "todo: Start date and Target date are filled" 'called "$EDIT F_start --date 2026-01-01 " && called "$EDIT F_target --date 2026-01-31 "'
check "todo: nothing else is written or read" '[[ "$(calls "project item-edit")" == 3 && "$(calls "api graphql")" == 0 ]]'

run a 12 in-progress
check "in-progress: exits 0, the last line printed" '[[ $CODE -eq 0 && "$OUT" == "#12 → In Progress" ]]'
check "in-progress: the project is the one given" 'uses octo 7'
check "in-progress: Status becomes In Progress" 'called "$EDIT F_status --single-select-option-id O_progress "'
check "in-progress: reads Actual start of the item" 'called "api graphql -f id=PVTI_item -f name=Actual start "'
check "in-progress: an empty Actual start is filled with today" 'called "$EDIT F_actual_start --date $TODAY "'
check "in-progress: nothing else is written" '[[ "$(calls "project item-edit")" == 2 ]]'

FAKE_ACTUAL_START=2026-01-05 run a 12 in-progress
check "in-progress: a filled Actual start is not changed" '[[ $CODE -eq 0 && "$OUT" == "#12 → In Progress" && "$(calls "--date")" == 0 ]]'
check "in-progress: with a filled Actual start only Status is written" '[[ "$(calls "project item-edit")" == 1 ]] && called "$EDIT F_status "'

run a 12 done
check "done: exits 0, the last line printed" '[[ $CODE -eq 0 && "$OUT" == "#12 → Done" ]]'
check "done: the project is the one given" 'uses octo 7'
check "done: Status becomes Done" 'called "$EDIT F_status --single-select-option-id O_done "'
check "done: Actual finish is filled with today" 'called "$EDIT F_actual_finish --date $TODAY "'
check "done: nothing else is written or read" '[[ "$(calls "project item-edit")" == 2 && "$(calls "api graphql")" == 0 ]]'

# B. Fields and arguments: the failures that change nothing.
jq 'del(.fields[] | select(.name == "Actual finish"))' "$TMP/fields.json" >"$TMP/no-finish.json"
FAKE_GH_FIELDS="$TMP/no-finish.json" run a 12 done
check "fields: a missing date field fails with exit code 2 and is named" '[[ $CODE -eq 2 && "$ERR" == *"Project field not found: '"'"'Actual finish'"'"'"* ]]'
check "fields: a missing date field: the issue is not added" '[[ "$(calls "project item-add")" == 0 && "$(calls "project item-edit")" == 0 ]]'
FAKE_GH_FIELDS="$TMP/no-finish.json" run a 12 todo 2026-01-01 2026-01-31
check "fields: a command that does not need the missing field works" '[[ $CODE -eq 0 && "$OUT" == "#12 → Todo" ]]'
jq '(.fields[] | select(.name == "Status") | .options) |= map(select(.name != "Done"))' "$TMP/fields.json" >"$TMP/no-done.json"
FAKE_GH_FIELDS="$TMP/no-done.json" run a 12 done
check "fields: a missing Status option fails with exit code 2 and is named" '[[ $CODE -eq 2 && "$ERR" == *"Status option not found: '"'"'Done'"'"'"* ]]'
check "fields: a missing Status option: the issue is not added" '[[ "$(calls "project item-add")" == 0 && "$(calls "project item-edit")" == 0 ]]'

run a 12 closed
check "arguments: an unknown status fails with exit code 2, gh is not called" '[[ $CODE -eq 2 && "$ERR" == *"todo, in-progress, done"* && -z "$LOG" ]]'
run a 12 todo 2026-01-31 2026-01-01
check "arguments: a start date after the target date fails with exit code 2, gh is not called" '[[ $CODE -eq 2 && "$ERR" == *"YYYY-MM-DD"* && -z "$LOG" ]]'
run a 12 todo 01/01/2026 2026-01-31
check "arguments: a date in another form fails with exit code 2, gh is not called" '[[ $CODE -eq 2 && "$ERR" == *"YYYY-MM-DD"* && -z "$LOG" ]]'
run a 12
check "arguments: one argument fails with the usage, gh is not called" '[[ $CODE -eq 2 && "$ERR" == *"Usage"* && -z "$LOG" ]]'
run a 12 todo 2026-01-01
check "arguments: three arguments fail with the usage, gh is not called" '[[ $CODE -eq 2 && "$ERR" == *"Usage"* && -z "$LOG" ]]'

# C. An organization's project in the setting.
repo c '| GitHub project | https://github.com/orgs/acme-co/projects/12 |'
run c 3 todo 2026-02-01 2026-02-02
check "setting: organization url: todo uses its owner and number" '[[ $CODE -eq 0 && "$OUT" == "#3 → Todo" ]] && uses acme-co 12'
run c 3 in-progress
check "setting: organization url: in-progress uses its owner and number" '[[ $CODE -eq 0 && "$OUT" == "#3 → In Progress" ]] && uses acme-co 12'
run c 3 done
check "setting: organization url: done uses its owner and number" '[[ $CODE -eq 0 && "$OUT" == "#3 → Done" ]] && uses acme-co 12'

# D. The forms the url is written in.
reads "url alone" octo 7 '| GitHub project | https://github.com/users/octo/projects/7 |'
reads "url in backticks" octo 7 '| GitHub project | `https://github.com/users/octo/projects/7` |'
reads "url in <...>" octo 7 '| GitHub project | <https://github.com/users/octo/projects/7> |'
reads "markdown link" octo 7 '| GitHub project | [Team board](https://github.com/users/octo/projects/7) |'
reads "a view of the project" octo 7 '| GitHub project | https://github.com/users/octo/projects/7/views/1 |'
reads "a slash after the number" octo 7 '| GitHub project | https://github.com/users/octo/projects/7/ |'
reads "a query after the number" acme-co 12 '| GitHub project | https://github.com/orgs/acme-co/projects/12?query=is%3Aopen |'
reads "other text in the cell: the first url is used" octo 7 '| GitHub project | The team board, https://github.com/users/octo/projects/7, not https://github.com/users/other/projects/99 |'
reads "an owner with an underscore" octo_corp 7 '| GitHub project | https://github.com/users/octo_corp/projects/7 |'
reads "cells padded by a table formatter" octo 7 '|   GitHub project     |   https://github.com/users/octo/projects/7      |'
reads "a row without spaces around the cells" octo 7 '|GitHub project|https://github.com/users/octo/projects/7|'

# E. More than one row: the first one with a project url is used.
SNIPPET_ROW=$(grep -F '| GitHub project |' "$ROOT/CLAUDE-snippet.md")
check "setting: CLAUDE-snippet.md has one GitHub project row" '[[ "$(grep -cF "| GitHub project |" "$ROOT/CLAUDE-snippet.md")" == 1 ]]'
reads "the shipped snippet row, then a filled row" octo 7 "$SNIPPET_ROW" '| GitHub project | https://github.com/users/octo/projects/7 |'
reads "the placeholder of earlier versions, then a filled row" octo 7 '| GitHub project | <project url. `none` if not used> |' '| GitHub project | https://github.com/users/octo/projects/7 |'
reads "a row with none, then a filled row" octo 7 '| GitHub project | none |' '| GitHub project | https://github.com/users/octo/projects/7 |'
reads "two filled rows: the first" octo 7 '| GitHub project | https://github.com/users/octo/projects/7 |' '| GitHub project | https://github.com/orgs/acme-co/projects/12 |'

# F. The CLAUDE.md is the one of the script's repository, whatever the current folder is.
repo here '| GitHub project | https://github.com/users/octo/projects/7 |'
mkdir -p "$TMP/elsewhere"
printf '%s\n' '| Item | Value |' '|---|---|' '| GitHub project | https://github.com/users/wrong/projects/1 |' >"$TMP/elsewhere/CLAUDE.md"
: >"$TMP/log"
OUT=$(cd "$TMP/elsewhere" && FAKE_GH_LOG="$TMP/log" ../here/scripts/project-status.sh 5 done 2>/dev/null)
CODE=$?
LOG=$(cat "$TMP/log")
check "setting: run from another folder: its own repository's CLAUDE.md is read" '[[ $CODE -eq 0 && "$OUT" == "#5 → Done" ]] && uses octo 7'

# G. No project can be read: exit code 2 before any gh call.
refuses "no CLAUDE.md" "There is no"
refuses "no row" "has no \"GitHub project\" row" '| Gates | none |'
refuses "none" "uses no GitHub project" '| GitHub project | none |'
refuses "none in backticks" "uses no GitHub project" '| GitHub project | `none` |'
refuses "the shipped snippet row" "has no project url" "$SNIPPET_ROW"
check "setting: the shipped snippet row: not taken for none" '[[ "$ERR" != *"uses no GitHub project"* ]]'
refuses "the shipped snippet row, then a row with none" "uses no GitHub project" "$SNIPPET_ROW" '| GitHub project | none |'
refuses "the placeholder of earlier versions" "has no project url" '| GitHub project | <project url. `none` if not used> |'
refuses "a name instead of a url" "has no project url: Team board" '| GitHub project | Team board |'
refuses "the url of a repository" "has no project url" '| GitHub project | https://github.com/octo/widgets |'
refuses "a project url without a number" "has no project url" '| GitHub project | https://github.com/users/octo/projects/ |'
refuses "the form with its placeholders" "has no project url" '| GitHub project | https://github.com/users/<owner>/projects/<number> |'
refuses "an empty cell" "has no project url" '| GitHub project | |'
refuses "the setting written outside a table" "has no \"GitHub project\" row" 'GitHub project: https://github.com/users/octo/projects/7'
repo g '| GitHub project | none |'
run g
check "setting: none comes before the usage, as the unfilled values did" '[[ $CODE -eq 2 && "$ERR" == *"uses no GitHub project"* && "$ERR" != *"Usage"* ]]'

# H. Line endings: CRLF, and a last line without a newline.
repo crlf
printf '%s\r\n' '| Item | Value |' '|---|---|' '| GitHub project | https://github.com/users/octo/projects/7 |' >"$TMP/crlf/CLAUDE.md"
run crlf 5 done
check "setting: CRLF line endings: the url is read" '[[ $CODE -eq 0 ]] && uses octo 7'
printf '%s\r\n' '| Item | Value |' '|---|---|' '| GitHub project | none |' >"$TMP/crlf/CLAUDE.md"
run crlf 5 done
check "setting: CRLF line endings: none is read as none" '[[ $CODE -eq 2 && "$ERR" == *"uses no GitHub project"* && -z "$LOG" ]]'
repo eof
printf '%s' '| GitHub project | https://github.com/users/octo/projects/7 |' >"$TMP/eof/CLAUDE.md"
run eof 5 done
check "setting: the row is the last line and has no newline" '[[ $CODE -eq 0 ]] && uses octo 7'

echo "$passed passed, $failed failed"
((failed == 0))
