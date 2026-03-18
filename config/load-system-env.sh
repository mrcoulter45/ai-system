#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AI_SYSTEM_ROOT="${AI_SYSTEM_ROOT:-$(cd "$CONFIG_DIR/.." && pwd)}"
AI_SYSTEM_ENV_FILE="${AI_SYSTEM_ENV_FILE:-$AI_SYSTEM_ROOT/config/system.env}"

if [[ -f "$AI_SYSTEM_ENV_FILE" ]]; then
  set -a
  # shellcheck disable=SC1090
  source "$AI_SYSTEM_ENV_FILE"
  set +a
fi

export AI_SYSTEM_ROOT
export AI_SYSTEM_ENV_FILE
