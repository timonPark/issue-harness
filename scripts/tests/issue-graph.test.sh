#!/usr/bin/env bash
# Tests for scripts/issue-graph.sh. A fake gh on PATH serves fixed issue JSON from a temporary folder.
# Run (from the repository root): scripts/tests/issue-graph.test.sh
set -u

SCRIPT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/issue-graph.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
REPO=https://github.com/o/r/issues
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

# The fake gh answers only `gh issue view <number or url> --json <fields>` with <issue number>.json.
mkdir -p "$TMP/bin"
cat >"$TMP/bin/gh" <<'EOF'
#!/usr/bin/env bash
[[ "$1 $2" == "issue view" && "$4" == "--json" ]] || { echo "fake gh: unexpected call: $*" >&2; exit 1; }
file="$FAKE_GH_DIR/${3##*/}.json"
[[ -f "$file" ]] || { echo "fake gh: no issue $3" >&2; exit 1; }
cat "$file"
EOF
chmod +x "$TMP/bin/gh"
export PATH="$TMP/bin:$PATH"

# epic <case> <number> <sub-issue number>...
epic() {
  local dir="$TMP/$1" n=$2; shift 2
  mkdir -p "$dir"
  jq -n --argjson n "$n" --arg r "$REPO" '{number: $n, title: "Epic \($n)", url: "\($r)/\($n)",
    subIssues: {nodes: [$ARGS.positional[] | {number: tonumber, url: "\($r)/\(.)"}]}}' --args "$@" >"$dir/$n.json"
}

# sub <case> <number> <OPEN|CLOSED> <title> <blocker>... where a blocker is <number or url>=<OPEN|CLOSED>
sub() {
  local dir="$TMP/$1" n=$2 state=$3 title=$4; shift 4
  jq -n --argjson n "$n" --arg s "$state" --arg t "$title" --arg r "$REPO" '
    {number: $n, title: $t, state: $s, url: "\($r)/\($n)",
     blockedBy: {nodes: [$ARGS.positional[] | split("=") as [$ref, $st]
       | (if ($ref | test("^[0-9]+$")) then "\($r)/\($ref)" else $ref end) as $u
       | {number: ($u | split("/") | last | tonumber), state: $st, title: "Blocker \($ref)", url: $u}]}}' \
    --args "$@" >"$dir/$n.json"
}

# run <case> <args>...: sets OUT, ERR and CODE
run() {
  local dir="$TMP/$1"; shift
  OUT=$(FAKE_GH_DIR="$dir" TMPDIR="$TMP/tmpdir" "$SCRIPT" "$@" 2>"$TMP/err")
  CODE=$?
  ERR=$(cat "$TMP/err")
}

# group_of <html file> <issue label>: the data-group of the issue's line in the group list
group_of() { grep -o "<li data-group=\"[^\"]*\" data-issue=\"$2\"" "$1" | sed 's/<li data-group="\([^"]*\)".*/\1/'; }
has_box() { grep -q "<g class=\"box $3\" data-issue=\"$2\"" "$1"; }
has_arrow() { grep -q "<path class=\"arrow$4\" data-from=\"$2\" data-to=\"$3\"" "$1"; }
arrow_count() { grep -c '<path class="arrow' "$1"; }

mkdir -p "$TMP/tmpdir"

# A. No blockers: every open sub-issue is in the first start group, no arrows.
epic a 1 2 3 4
sub a 2 OPEN 'Title with <b> & "quotes"'
sub a 3 OPEN 'Three'
sub a 4 OPEN 'Four'
run a 1 "$TMP/a.html"
check "no blockers: exits 0" '[[ $CODE -eq 0 ]]'
check "no blockers: prints only the output path" '[[ "$OUT" == "$TMP/a.html" ]]'
check "no blockers: writes the file" '[[ -s "$TMP/a.html" ]]'
check "no blockers: a box per sub-issue" 'has_box "$TMP/a.html" "#2" open && has_box "$TMP/a.html" "#3" open && has_box "$TMP/a.html" "#4" open'
check "no blockers: all in start group 1" '[[ "$(group_of "$TMP/a.html" "#2") $(group_of "$TMP/a.html" "#3") $(group_of "$TMP/a.html" "#4")" == "start-1 start-1 start-1" ]]'
check "no blockers: no arrows" '[[ "$(arrow_count "$TMP/a.html")" == 0 ]]'
check "no blockers: no second start group" '! grep -q "data-group=\"start-2\"" "$TMP/a.html"'
check "titles are escaped" 'grep -q "Title with &lt;b&gt; &amp; &quot;quotes&quot;" "$TMP/a.html" && ! grep -q "Title with <b>" "$TMP/a.html"'
check "standalone: no external script or stylesheet" '! grep -Eq "<script[^>]+src=|<link[^>]+href=" "$TMP/a.html"'

