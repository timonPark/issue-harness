#!/usr/bin/env bash
# Create and edit issue records in work_history. Format and rules: work_history/README.md.
# Usage (from the repository root):
#   scripts/work_history.sh new    <number> <English name> "<issue title>" <issue url>
#   scripts/work_history.sh append <number> "<part step. name>" <body file or ->
#   scripts/work_history.sh pause  <number> "<reason>"
#   scripts/work_history.sh resume <number>
#   scripts/work_history.sh set    <number> <Category | Finished | PR> <value>
#   scripts/work_history.sh check  <file>...
# Times are the current time (YYYY-MM-DD HH:MM). Tables are edited only inside the "## Pauses"
# section, header cells are filled only when empty, and earlier history is never changed.
# Records are in English: text containing Hangul is refused and nothing is changed. check scans
# whole files (records and the mistake book edited by hand) with the same test and changes nothing.
# Each step gets its own entry: append refuses a title that names more than one step ("before 1-5.").
# Uses only bash, awk and date, so it runs whatever the repository's language.
# The record folder can be changed with WORK_HISTORY_DIR (for tests).
set -euo pipefail

RECORD_DIR="${WORK_HISTORY_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/work_history}"
USAGE="See the usage at the top of scripts/work_history.sh"

fail() { echo "$1" >&2; exit 1; }
now_text() { date '+%Y-%m-%d %H:%M'; }

# Hangul as UTF-8 bytes: syllables and jamo extended B (U+AC00–D7FF), jamo (U+1100–11FF),
# compatibility jamo (U+3130–318F) and jamo extended A (U+A960–A97F). Matched byte by byte
# under LC_ALL=C, so the result does not depend on the locale or on which awk is installed.
HANGUL_BYTES='\352[\260-\277]|[\353\354][\200-\277]|\355[\200-\237]|\341[\204-\207]|\343\204[\260-\277]|\343\205[\200-\277]|\343\206[\200-\217]|\352\245[\240-\277]'

# Print "<line number><TAB><line>" for the first line with Hangul in the files given, or standard input.
# Reads the whole input (no early exit), so a long text is not cut off by SIGPIPE under pipefail.
first_hangul() {
  LC_ALL=C awk -v re="$HANGUL_BYTES" '!found && $0 ~ re { print FNR "\t" $0; found = 1 }' "$@"
}

# Fail when the text ($2) contains Hangul, showing the first line that does. $1 names the text.
reject_hangul() {
  local hit
  hit=$(first_hangul <<<"$2")
  [[ -z "$hit" ]] || fail "The record must be in English. Hangul in the $1: ${hit#*$'\t'}"
}

# Two step numbers joined in a title: a part name and a number, one or more joiners, and another
# number with or without its own part name ("before 1-5", "DOCS 1 · after 1"). Lowercase, matched
# byte by byte as above; \342\200\223 is the en dash and \302\267 the middle dot.
STEP_PART='(before|after|feat|fix|refactor|data|docs|chore|research)[ \t]+'
STEP_JOINER='(-|\342\200\223|~|,|\302\267|&|/|and|to)[ \t]*'
JOINED_STEPS="(^|[^a-z])${STEP_PART}[0-9][0-9]?[ \t]*(${STEP_JOINER})+(${STEP_PART})?[0-9][0-9]?([^0-9a-z]|\$)"

# Fail when the entry title names more than one step. Only the part before the first full stop is
# read (the whole title if it has none), so numbers in the step name or after it are accepted.
reject_joined_steps() {
  TITLE="$1" LC_ALL=C awk -v re="$JOINED_STEPS" '
    BEGIN { head = tolower(ENVIRON["TITLE"]); sub(/[.].*/, "", head); exit (head ~ re) }' \
    || fail "The title names more than one step: $1
Each step gets its own entry, added when that step ends."
}

# Check whole files for Hangul without changing them. For each file with Hangul, print
# "<file>:<line number>: <line>" for its first such line. Fails if any file has Hangul or is missing.
check_files() {
  local file hit bad=0
  for file in "$@"; do
    if [[ ! -e "$file" ]]; then
      echo "No such file: $file" >&2; bad=1; continue
    elif [[ ! -f "$file" ]]; then
      echo "Not a file: $file" >&2; bad=1; continue
    fi
    hit=$(first_hangul "$file")
    if [[ -n "$hit" ]]; then
      echo "$file:${hit%%$'\t'*}: ${hit#*$'\t'}" >&2; bad=1
    fi
  done
  ((bad == 0)) || fail "Records and the mistake book must be in English. Fix the lines above."
}

