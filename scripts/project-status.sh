#!/usr/bin/env bash
# Change one issue's state in the GitHub project. The board, WBS and dashboard views are drawn from these values.
# Usage: scripts/project-status.sh <issue number> todo <start date> <target date>
#        scripts/project-status.sh <issue number> in-progress
#        scripts/project-status.sh <issue number> done
#   todo         add to the project as Todo and fill the planned Start date and Target date (YYYY-MM-DD)
#   in-progress  set to In Progress and fill Actual start with today if it is empty
#   done         set to Done and fill Actual finish with today
#
# The project is read from the "GitHub project" setting: the url of the project in the settings table of CLAUDE.md.
set -euo pipefail

# The setting's row name and its value when no project is used, as CLAUDE-snippet.md writes them.
SETTING="GitHub project"
NONE="none"
# The CLAUDE.md of the repository this script is in, whatever the current folder is. Files it imports are not read.
SETTINGS_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/CLAUDE.md"
URL_FORM='https://github.com/users/<owner>/projects/<number> or https://github.com/orgs/<owner>/projects/<number>'

# Date field names in the project. The install step in README.md creates them with these names.
START_FIELD="Start date"
TARGET_FIELD="Target date"
ACTUAL_START_FIELD="Actual start"
ACTUAL_FINISH_FIELD="Actual finish"

no_project() {
  echo "$1" >&2
  echo "The \"$SETTING\" setting in $SETTINGS_FILE takes the project's url: $URL_FORM" >&2
  exit 2
}

# Set OWNER and PROJECT_NUMBER from the first "GitHub project" row of a table that has a project url.
# Anything after the number (a view, a query) is ignored. Fail before gh is called if there is no such row.
read_project() {
  local line value found=()
  local row="^[[:space:]]*\|[[:space:]]*${SETTING}[[:space:]]*\|[[:space:]]*(.*[^[:space:]|])?[[:space:]|]*\$"
  local url='https://github\.com/(users|orgs)/([A-Za-z0-9_-]+)/projects/([0-9]+)'
  [[ -f "$SETTINGS_FILE" ]] || no_project "There is no $SETTINGS_FILE to read the GitHub project from"
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ "$line" =~ $row ]] || continue
    value="${BASH_REMATCH[1]:-}"
    if [[ "$value" =~ $url ]]; then
      OWNER="${BASH_REMATCH[2]}"
      PROJECT_NUMBER="${BASH_REMATCH[3]}"
      return
    fi
    found+=("${value:-(empty)}")
  done <"$SETTINGS_FILE"
  ((${#found[@]} > 0)) || no_project "$SETTINGS_FILE has no \"$SETTING\" row in a table"
  for value in "${found[@]}"; do
    if [[ "${value//\`/}" == "$NONE" ]]; then
      no_project "The \"$SETTING\" setting is \`$NONE\`: this repository uses no GitHub project, so scripts/project-status.sh has nothing to change. Skip the call"
    fi
  done
  no_project "The \"$SETTING\" setting has no project url: $(printf '%s\n' "${found[@]}")"
}
read_project

status_name() {
  case "$1" in
    todo) echo "Todo" ;;
    in-progress) echo "In Progress" ;;
    done) echo "Done" ;;
    *) echo "The status must be one of todo, in-progress, done: $1" >&2; exit 2 ;;
  esac
}

field_id() {
  jq -r --arg name "$1" '.fields[] | select(.name == $name) | .id' <<<"$FIELDS"
}

# Fail before changing anything if a field the command needs is missing, and list the fields the project has.
require_fields() {
  local name missing=()
  for name in "$@"; do
    [[ -n "$(field_id "$name")" ]] || missing+=("$name")
  done
  if ((${#missing[@]} > 0)); then
    echo "Project field not found: $(printf "'%s' " "${missing[@]}")" >&2
    echo "Fields in the project: $(jq -r '[.fields[].name] | join(", ")' <<<"$FIELDS")" >&2
    echo "Rename or create the fields as in the install step of README.md" >&2
    exit 2
  fi
}

# Fail before changing anything if the Status field has no option with this name.
require_status_option() {
  if [[ -z "$(status_option_id "$1")" ]]; then
    echo "Status option not found: '$1'" >&2
    echo "Status options in the project: $(jq -r '[.fields[] | select(.name == "Status") | .options[]?.name] | join(", ")' <<<"$FIELDS")" >&2
    exit 2
  fi
}

status_option_id() {
  jq -r --arg name "$1" '.fields[] | select(.name == "Status") | .options[] | select(.name == $name) | .id' <<<"$FIELDS"
}

add_issue_to_project() {
  local issue_url
  issue_url="$(gh issue view "$1" --json url --jq .url)"
  gh project item-add "$PROJECT_NUMBER" --owner "$OWNER" --url "$issue_url" --format json --jq .id
}

set_status() {
  gh project item-edit --id "$ITEM_ID" --project-id "$PROJECT_ID" \
    --field-id "$(field_id Status)" --single-select-option-id "$(status_option_id "$1")" >/dev/null
}

set_date() {
  gh project item-edit --id "$ITEM_ID" --project-id "$PROJECT_ID" \
    --field-id "$(field_id "$1")" --date "$2" >/dev/null
}

today() {
  date '+%Y-%m-%d'
}

require_planned_dates() {
  local date_pattern='^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
  if [[ ! "${1:-}" =~ $date_pattern || ! "${2:-}" =~ $date_pattern || "$1" > "$2" ]]; then
    echo "todo needs a start date and a target date as YYYY-MM-DD, and the start date must not be after the target date" >&2
    exit 2
  fi
}

date_value() {
  gh api graphql -f id="$ITEM_ID" -f name="$1" --jq '.data.node.fieldValueByName.date // ""' -f query='
    query($id: ID!, $name: String!) { node(id: $id) { ... on ProjectV2Item {
      fieldValueByName(name: $name) { ... on ProjectV2ItemFieldDateValue { date } } } } }'
}

main() {
  local issue_number="$1" status
  status="$(status_name "$2")"
  if [[ "$2" == "todo" ]]; then require_planned_dates "${3:-}" "${4:-}"; fi
  FIELDS="$(gh project field-list "$PROJECT_NUMBER" --owner "$OWNER" --limit 100 --format json)"
  case "$2" in
    todo) require_fields Status "$START_FIELD" "$TARGET_FIELD" ;;
    in-progress) require_fields Status "$ACTUAL_START_FIELD" ;;
    done) require_fields Status "$ACTUAL_FINISH_FIELD" ;;
  esac
  require_status_option "$status"
  PROJECT_ID="$(gh project view "$PROJECT_NUMBER" --owner "$OWNER" --format json --jq .id)"
  ITEM_ID="$(add_issue_to_project "$issue_number")"
  set_status "$status"
  if [[ "$2" == "todo" ]]; then set_date "$START_FIELD" "$3"; set_date "$TARGET_FIELD" "$4"; fi
  if [[ "$2" == "in-progress" && -z "$(date_value "$ACTUAL_START_FIELD")" ]]; then set_date "$ACTUAL_START_FIELD" "$(today)"; fi
  if [[ "$2" == "done" ]]; then set_date "$ACTUAL_FINISH_FIELD" "$(today)"; fi
  echo "#$issue_number → $status"
}

if [[ $# -ne 2 && $# -ne 4 ]]; then
  echo "Usage: scripts/project-status.sh <issue number> <todo <start date> <target date>|in-progress|done>" >&2
  exit 2
fi
main "$@"