# B. A closed sub-issue, a closed blocker inside and outside the epic, and a chain.
epic b 10 11 12 13 14
sub b 11 CLOSED 'Eleven'
sub b 12 OPEN 'Twelve' 11=CLOSED
sub b 13 OPEN 'Thirteen' 12=OPEN
sub b 14 OPEN 'Fourteen' 99=CLOSED
run b 10 "$TMP/b.html"
check "closed: exits 0" '[[ $CODE -eq 0 ]]'
check "closed sub-issue: drawn as a closed box" 'has_box "$TMP/b.html" "#11" closed'
check "closed sub-issue: in no start group" '[[ -z "$(group_of "$TMP/b.html" "#11")" ]]'
check "closed blocker: blocked issue can start" '[[ "$(group_of "$TMP/b.html" "#12")" == start-1 ]]'
check "closed blocker: arrow still drawn" 'has_arrow "$TMP/b.html" "#11" "#12" " done"'
check "open blocker: next start group" '[[ "$(group_of "$TMP/b.html" "#13")" == start-2 ]]'
check "open blocker: arrow" 'has_arrow "$TMP/b.html" "#12" "#13" ""'
check "closed outside blocker: blocked issue can start" '[[ "$(group_of "$TMP/b.html" "#14")" == start-1 ]]'
check "closed outside blocker: marked as outside" 'has_box "$TMP/b.html" "#99" "closed outside"'
check "closed outside blocker: arrow" 'has_arrow "$TMP/b.html" "#99" "#14" " done"'
check "closed: three arrows" '[[ "$(arrow_count "$TMP/b.html")" == 3 ]]'

# C. An open blocker outside the epic, in another repository, and an issue waiting behind it.
epic c 20 21 22 23 24
sub c 21 OPEN 'Twenty-one' https://github.com/x/y/issues/5=OPEN
sub c 22 OPEN 'Twenty-two' 21=OPEN
sub c 23 OPEN 'Twenty-three'
sub c 24 OPEN 'Twenty-four' 23=OPEN
run c 20 "$TMP/c.html"
check "outside: exits 0" '[[ $CODE -eq 0 ]]'
check "outside: box marked outside with its repository" 'has_box "$TMP/c.html" "x/y#5" "open outside"'
check "outside: waiting group" '[[ "$(group_of "$TMP/c.html" "#21")" == waiting-outside ]]'
check "outside: waiting group names the outside issue" 'grep -q "data-issue=\"#21\">.*waits for x/y#5" "$TMP/c.html"'
check "outside: issue behind it also waits, naming what it waits for" '[[ "$(group_of "$TMP/c.html" "#22")" == waiting-outside ]] && grep -q "data-issue=\"#22\">.*waits for #21" "$TMP/c.html"'
check "outside: free issue starts" '[[ "$(group_of "$TMP/c.html" "#23")" == start-1 ]]'
check "outside: second start group after the free issue" '[[ "$(group_of "$TMP/c.html" "#24")" == start-2 ]]'
check "outside: a waiting issue is listed once when there are two start groups" '[[ "$(grep -c "data-group=\"[^\"]*\" data-issue=\"#21\"" "$TMP/c.html")" == 1 ]]'
check "outside: arrow from the outside issue" 'has_arrow "$TMP/c.html" "x/y#5" "#21" " outside"'

# D. A cycle: the file is still written, the cycle printed, exit non-zero.
epic d 30 31 32 33 34
sub d 31 OPEN 'Thirty-one' 32=OPEN
sub d 32 OPEN 'Thirty-two' 31=OPEN
sub d 33 OPEN 'Thirty-three' 32=OPEN
sub d 34 OPEN 'Thirty-four'
run d 30 "$TMP/d.html"
check "cycle: exits non-zero" '[[ $CODE -ne 0 ]]'
check "cycle: still writes the file and prints its path" '[[ -s "$TMP/d.html" && "$OUT" == "$TMP/d.html" ]]'
check "cycle: prints the issues in the cycle" '[[ "$ERR" == *"#31"* && "$ERR" == *"#32"* && "$ERR" != *"#33"* ]]'
check "cycle: issues in the cycle are marked" '[[ "$(group_of "$TMP/d.html" "#31") $(group_of "$TMP/d.html" "#32")" == "cycle cycle" ]]'
check "cycle: issue blocked by the cycle is not in it" '[[ "$(group_of "$TMP/d.html" "#33")" == blocked-by-cycle ]]'
check "cycle: free issue starts" '[[ "$(group_of "$TMP/d.html" "#34")" == start-1 ]]'
check "cycle: cycle arrows marked" 'has_arrow "$TMP/d.html" "#32" "#31" " cycle" && has_arrow "$TMP/d.html" "#31" "#32" " cycle"'
check "cycle: arrow out of the cycle not marked" 'has_arrow "$TMP/d.html" "#32" "#33" ""'

