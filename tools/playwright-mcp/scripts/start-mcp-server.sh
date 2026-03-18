#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../config/load-system-env.sh
source "$SCRIPT_DIR/../../../config/load-system-env.sh"

is_truthy() {
  local value="${1:-}"
  local normalized
  normalized="$(printf '%s' "$value" | tr '[:upper:]' '[:lower:]')"
  case "$normalized" in
    1|true|yes|on) return 0 ;;
    *) return 1 ;;
  esac
}

append_value_arg() {
  local flag="$1"
  local value="${2:-}"
  if [[ -n "$value" ]]; then
    ARGS+=("$flag" "$value")
  fi
}

append_flag_arg() {
  local flag="$1"
  local value="${2:-}"
  if is_truthy "$value"; then
    ARGS+=("$flag")
  fi
}

OUTPUT_DIR="${PLAYWRIGHT_MCP_OUTPUT_DIR:-}"
if [[ -n "$OUTPUT_DIR" ]]; then
  mkdir -p "$OUTPUT_DIR"
fi

ARGS=(-y @playwright/mcp@latest)

append_value_arg --browser "${PLAYWRIGHT_MCP_BROWSER:-}"
append_value_arg --caps "${PLAYWRIGHT_MCP_CAPS:-}"
append_value_arg --cdp-endpoint "${PLAYWRIGHT_MCP_CDP_ENDPOINT:-}"
append_value_arg --cdp-timeout "${PLAYWRIGHT_MCP_CDP_TIMEOUT:-}"
append_value_arg --codegen "${PLAYWRIGHT_MCP_CODEGEN:-}"
append_value_arg --config "${PLAYWRIGHT_MCP_CONFIG:-}"
append_value_arg --console-level "${PLAYWRIGHT_MCP_CONSOLE_LEVEL:-}"
append_value_arg --device "${PLAYWRIGHT_MCP_DEVICE:-}"
append_value_arg --executable-path "${PLAYWRIGHT_MCP_EXECUTABLE_PATH:-}"
append_value_arg --image-responses "${PLAYWRIGHT_MCP_IMAGE_RESPONSES:-}"
append_value_arg --output-dir "${PLAYWRIGHT_MCP_OUTPUT_DIR:-}"
append_value_arg --output-mode "${PLAYWRIGHT_MCP_OUTPUT_MODE:-}"
append_value_arg --proxy-bypass "${PLAYWRIGHT_MCP_PROXY_BYPASS:-}"
append_value_arg --proxy-server "${PLAYWRIGHT_MCP_PROXY_SERVER:-}"
append_value_arg --snapshot-mode "${PLAYWRIGHT_MCP_SNAPSHOT_MODE:-}"
append_value_arg --storage-state "${PLAYWRIGHT_MCP_STORAGE_STATE:-}"
append_value_arg --test-id-attribute "${PLAYWRIGHT_MCP_TEST_ID_ATTRIBUTE:-}"
append_value_arg --timeout-action "${PLAYWRIGHT_MCP_TIMEOUT_ACTION:-}"
append_value_arg --timeout-navigation "${PLAYWRIGHT_MCP_TIMEOUT_NAVIGATION:-}"
append_value_arg --user-agent "${PLAYWRIGHT_MCP_USER_AGENT:-}"
append_value_arg --user-data-dir "${PLAYWRIGHT_MCP_USER_DATA_DIR:-}"
append_value_arg --viewport-size "${PLAYWRIGHT_MCP_VIEWPORT_SIZE:-}"
append_value_arg --allowed-origins "${PLAYWRIGHT_MCP_ALLOWED_ORIGINS:-}"
append_value_arg --blocked-origins "${PLAYWRIGHT_MCP_BLOCKED_ORIGINS:-}"
append_value_arg --save-video "${PLAYWRIGHT_MCP_SAVE_VIDEO:-}"

append_flag_arg --allow-unrestricted-file-access "${PLAYWRIGHT_MCP_ALLOW_UNRESTRICTED_FILE_ACCESS:-}"
append_flag_arg --block-service-workers "${PLAYWRIGHT_MCP_BLOCK_SERVICE_WORKERS:-}"
append_flag_arg --extension "${PLAYWRIGHT_MCP_EXTENSION:-}"
append_flag_arg --headless "${PLAYWRIGHT_MCP_HEADLESS:-}"
append_flag_arg --ignore-https-errors "${PLAYWRIGHT_MCP_IGNORE_HTTPS_ERRORS:-}"
append_flag_arg --isolated "${PLAYWRIGHT_MCP_ISOLATED:-}"
append_flag_arg --no-sandbox "${PLAYWRIGHT_MCP_NO_SANDBOX:-}"
append_flag_arg --save-session "${PLAYWRIGHT_MCP_SAVE_SESSION:-}"
append_flag_arg --save-trace "${PLAYWRIGHT_MCP_SAVE_TRACE:-}"
append_flag_arg --shared-browser-context "${PLAYWRIGHT_MCP_SHARED_BROWSER_CONTEXT:-}"

if [[ -z "${PLAYWRIGHT_MCP_CDP_ENDPOINT:-}" && -z "${PLAYWRIGHT_MCP_BROWSER:-}" && -z "${PLAYWRIGHT_MCP_CONFIG:-}" ]]; then
  echo "[playwright-mcp] Configure PLAYWRIGHT_MCP_CDP_ENDPOINT, PLAYWRIGHT_MCP_BROWSER, or PLAYWRIGHT_MCP_CONFIG in $AI_SYSTEM_ENV_FILE." >&2
  exit 1
fi

exec npx "${ARGS[@]}" "$@"
