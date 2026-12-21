#!/usr/bin/env bash
# Draw an epic's sub-issues and their blockers as one standalone HTML file, for the user to confirm
# the order before work starts (registration step 10 in docs/issue-workflow/registration.md).
# Usage (from the repository root): scripts/issue-graph.sh <epic number> [output file]
#   The output file defaults to ${TMPDIR:-/tmp}/issue-graph-<epic number>.html. Prints its path.
# The file has a box per sub-issue (number, title, open/closed), an arrow per blocker (blockers outside
# the epic are boxes marked as outside), and the start groups: open issues with no open blocker first,
# then the ones they unblock, and so on. Closed sub-issues are in no group. Open issues waiting on an
# open issue outside the epic, or behind such an issue, are in a "waiting outside" group. On a blocker
# cycle the file is still written with the cycle marked, the issues in it are printed, and it exits 1.
# The same data is embedded as JSON (<script id="graph-data">) for drawing it with another tool.
# Uses only bash, gh and jq, so it runs whatever the repository's language.
set -euo pipefail

USAGE="Usage: scripts/issue-graph.sh <epic number> [output file]"
fail() { echo "$1" >&2; exit 2; }

(($# >= 1 && $# <= 2)) || fail "$USAGE"
EPIC="$1"
[[ "$EPIC" =~ ^[0-9]+$ ]] || fail "The epic number must be a number: $EPIC"
TEMP_DIR="${TMPDIR:-/tmp}"
OUTPUT="${2:-${TEMP_DIR%/}/issue-graph-$EPIC.html}"

epic_json=$(gh issue view "$EPIC" --json number,title,url,subIssues)
[[ "$(jq '.subIssues.nodes | length' <<<"$epic_json")" != 0 ]] || fail "Epic #$EPIC has no sub-issues"

# Sub-issues are read by url, so a sub-issue in another repository is read from there.
subs_json=$(jq -r '.subIssues.nodes[].url' <<<"$epic_json" | while IFS= read -r url; do
  gh issue view "$url" --json number,title,state,url,blockedBy
done | jq -s '.')

# Build the model: boxes, arrows, groups and columns.
# shellcheck disable=SC2016
MODEL_JQ='
def repo_of: split("/issues/")[0];
($epic.url | repo_of) as $home
| def issue_label: (if (.url | repo_of) == $home then "#\(.number)" else "\(.url | repo_of | split("/") | .[-2:] | join("/"))#\(.number)" end);
($subs | map(.url)) as $inside
| def inside: . as $u | any($inside[]; . == $u);
($subs | map({url, label: issue_label, title, state,
    blockers: [.blockedBy.nodes[] | {url, label: issue_label, title, state, outside: (.url | inside | not)}]})) as $nodes
| ($nodes | map(select(.state == "OPEN"))) as $open
| def open_inside: [.blockers[] | select(.state == "OPEN" and (.outside | not)) | .url];
  def open_outside: [.blockers[] | select(.state == "OPEN" and .outside) | .label];
  def by_url($u): $nodes[] | select(.url == $u);

# Blocker cycles first: an open issue is in a cycle when its open blockers inside the epic lead back to it.
  def edges($u): [by_url($u) | open_inside[]];
  def reach($u):
    {seen: [], todo: edges($u)}
    | until((.todo | length) == 0;
        .todo[0] as $h | .todo |= .[1:]
        | if any(.seen[]; . == $h) then . else .seen += [$h] | .todo += edges($h) end)
    | .seen;
[$open[] | .url | select(. as $u | any(reach($u)[]; . == $u))] as $cycle
| def in_cycle: . as $u | any($cycle[]; . == $u);

# Place the other open issues in start groups (layer) or the waiting group (wait: what each waits for).
  def step:
    reduce $open[] as $n (.;
      . as $st
      | if $st.layer[$n.url] != null or $st.wait[$n.url] != null or ($n.url | in_cycle) then .
        else ($n | open_outside) as $ob | ($n | open_inside) as $ib
        | if ($ob | length) > 0 then .wait[$n.url] = $ob
          elif any($ib[]; $st.wait[.] != null) then .wait[$n.url] = [$ib[] | select($st.wait[.] != null) | by_url(.).label]
          elif all($ib[]; $st.layer[.] != null) then .layer[$n.url] = (([$ib[] | $st.layer[.]] | max // 0) + 1)
          else . end
        end);
  def settle: step as $next | if $next == . then . else $next | settle end;
({layer: {}, wait: {}} | settle) as $placed

# Open issues left over, outside the cycle, are blocked by it.
| [$open[] | select($placed.layer[.url] == null and $placed.wait[.url] == null and (.url | in_cycle | not)) | .url] as $rest
| def in_rest: . as $u | any($rest[]; . == $u);

([$placed.layer[]] | max // 0) as $layers
| [ (range(1; $layers + 1) as $k
      | {id: "start-\($k)", name: (if $k == 1 then "Start group 1 (can start now)" else "Start group \($k)" end),
         issues: [$open[] | select($placed.layer[.url] == $k)]}),
    {id: "waiting-outside", name: "Waiting outside", issues: [$open[] | select($placed.wait[.url] != null) | .waits = $placed.wait[.url]]},
    {id: "cycle", name: "In a blocker cycle", issues: [$open[] | select(.url | in_cycle)]},
    {id: "blocked-by-cycle", name: "Blocked by the cycle", issues: [$open[] | select(.url | in_rest)]}
  ] | map(select(.issues | length > 0)) as $groups

| ([$nodes[].blockers[] | select(.outside)] | unique_by(.url)) as $outside_boxes
| [ (if ($outside_boxes | length) > 0 then {name: "Outside the epic", boxes: ($outside_boxes | map(. + {kind: "outside"}))} else empty end),
    ([$nodes[] | select(.state != "OPEN")] | if length > 0 then {name: "Closed", boxes: map(. + {kind: "sub"})} else empty end),
    ($groups[] | {name, boxes: (.issues | map(. + {kind: "sub"}))})
  ] as $columns

| [$nodes[] as $n | $n.blockers[]
    | {from: .label, to: $n.label, from_url: .url, to_url: $n.url,
       kind: (if .state != "OPEN" then "done" elif .outside then "outside"
              elif .url as $b | any(reach($b)[]; . == $n.url) then "cycle" else "" end)}] as $arrows

| {epic: {label: ($epic | issue_label), title: $epic.title, url: $epic.url},
   groups: $groups, columns: $columns, arrows: $arrows,
   cycle: [$cycle[] | by_url(.).label]}
'

# Render the model as HTML with an inline SVG and a text list.
# shellcheck disable=SC2016
HTML_JQ='
def esc: tostring | @html;
def short: if length > 34 then .[0:33] + "…" else . end;
240 as $w | 60 as $h | 80 as $gap | 18 as $vgap | 60 as $left | 56 as $top
| . as $m
| ([$m.columns | to_entries[] | .key as $c | .value.boxes | to_entries[]
     | {key: .value.url, value: {x: ($left + $c * ($w + $gap)), y: ($top + .key * ($h + $vgap))}}] | from_entries) as $pos
| ([$m.columns[] | .boxes | length] | max // 1) as $rows
| ($left * 2 + ($m.columns | length) * ($w + $gap) - $gap) as $width
| ($top + $rows * ($h + $vgap) + 40) as $height
| def box: $pos[.url] as $p
    | (if .state == "OPEN" then "open" else "closed" end) as $state
    | (if .kind == "outside" then " outside" else "" end) as $out
    | "<g class=\"box \($state)\($out)\" data-issue=\"\(.label | esc)\"><title>\(.label | esc) \(.title | esc)</title>"
      + "<rect x=\"\($p.x)\" y=\"\($p.y)\" width=\"\($w)\" height=\"\($h)\" rx=\"8\"/>"
      + "<text x=\"\($p.x + 12)\" y=\"\($p.y + 23)\" class=\"num\">\(.label | esc) · \($state)\(if .kind == "outside" then " · outside the epic" else "" end)</text>"
      + "<text x=\"\($p.x + 12)\" y=\"\($p.y + 44)\">\(.title | short | esc)</text></g>";
  # Next column: right edge to left edge. Further right: bottom to bottom, dipping under the boxes between.
  # Same column: a bend out of the left edges. Backward (a cycle): a loop above.
  def arrow: $pos[.from_url] as $a | $pos[.to_url] as $b
    | ($a.y + $h / 2) as $y1 | ($b.y + $h / 2) as $y2
    | (if $b.x - $a.x == $w + $gap then [$a.x + $w, $y1, $b.x, $y2, [$a.x + $w + 40, $y1, $b.x - 40, $y2]]
       elif $b.x > $a.x then ([$a.y, $b.y] | max + $h + $vgap / 2 + 14) as $dip
         | [$a.x + $w / 2, $a.y + $h, $b.x + $w / 2, $b.y + $h, [$a.x + $w / 2, $dip, $b.x + $w / 2, $dip]]
       elif $b.x == $a.x then ((($y2 - $y1) | fabs) / 4 + 20) as $bend | [$a.x, $y1, $b.x, $y2, [$a.x - $bend, $y1, $b.x - $bend, $y2]]
       else [$a.x + $w, $y1, $b.x, $y2, [$a.x + $w + 60, $y1 - 50, $b.x - 60, $y2 - 50]] end) as [$x1, $sy, $x2, $ty, $c]
    | "<path class=\"arrow\(if .kind == "" then "" else " " + .kind end)\" data-from=\"\(.from | esc)\" data-to=\"\(.to | esc)\""
      + " d=\"M\($x1) \($sy) C\($c[0]) \($c[1]), \($c[2]) \($c[3]), \($x2) \($ty)\" marker-end=\"url(#head)\"/>";
"<!doctype html>
<html lang=\"en\">
<head>
<meta charset=\"utf-8\">
<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">
<title>Issue order \($m.epic.label | esc)</title>
<style>
:root { --bg: #ffffff; --fg: #1f2328; --muted: #656d76; --box: #f6f8fa; --line: #8c959f; --open: #1a7f37; --closed: #8250df; --outside: #9a6700; --cycle: #cf222e; }
@media (prefers-color-scheme: dark) { :root { --bg: #0d1117; --fg: #e6edf3; --muted: #8d96a0; --box: #161b22; --line: #6e7681; --open: #3fb950; --closed: #a371f7; --outside: #d29922; --cycle: #f85149; } }
body { margin: 0; padding: 16px; background: var(--bg); color: var(--fg); font: 14px/1.5 -apple-system, \"Segoe UI\", Helvetica, Arial, sans-serif; }
h1 { font-size: 20px; margin: 0 0 4px; } h2 { font-size: 16px; margin: 24px 0 8px; }
a { color: inherit; } .muted { color: var(--muted); }
.cycle-warning { color: var(--cycle); font-weight: 600; }
.diagram { overflow-x: auto; border: 1px solid var(--line); border-radius: 8px; margin-top: 16px; }
svg text { fill: var(--fg); font-size: 13px; } svg text.num { font-weight: 600; } svg text.col { fill: var(--muted); font-weight: 600; }
.box rect { fill: var(--box); stroke: var(--open); stroke-width: 2; }
.box.closed rect { stroke: var(--closed); stroke-dasharray: 5 3; opacity: .8; }
.box.outside rect { stroke: var(--outside); }
.arrow { fill: none; stroke: var(--line); stroke-width: 1.6; }
.arrow.done { stroke-dasharray: 4 4; opacity: .7; } .arrow.outside { stroke: var(--outside); } .arrow.cycle { stroke: var(--cycle); stroke-width: 2.4; }
#head path { fill: var(--line); }
ul { margin: 4px 0 12px; padding-left: 20px; }
</style>
</head>
<body>
<h1>Issue order: <a href=\"\($m.epic.url | esc)\">\($m.epic.label | esc)</a> \($m.epic.title | esc)</h1>
<p class=\"muted\">Boxes are sub-issues; an arrow goes from a blocker to the issue it blocks. Dashed: closed. Columns left to right are the order to start in.</p>
\(if ($m.cycle | length) > 0 then "<p class=\"cycle-warning\">Blocker cycle: \($m.cycle | join(" ") | esc). These issues can never start until a blocker is removed.</p>" else "" end)
<div class=\"diagram\"><svg xmlns=\"http://www.w3.org/2000/svg\" width=\"\($width)\" height=\"\($height)\" viewBox=\"0 0 \($width) \($height)\" role=\"img\" aria-label=\"Sub-issues and blockers of \($m.epic.label | esc)\">
<defs><marker id=\"head\" viewBox=\"0 0 10 10\" refX=\"9\" refY=\"5\" markerWidth=\"8\" markerHeight=\"8\" orient=\"auto-start-reverse\"><path d=\"M0 0 L10 5 L0 10 z\"/></marker></defs>
\([$m.columns | to_entries[] | "<text class=\"col\" x=\"\($left + .key * ($w + $gap))\" y=\"\($top - 18)\">\(.value.name | esc)</text>"] | join("\n"))
\([$m.arrows[] | arrow] | join("\n"))
\([$m.columns[].boxes[] | box] | join("\n"))
</svg></div>
<h2>Start groups</h2>
\(if ($m.groups | length) == 0 then "<p>No open sub-issues.</p>" else "" end)
\([$m.groups[] as $g | "<h3>\($g.name | esc)</h3>\n<ul>\n" + ([$g.issues[] | "<li data-group=\"\($g.id)\" data-issue=\"\(.label | esc)\">\(.label | esc) \(.title | esc)\(if .waits then " — waits for \(.waits | join(", ") | esc)" else "" end)</li>"] | join("\n")) + "\n</ul>"] | join("\n"))
<h2>Blockers</h2>
<ul>
\(if ($m.arrows | length) == 0 then "<li>none</li>" else [$m.arrows[] | "<li>\(.from | esc) → \(.to | esc)\(if .kind == "done" then " (closed)" elif .kind == "outside" then " (outside the epic)" elif .kind == "cycle" then " (cycle)" else "" end)</li>"] | join("\n") end)
</ul>
<script type=\"application/json\" id=\"graph-data\">\($m | tojson | gsub("<"; "\\u003c"))</script>
</body>
</html>"
'

model=$(jq -n --argjson epic "$epic_json" --argjson subs "$subs_json" "$MODEL_JQ")
jq -r "$HTML_JQ" <<<"$model" >"$OUTPUT"
echo "$OUTPUT"

cycle=$(jq -r '.cycle | join(" ")' <<<"$model")
if [[ -n "$cycle" ]]; then
  echo "Blocker cycle in epic #$EPIC: $cycle" >&2
  exit 1
fi
