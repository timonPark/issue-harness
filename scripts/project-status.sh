#!/usr/bin/env bash
# Change one issue's state in the GitHub project. The board, WBS and dashboard views are drawn from these values.
# Usage: scripts/project-status.sh <issue number> todo <start date> <target date>
#        scripts/project-status.sh <issue number> in-progress
#        scripts/project-status.sh <issue number> done
#   todo         add to the project as Todo and fill the planned Start date and Target date (YYYY-MM-DD)
#   in-progress  set to In Progress and fill Actual start with today if it is empty
#   done         set to Done and fill Actual finish with today
set -euo pipefail

# Fill in when installing: the project owner (user or organization) and the project number (the last number in the project url)
OWNER=""
PROJECT_NUMBER=""

# Date field names in the project. The install step in README.md creates them with these names.
START_FIELD="Start date"
TARGET_FIELD="Target date"
ACTUAL_START_FIELD="Actual start"
ACTUAL_FINISH_FIELD="Actual finish"

if [[ -z "$OWNER" || -z "$PROJECT_NUMBER" ]]; then
  echo "Fill in OWNER and PROJECT_NUMBER at the top of scripts/project-status.sh" >&2
  exit 2
fi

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
