#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../config/load-system-env.sh
source "$SCRIPT_DIR/../../../config/load-system-env.sh"

REMOTE_PORT="${BRUNEL_REMOTE_DEBUGGING_PORT:-}"
REMOTE_HOST="${BRUNEL_REMOTE_DEBUGGING_HOST:-}"
BROWSER_URL="${BRUNEL_BROWSER_URL:-}"

if [[ -z "$BROWSER_URL" ]]; then
  if [[ -z "$REMOTE_HOST" || -z "$REMOTE_PORT" ]]; then
    echo "[chrome-devtools-electron-mcp] Configure BRUNEL_BROWSER_URL or both BRUNEL_REMOTE_DEBUGGING_HOST and BRUNEL_REMOTE_DEBUGGING_PORT in $AI_SYSTEM_ENV_FILE." >&2
    exit 1
  fi
  BROWSER_URL="http://$REMOTE_HOST:$REMOTE_PORT"
fi

exec npx -y chrome-devtools-mcp@0.20.0 --browserUrl "$BROWSER_URL" --no-usage-statistics "$@"
