#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../config/load-system-env.sh
source "$SCRIPT_DIR/../../../config/load-system-env.sh"

IDEAS_ROOT="${BRUNEL_IDEAS_ROOT:-}"
if [[ -z "$IDEAS_ROOT" ]]; then
  echo "[chrome-devtools-electron-mcp] BRUNEL_IDEAS_ROOT is not set. Configure $AI_SYSTEM_ENV_FILE or export BRUNEL_IDEAS_ROOT." >&2
  exit 1
fi

BRUNEL_DIR="${BRUNEL_APP_DIR:-$IDEAS_ROOT/brunel}"
REMOTE_PORT="${BRUNEL_REMOTE_DEBUGGING_PORT:-}"
ALLOW_ORIGINS="${BRUNEL_REMOTE_ALLOW_ORIGINS:-*}"

if [[ -z "$REMOTE_PORT" ]]; then
  echo "[chrome-devtools-electron-mcp] BRUNEL_REMOTE_DEBUGGING_PORT is not set. Configure $AI_SYSTEM_ENV_FILE or export BRUNEL_REMOTE_DEBUGGING_PORT." >&2
  exit 1
fi

if [[ ! -d "$BRUNEL_DIR" ]]; then
  echo "[chrome-devtools-electron-mcp] BRUNEL_DIR does not exist: $BRUNEL_DIR" >&2
  exit 1
fi

prepend_path_if_dir() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    export PATH="$dir${PATH:+:$PATH}"
  fi
}

prepend_pythonpath_if_dir() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    export PYTHONPATH="$dir${PYTHONPATH:+:$PYTHONPATH}"
  fi
}

prepend_path_if_dir "$IDEAS_ROOT/CE/venv/bin"

for site_packages in "$IDEAS_ROOT"/CE/venv/lib/python*/site-packages; do
  prepend_pythonpath_if_dir "$site_packages"
  break
done

export BRUNEL_REMOTE_DEBUGGING_PORT="$REMOTE_PORT"
export BRUNEL_REMOTE_ALLOW_ORIGINS="$ALLOW_ORIGINS"

if [[ $# -eq 0 ]]; then
  set -- gui-test-headless
elif [[ "$1" == "--headed" ]]; then
  shift
fi

cd "$BRUNEL_DIR"

echo "[chrome-devtools-electron-mcp] IDEAS_ROOT=$IDEAS_ROOT"
echo "[chrome-devtools-electron-mcp] BRUNEL_DIR=$BRUNEL_DIR"
echo "[chrome-devtools-electron-mcp] BRUNEL_REMOTE_DEBUGGING_PORT=$BRUNEL_REMOTE_DEBUGGING_PORT"
echo "[chrome-devtools-electron-mcp] Launch args: ${*:-<none>}"

if [[ $# -eq 0 ]]; then
  exec npm run start:devtools-mcp
fi

exec npm run start:devtools-mcp -- "$@"