# F. A cycle where one member also waits on an open issue outside the epic: still a cycle.
epic f 60 61 62
sub f 61 OPEN 'Sixty-one' 62=OPEN https://github.com/x/y/issues/5=OPEN
sub f 62 OPEN 'Sixty-two' 61=OPEN
run f 60 "$TMP/f.html"
check "cycle with an outside blocker: exits non-zero" '[[ $CODE -ne 0 && "$ERR" == *"#61"* && "$ERR" == *"#62"* ]]'
check "cycle with an outside blocker: both in the cycle" '[[ "$(group_of "$TMP/f.html" "#61") $(group_of "$TMP/f.html" "#62")" == "cycle cycle" ]]'

# G. Two cycles joined by one arrow: the joining arrow is not marked as a cycle.
epic g 70 71 72 73 74
sub g 71 OPEN 'Seventy-one' 72=OPEN
sub g 72 OPEN 'Seventy-two' 71=OPEN
sub g 73 OPEN 'Seventy-three' 72=OPEN 74=OPEN
sub g 74 OPEN 'Seventy-four' 73=OPEN
run g 70 "$TMP/g.html"
check "joined cycles: arrows inside each cycle marked" 'has_arrow "$TMP/g.html" "#71" "#72" " cycle" && has_arrow "$TMP/g.html" "#74" "#73" " cycle"'
check "joined cycles: joining arrow not marked" 'has_arrow "$TMP/g.html" "#72" "#73" ""'

# H. A sub-issue in another repository is labelled with its repository.
epic h 80 81
jq '.subIssues.nodes = [{number: 81, url: "https://github.com/x/y/issues/81"}]' "$TMP/h/80.json" >"$TMP/h/epic.json" && mv "$TMP/h/epic.json" "$TMP/h/80.json"
jq -n '{number: 81, title: "Elsewhere", state: "OPEN", url: "https://github.com/x/y/issues/81", blockedBy: {nodes: []}}' >"$TMP/h/81.json"
run h 80 "$TMP/h.html"
check "sub-issue in another repository: labelled with it" '[[ $CODE -eq 0 && "$(group_of "$TMP/h.html" "x/y#81")" == start-1 ]]'

# I. The embedded data has every box, so another tool can draw from it.
graph_data() { sed -n 's/.*<script type="application\/json" id="graph-data">\(.*\)<\/script>.*/\1/p' "$1"; }
check "graph data: parses as JSON" 'graph_data "$TMP/b.html" | jq -e . >/dev/null'
check "graph data: closed sub-issue box with title and state" 'graph_data "$TMP/b.html" | jq -e "[.columns[].boxes[] | select(.label == \"#11\")] | .[0] | .title == \"Eleven\" and .state == \"CLOSED\"" >/dev/null'
check "graph data: outside box" 'graph_data "$TMP/b.html" | jq -e "any(.columns[].boxes[]; .label == \"#99\" and .kind == \"outside\")" >/dev/null'
check "graph data: groups and arrows" 'graph_data "$TMP/b.html" | jq -e "(.groups | map(.id)) == [\"start-1\", \"start-2\"] and (.arrows | length) == 3" >/dev/null'

# E. Default output path, arguments and an epic without sub-issues.
run a 1
check "default output: under TMPDIR, named after the epic" '[[ $CODE -eq 0 && "$OUT" == "$TMP/tmpdir/issue-graph-1.html" && -s "$OUT" ]]'
run a
check "no argument: fails with usage" '[[ $CODE -ne 0 && "$ERR" == *"Usage"* ]]'
run a abc
check "epic number must be a number" '[[ $CODE -ne 0 && -z "$OUT" ]]'
epic e 40
run e 40 "$TMP/e.html"
check "epic without sub-issues: fails, writes nothing" '[[ $CODE -ne 0 && "$ERR" == *"no sub-issues"* && ! -e "$TMP/e.html" ]]'

echo "$passed passed, $failed failed"
((failed == 0))