# Put the record files starting with the 4-digit number into MATCHES.
records_for() {
  [[ "$1" =~ ^[0-9]+$ ]] || fail "The issue number must be a number: $1"
  shopt -s nullglob
  MATCHES=("$RECORD_DIR/$(printf '%04d' "$((10#$1))")"-*.md)
  shopt -u nullglob
}

find_record() {
  records_for "$1"
  ((${#MATCHES[@]} == 0)) && fail "No record file for #$1"
  ((${#MATCHES[@]} > 1)) && fail "More than one record file for #$1"
  echo "${MATCHES[0]}"
}

# Create a new record in the work_history/README.md format. Fails without changing anything if a record with the same number exists.
new_record() {
  local number="$1" name="$2" title="$3" url="$4" file
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "The English name uses only lowercase letters, digits and -: $name"
  [[ -n "$title" && -n "$url" ]] || fail "$USAGE"
  [[ "$title" != *$'\n'* ]] || fail "The issue title must be one line"
  reject_hangul "issue title" "$title"
  [[ "$url" =~ ^[^[:space:]|]+$ ]] || fail "The issue url must not contain spaces or |: $url"
  records_for "$number"
  ((${#MATCHES[@]} == 0)) || fail "A record file for #$number already exists: ${MATCHES[0]}"
  file="$RECORD_DIR/$(printf '%04d' "$((10#$number))")-$name.md"
  # set -C: do not overwrite a file that appeared after the check.
  (set -C; printf '%s\n' \
    "# #$((10#$number)) $title" "" "| Item | Value |" "|---|---|" \
    "| Issue | $url |" "| Branch | issue/$((10#$number))-$name |" "| Category | |" \
    "| Started | $(now_text) |" "| Finished | |" "| PR | |" "" \
    "## Pauses" "" "| Paused at | Reason | Resumed at |" "|---|---|---|" "" "## History" >"$file") \
    || fail "Cannot create the record file: $file"
  echo "$file"
}

# Replace the file with awk's output. If awk fails, the file is left as it was.
rewrite() {
  local file="$1" tmp
  shift
  tmp=$(mktemp)
  if awk "$@" "$file" >"$tmp"; then
    cat "$tmp" >"$file"
    rm -f "$tmp"
  else
    rm -f "$tmp"
    exit 1
  fi
}

# Append a `### <time> <title>` entry at the end of the history. Blank lines around the body are dropped.
append_entry() {
  local file="$1" body
  body=$(if [[ "$3" == "-" ]]; then cat; else cat -- "$3"; fi) || fail "Cannot read the body file: $3"
  reject_hangul "step name" "$2"
  reject_joined_steps "$2"
  reject_hangul "body" "$body"
  TITLE="$2" NOW="$(now_text)" BODY="$body" rewrite "$file" '
    { lines[NR] = $0 }
    END {
      n = NR; while (n > 0 && lines[n] == "") n--
      for (i = 1; i <= n; i++) print lines[i]
      print ""; print "### " ENVIRON["NOW"] " " ENVIRON["TITLE"]; print ""
      m = split(ENVIRON["BODY"], b, "\n")
      s = 1; while (s <= m && b[s] ~ /^[ \t]*$/) s++
      e = m; while (e >= s && b[e] ~ /^[ \t]*$/) e--
      for (i = s; i <= e; i++) print b[i]
    }'
}

# Reads twice: first finds the line to change inside the "## Pauses" section, then rewrites.
PAUSE_SECTION='
  function in_pause() {
    if ($0 == "## Pauses") { inside = 1; return 0 }
    if (inside && $0 ~ /^## /) inside = 0
    return inside
  }'

# Add `| time | reason | |` after the last row of the pauses table.
add_pause() {
  reject_hangul "reason" "$2"
  REASON="$2" NOW="$(now_text)" rewrite "$1" "$PAUSE_SECTION"'
    NR == FNR { if (in_pause() && $0 ~ /^\|/) row = FNR; next }
    FNR == 1 { if (!row) { print "The record has no '\''## Pauses'\'' section" > "/dev/stderr"; exit 1 } }
    { print }
    FNR == row { print "| " ENVIRON["NOW"] " | " ENVIRON["REASON"] " | |" }' "$1"
}

# Fill the last pauses row whose resume time is empty with the current time.
fill_resume() {
  NOW="$(now_text)" rewrite "$1" "$PAUSE_SECTION"'
    NR == FNR { if ($0 == "## Pauses") seen = 1; line = $0; sub(/[ \t]+$/, "", line); if (in_pause() && line ~ /\| \|$/) row = FNR; next }
    FNR == 1 && !seen { print "The record has no '\''## Pauses'\'' section" > "/dev/stderr"; exit 1 }
    FNR == 1 { if (!row) { print "No pause row with an empty resume time" > "/dev/stderr"; exit 1 } }
    FNR == row { sub(/[ \t]+$/, ""); $0 = substr($0, 1, length($0) - 3) "| " ENVIRON["NOW"] " |" }
    { print }' "$1"
}

# Fill an empty cell of the header table (before "## Pauses"). A filled cell is never changed.
# A record without "## Pauses" (an older format) fails, so a cell with the same name there is not filled.
set_header() {
  case "$2" in
    "Category" | "Finished" | "PR") ;;
    *) fail "Only these cells can be set: Category, Finished, PR: $2" ;;
  esac
  reject_hangul "value" "$3"
  CELL="$2" VALUE="$3" rewrite "$1" '
    BEGIN { prefix = "| " ENVIRON["CELL"] " |" }
    $0 == "## Pauses" { header_done = 1 }
    !header_done && !found && index($0, prefix) == 1 {
      found = 1; line = $0; gsub(/[ \t]+$/, "", line)
      if (line != prefix " |") { print "The '\''" ENVIRON["CELL"] "'\'' cell is already filled: " $0 > "/dev/stderr"; failed = 1; exit 1 }
      $0 = prefix " " ENVIRON["VALUE"] " |"
    }
    { print }
    END {
      if (failed) exit 1
      if (!header_done) { print "The record has no '\''## Pauses'\'' section" > "/dev/stderr"; exit 1 }
      if (!found) { print "The header has no '\''" ENVIRON["CELL"] "'\'' cell" > "/dev/stderr"; exit 1 }
    }'
}

(($# >= 2)) || fail "$USAGE"
if [[ "$1" == "new" ]]; then
  (($# == 5)) || fail "$USAGE"
  new_record "$2" "$3" "$4" "$5"
  exit 0
fi
if [[ "$1" == "check" ]]; then
  shift
  check_files "$@"
  exit 0
fi
command="$1"
file=$(find_record "$2")
case "$command:$#" in
  append:4) append_entry "$file" "$3" "$4" ;;
  pause:3) add_pause "$file" "$3" ;;
  resume:2) fill_resume "$file" ;;
  set:4) set_header "$file" "$3" "$4" ;;
  *) fail "$USAGE" ;;
esac
