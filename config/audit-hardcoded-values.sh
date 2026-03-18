#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=./load-system-env.sh
source "$SCRIPT_DIR/load-system-env.sh"

SCAN_ROOT="$AI_SYSTEM_ROOT"
RG_BASE=(
  rg
  -n
  --hidden
  -g '!**/.git/**'
  -g '!output/**'
  -g '!config/audit-hardcoded-values.sh'
  -g '!config/system.env'
  -g '!config/*.local.env'
)

had_findings=0

report_matches() {
  local label="$1"
  shift
  local output
  output="$("$@" || true)"
  if [[ -n "$output" ]]; then
    had_findings=1
    printf '== %s ==\n%s\n\n' "$label" "$output"
  fi
}

report_matches "Absolute filesystem paths" \
  "${RG_BASE[@]}" '/Users/|/home/|[A-Za-z]:\\' "$SCAN_ROOT"

for var_name in \
  AI_SYSTEM_ROOT \
  AI_SYSTEM_USER_NAME \
  AI_SYSTEM_JIRA_ASSIGNEE_DISPLAY \
  AI_SYSTEM_JIRA_ASSIGNEE_KEY \
  BRUNEL_IDEAS_ROOT \
  BRUNEL_APP_DIR \
  BRUNEL_BROWSER_URL \
  PLAYWRIGHT_MCP_CDP_ENDPOINT \
  PLAYWRIGHT_MCP_OUTPUT_DIR
do
  value="${!var_name:-}"
  if [[ -n "$value" ]]; then
    report_matches "Leaked value for $var_name" \
      "${RG_BASE[@]}" -F -- "$value" "$SCAN_ROOT"
  fi
done

if [[ "$had_findings" -eq 0 ]]; then
  echo "No leaked local paths or user-specific values found outside config/system.env."
fi
